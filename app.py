import base64
import hashlib
import hmac
import json
import logging
import os
import re
import secrets
import smtplib
import sys
import threading
import time
from datetime import datetime, timedelta, timezone
from email.mime.text import MIMEText
from zoneinfo import ZoneInfo

import requests
import sqlite3
from cryptography.hazmat.primitives import padding
from cryptography.hazmat.primitives.ciphers import Cipher, algorithms, modes
from flask import (
    Flask, abort, g, jsonify, make_response, redirect, render_template,
    request, url_for,
)
from werkzeug.security import check_password_hash, generate_password_hash

# ---------------------------------------------------------------------------
# Configuration (outside the web root)
# ---------------------------------------------------------------------------
BASE_DIR = os.path.dirname(os.path.abspath(__file__))
PARENT_DIR = os.path.dirname(BASE_DIR)
for _p in (PARENT_DIR, BASE_DIR):
    if _p not in sys.path:
        sys.path.insert(0, _p)
try:
    import eventra_config as cfg
except ImportError:  # only possible on a fresh checkout before config is copied
    import config_sample as cfg


def conf(name, default=None):
    return getattr(cfg, name, default)


DB_NAME = conf("DB_NAME", os.path.join(BASE_DIR, "eventra.db"))
SYSTEM_NAME = "EVENTRA"
SYSTEM_SUBTITLE = "Resort & Event Management System"
SYSTEM_DESCRIPTION = (
    "A platform for managing resort reservations, event bookings, and venue scheduling."
)
PROSPECT = SYSTEM_NAME
PRIVACY_VERSION = "v1.0"

# ---------------------------------------------------------------------------
# PERSONAL SEED -- student number 241-00280  ->  D1 = 8, D2 = 0
# ---------------------------------------------------------------------------
SEED = {
    "username_min": 6 + (8 % 3),          # 8
    "username_max": 16 + (0 % 5),         # 16
    "password_min": 8 + (0 % 4),          # 8
    "password_max": 64,                   # handout maximum
    "name_max": 20 + 0,                   # 20
    "forgot_after": 2 + (8 % 2),          # 2 failed log-ins
    "lockout_1": 15 + 8,                  # 23 seconds
    "lockout_2": 30 + (2 * 8),            # 46 seconds
    "lockout_3": 60 + (4 * 8),            # 92 seconds
    "otp_minutes": 3 + (0 % 3),           # 3 minutes
    "idle_minutes": 5 + (8 % 5),          # 8 minutes
    "ip_threshold": 8 + 0,                # 8 failures / 10 minutes
}
# Demo override: set DEMO_IDLE_SECONDS in the private config for a short,
# observable timeout. 0 restores the seeded 8-minute value.
try:
    _demo_idle = int(conf("DEMO_IDLE_SECONDS", 0) or 0)
except (TypeError, ValueError):
    _demo_idle = 0
IDLE_SECONDS = _demo_idle if _demo_idle > 0 else SEED["idle_minutes"] * 60
# Anonymous pages (login/register/forgot) hold CSRF + CAPTCHA in the session.
# They must not expire while someone is still typing a 10-second demo timeout.
PUBLIC_SESSION_SECONDS = 30 * 60
# Demo escalation ladder (0 restores the seeded value for that tier).
def _demo_lockout(tier):
    try:
        value = int(conf(f"DEMO_LOCKOUT_{tier}_SECONDS", 0) or 0)
    except (TypeError, ValueError):
        value = 0
    return value if value > 0 else SEED[f"lockout_{tier}"]


LOCKOUT_SECONDS = {tier: _demo_lockout(tier) for tier in (1, 2, 3)}
# Demo override for IP blocking (0 restores the seeded threshold of 8).
try:
    _demo_ip_threshold = int(conf("DEMO_IP_THRESHOLD", 0) or 0)
except (TypeError, ValueError):
    _demo_ip_threshold = 0
IP_THRESHOLD = _demo_ip_threshold if _demo_ip_threshold > 0 else SEED["ip_threshold"]
IP_WINDOW_SECONDS = 600
IP_BLOCK_SECONDS = 600
OTP_MAX_ATTEMPTS = 3
OTP_RESEND_COOLDOWN = 60
OTP_MAX_RESENDS = 3

# Seed-selected authentication questions: Q1, Q4, Q6
QUESTION_BANK = {
    "Q1": "What was the name of your first pet?",
    "Q2": "Who was your best friend in elementary school?",
    "Q3": "Who was your favorite teacher in high school?",
    "Q4": "What is your mother's maiden first name?",
    "Q5": "What street did you live on in Grade 1?",
    "Q6": "What was the first song you learned by heart?",
    "Q7": "What was the name of your elementary school?",
    "Q8": "What dish did you cook for the first time?",
}
SECURITY_QUESTIONS = {k: QUESTION_BANK[k] for k in ("Q1", "Q4", "Q6")}

TICKET_TYPES = ("General Admission", "VIP", "Student")
NAME_EXTENSIONS = ("", "Jr.", "Sr.", "Other")
LEGACY_EXTENSIONS = ("I", "II", "III", "IV", "IX", "X")

# Server-side source of truth for resort selections. The browser may only send
# a key; names, locations and prices are always taken from this table.
VENUE_CATALOG = {
    "siargao": ("Siargao Sunset Beach Resort", "Siargao Island, Surigao del Norte", 28000),
    "davao": ("Davao Grand Convention Center", "Davao City, Davao del Sur", 45000),
    "cdo": ("Limketkai Garden Events Venue", "Cagayan de Oro, Misamis Oriental", 32500),
    "gensan": ("General Santos Grand Ballroom", "General Santos City, South Cotabato", 18900),
    "butuan": ("Butuan Nature Retreat Resort", "Butuan City, Agusan del Norte", 22000),
    "zamboanga": ("Zamboanga Oceanfront Pavilion", "Zamboanga City, Zamboanga del Sur", 26500),
    "tagum": ("Tagum Freedom Park Events Ground", "Tagum City, Davao del Norte", 16500),
    "digos": ("Digos Mountain View Resort", "Digos City, Davao del Sur", 21000),
    "valencia": ("Valencia Spring Resort", "Valencia City, Bukidnon", 29500),
    "malaybalay": ("Bukidnon Highlands Farm Venue", "Malaybalay City, Bukidnon", 24000),
    "kidapawan": ("Kidapawan Mountain Garden Venue", "Kidapawan City, North Cotabato", 27500),
    "koronadal": ("Koronadal City Events Hall", "Koronadal City, South Cotabato", 35000),
    "cotabato": ("Cotabato City Grand Hall", "Cotabato City, BARMM", 31000),
    "iligan": ("Iligan Lakeside Events Venue", "Iligan City, Lanao del Norte", 19800),
    "ozamiz": ("Ozamiz Bayview Pavilion", "Ozamiz City, Misamis Occidental", 25500),
    "dipolog": ("Dipolog Garden Residences Venue", "Dipolog City, Zamboanga del Norte", 23000),
    "surigao": ("Surigao Island Hopping Venue", "Surigao City, Surigao del Norte", 18000),
    "tandag": ("Tandag Riverfront Garden", "Tandag City, Surigao del Sur", 24500),
    "davao-baywalk": ("Davao Baywalk Events Pavilion", "Davao City, Davao del Sur", 37000),
    "cdo-riverside": ("CDO Riverside Garden Hall", "Cagayan de Oro, Misamis Oriental", 28500),
    "iligan-falls": ("Maria Cristina Falls View Venue", "Iligan City, Lanao del Norte", 26000),
    "ozamiz-cultural": ("Ozamiz City Cultural Hall", "Ozamiz City, Misamis Occidental", 21500),
    "dipolog-boulevard": ("Dipolog Boulevard Event Space", "Dipolog City, Zamboanga del Norte", 17500),
    "pagadian": ("Pagadian Garden Pavilion", "Pagadian City, Zamboanga del Sur", 23000),
    "cdo-central": ("CDO Central Garden Hall", "Cagayan de Oro, Misamis Oriental", 33000),
    "davao-riverside": ("Davao Riverside Garden Venue", "Davao City, Davao del Sur", 29500),
    "gensan-sports": ("GenSan Sunset Sports Complex", "General Santos City, South Cotabato", 20000),
    "tagum-center": ("Tagum Event Center", "Tagum City, Davao del Norte", 27500),
    "siargao-garden": ("Siargao Island Garden Venue", "Siargao Island, Surigao del Norte", 31000),
    "butuan-cultural": ("Butuan City Cultural Center", "Butuan City, Agusan del Norte", 24500),
}

DUMMY_HASH = generate_password_hash("timing-equalization-dummy-value")

# ---------------------------------------------------------------------------
# Flask app / logging / encryption
# ---------------------------------------------------------------------------
app = Flask(__name__, static_folder="static", static_url_path="/static")
app.config.update(
    SECRET_KEY=conf("SECRET_KEY", secrets.token_hex(32)),
    MAX_CONTENT_LENGTH=2 * 1024 * 1024,
    SESSION_COOKIE_HTTPONLY=True,
    SESSION_COOKIE_SAMESITE="Lax",
)

logging.basicConfig(
    filename=conf("ERROR_LOG", os.path.join(PARENT_DIR, "eventra_errors.log")),
    level=logging.ERROR,
    format="%(asctime)s %(levelname)s %(message)s",
)

# Errors go to the file outside the web root. Also echo propagated records to
# the terminal so Werkzeug's "Running on http://127.0.0.1:5000" banner is
# visible when you launch with `python app.py`.
_console_handler = logging.StreamHandler()
_console_handler.setLevel(logging.INFO)
_console_handler.setFormatter(logging.Formatter("%(message)s"))
logging.getLogger().addHandler(_console_handler)

_ENC_KEY = hashlib.sha256(str(conf("ENCRYPTION_KEY", "dev-key")).encode("utf-8")).digest()


def encrypt_value(plain):
    """AES-256-CBC with a fresh random IV; used for the sensitive system field."""
    if not plain:
        return ""
    iv = os.urandom(16)
    padder = padding.PKCS7(128).padder()
    data = padder.update(plain.encode("utf-8")) + padder.finalize()
    encryptor = Cipher(algorithms.AES(_ENC_KEY), modes.CBC(iv)).encryptor()
    return base64.b64encode(iv + encryptor.update(data) + encryptor.finalize()).decode("ascii")


def decrypt_value(token):
    if not token:
        return ""
    raw = base64.b64decode(token.encode("ascii"))
    decryptor = Cipher(algorithms.AES(_ENC_KEY), modes.CBC(raw[:16])).decryptor()
    unpadder = padding.PKCS7(128).unpadder()
    return (unpadder.update(decryptor.update(raw[16:]) + decryptor.finalize())
            + unpadder.finalize()).decode("utf-8")


# ---------------------------------------------------------------------------
# Database
# ---------------------------------------------------------------------------
def get_db_connection():
    conn = sqlite3.connect(DB_NAME, timeout=10)
    conn.row_factory = sqlite3.Row
    conn.execute("PRAGMA foreign_keys = ON")
    return conn


def init_db():
    conn = get_db_connection()
    cur = conn.cursor()
    cur.execute("""
        CREATE TABLE IF NOT EXISTS users (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            id_number TEXT UNIQUE,
            username TEXT UNIQUE,
            first_name TEXT NOT NULL,
            middle_name TEXT,
            last_name TEXT NOT NULL,
            name_extension TEXT,
            extension_other TEXT,
            birthdate TEXT,
            age INTEGER,
            purok TEXT, barangay TEXT, city TEXT, province TEXT,
            country TEXT, zip TEXT,
            email TEXT UNIQUE NOT NULL,
            password_hash TEXT NOT NULL,
            role TEXT NOT NULL DEFAULT 'user',
            is_active INTEGER NOT NULL DEFAULT 1,
            verified_at TEXT,
            consent_at TEXT, consent_version TEXT,
            security_q1 TEXT, security_a1 TEXT,
            security_q2 TEXT, security_a2 TEXT,
            security_q3 TEXT, security_a3 TEXT,
            ticket_type TEXT, event_date TEXT,
            ticket_reference_enc TEXT, ticket_reference_hash TEXT UNIQUE,
            special_requests TEXT,
            failed_attempts INTEGER NOT NULL DEFAULT 0,
            lockout_tier INTEGER NOT NULL DEFAULT 0,
            locked_until TEXT,
            created_at TEXT DEFAULT CURRENT_TIMESTAMP
        )
    """)
    # Existing databases created by the earlier version get the new columns.
    existing = {r[1] for r in cur.execute("PRAGMA table_info(users)").fetchall()}
    new_columns = {
        # SQLite cannot ALTER TABLE ... ADD COLUMN with UNIQUE. The columns are
        # added plain and protected by unique indexes created just below.
        "id_number": "TEXT", "username": "TEXT",
        "middle_name": "TEXT", "name_extension": "TEXT", "extension_other": "TEXT",
        "birthdate": "TEXT", "age": "INTEGER",
        "purok": "TEXT", "barangay": "TEXT", "city": "TEXT",
        "province": "TEXT", "country": "TEXT", "zip": "TEXT",
        "is_active": "INTEGER NOT NULL DEFAULT 1", "verified_at": "TEXT",
        "ticket_type": "TEXT", "event_date": "TEXT",
        "ticket_reference_enc": "TEXT", "ticket_reference_hash": "TEXT",
        "special_requests": "TEXT",
        "failed_attempts": "INTEGER NOT NULL DEFAULT 0",
        "lockout_tier": "INTEGER NOT NULL DEFAULT 0", "locked_until": "TEXT",
    }
    for column, definition in new_columns.items():
        if column not in existing:
            cur.execute("ALTER TABLE users ADD COLUMN %s %s" % (column, definition))
    cur.execute("CREATE UNIQUE INDEX IF NOT EXISTS idx_users_id_number ON users (id_number)")
    cur.execute("CREATE UNIQUE INDEX IF NOT EXISTS idx_users_username ON users (username)")
    cur.execute("CREATE UNIQUE INDEX IF NOT EXISTS idx_users_email ON users (email)")
    cur.execute("CREATE UNIQUE INDEX IF NOT EXISTS idx_users_ref_hash ON users (ticket_reference_hash)")

    # Legacy databases were created before the username column existed, so old
    # rows can have NULL usernames. Give those accounts a valid login name.
    username_backfill = {
        "sja.shanahjoyatienza@gmail.com": "shanahjoy",
    }
    for legacy in cur.execute(
            "SELECT id, email FROM users WHERE username IS NULL OR username = ''").fetchall():
        email_addr = (legacy["email"] or "").lower()
        candidate = username_backfill.get(email_addr)
        if not candidate:
            base = re.sub(r"[^A-Za-z0-9]", "", email_addr.split("@")[0]).lower()
            if not base:
                base = "user"
            if not base[0].isalpha():
                base = "user" + base
            candidate = base[:16]
            if len(candidate) < 8:
                candidate = (candidate + "user")[:16]
        original = candidate
        suffix_number = 1
        while conn.execute("SELECT 1 FROM users WHERE username = ? AND id <> ?",
                           (candidate, legacy["id"])).fetchone():
            suffix = str(suffix_number)
            candidate = original[:16 - len(suffix)] + suffix
            suffix_number += 1
        cur.execute("UPDATE users SET username = ? WHERE id = ?", (candidate, legacy["id"]))

    cur.execute("""CREATE TABLE IF NOT EXISTS password_history (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        user_id INTEGER NOT NULL,
        password_hash TEXT NOT NULL,
        created_at TEXT DEFAULT CURRENT_TIMESTAMP
    )""")
    cur.execute("""CREATE TABLE IF NOT EXISTS otps (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        user_id INTEGER NOT NULL,
        purpose TEXT NOT NULL,
        code_hash TEXT NOT NULL,
        expires_at TEXT NOT NULL,
        attempts INTEGER NOT NULL DEFAULT 0,
        used INTEGER NOT NULL DEFAULT 0,
        resend_count INTEGER NOT NULL DEFAULT 0,
        last_sent_at TEXT,
        created_at TEXT DEFAULT CURRENT_TIMESTAMP
    )""")
    cur.execute("""CREATE TABLE IF NOT EXISTS activity_log (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        event_type TEXT NOT NULL,
        username_typed TEXT,
        user_id INTEGER,
        ip_address TEXT,
        user_agent TEXT,
        details TEXT,
        created_at TEXT DEFAULT CURRENT_TIMESTAMP
    )""")
    cur.execute("CREATE INDEX IF NOT EXISTS idx_log_time ON activity_log (created_at)")
    cur.execute("CREATE INDEX IF NOT EXISTS idx_log_type ON activity_log (event_type)")
    cur.execute("CREATE INDEX IF NOT EXISTS idx_log_ip ON activity_log (ip_address)")
    cur.execute("""CREATE TABLE IF NOT EXISTS security_flags (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        pattern TEXT NOT NULL,
        target TEXT NOT NULL,
        details TEXT,
        flag_date TEXT NOT NULL,
        created_at TEXT DEFAULT CURRENT_TIMESTAMP,
        UNIQUE(pattern, target, flag_date)
    )""")
    cur.execute("""CREATE TABLE IF NOT EXISTS ip_blocks (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        ip_address TEXT NOT NULL,
        blocked_until TEXT NOT NULL,
        created_at TEXT DEFAULT CURRENT_TIMESTAMP
    )""")
    cur.execute("""CREATE TABLE IF NOT EXISTS alert_events (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        user_id INTEGER NOT NULL,
        tier INTEGER NOT NULL,
        episode INTEGER NOT NULL,
        sent_at TEXT DEFAULT CURRENT_TIMESTAMP,
        UNIQUE(user_id, tier, episode)
    )""")
    cur.execute("""CREATE TABLE IF NOT EXISTS sessions (
        sid TEXT PRIMARY KEY,
        data TEXT NOT NULL,
        last_activity REAL NOT NULL,
        absolute_expiry REAL NOT NULL
    )""")
    cur.execute("""CREATE TABLE IF NOT EXISTS resort_requests (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        user_id INTEGER NOT NULL,
        venue_key TEXT NOT NULL,
        venue_name TEXT NOT NULL,
        venue_location TEXT NOT NULL,
        venue_price INTEGER NOT NULL,
        status TEXT NOT NULL DEFAULT 'pending',
        created_at TEXT DEFAULT CURRENT_TIMESTAMP,
        decided_at TEXT,
        decided_by INTEGER,
        decision_note TEXT,
        user_notified_at TEXT,
        reservation_date TEXT,
        completed_at TEXT
    )""")
    request_columns = {r[1] for r in cur.execute("PRAGMA table_info(resort_requests)").fetchall()}
    if "user_notified_at" not in request_columns:
        cur.execute("ALTER TABLE resort_requests ADD COLUMN user_notified_at TEXT")
    if "reservation_date" not in request_columns:
        cur.execute("ALTER TABLE resort_requests ADD COLUMN reservation_date TEXT")
    if "completed_at" not in request_columns:
        cur.execute("ALTER TABLE resort_requests ADD COLUMN completed_at TEXT")
    cur.execute("CREATE INDEX IF NOT EXISTS idx_resort_requests_user ON resort_requests (user_id, id)")

    cur.execute("""CREATE TABLE IF NOT EXISTS notifications (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        user_id INTEGER NOT NULL,
        reservation_id INTEGER,
        type TEXT NOT NULL,
        title TEXT NOT NULL,
        message TEXT NOT NULL,
        details TEXT,
        is_read INTEGER NOT NULL DEFAULT 0,
        created_at TEXT DEFAULT CURRENT_TIMESTAMP
    )""")
    cur.execute("CREATE INDEX IF NOT EXISTS idx_notifications_user ON notifications (user_id, id)")

    cur.execute("""CREATE TABLE IF NOT EXISTS venue_reviews (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        reservation_id INTEGER NOT NULL UNIQUE,
        user_id INTEGER NOT NULL,
        venue_key TEXT NOT NULL,
        venue_name TEXT NOT NULL,
        stars INTEGER NOT NULL,
        review TEXT,
        created_at TEXT DEFAULT CURRENT_TIMESTAMP
    )""")
    cur.execute("CREATE INDEX IF NOT EXISTS idx_reviews_user ON venue_reviews (user_id, id)")
    cur.execute("CREATE INDEX IF NOT EXISTS idx_reviews_venue ON venue_reviews (venue_key, id)")

    # Admin is created directly in the database -- never through registration.
    # Prefer the row that was already an administrator in the legacy database.
    admin_email = conf("ADMIN_EMAIL", "admin@eventra.com")
    admin_hash = generate_password_hash("Admin123!")
    cur.execute("SELECT id FROM users WHERE role='admin' ORDER BY id ASC LIMIT 1")
    admin_row = cur.fetchone()
    if admin_row is None:
        cur.execute("SELECT id FROM users WHERE username='admin' LIMIT 1")
        admin_row = cur.fetchone()
    if admin_row:
        uid = admin_row["id"]
        # Only one account may own the reserved admin username.
        cur.execute("""UPDATE users SET username=NULL, role='user',
                       id_number=CASE WHEN id_number='9999-9999' THEN NULL ELSE id_number END
                       WHERE username='admin' AND id<>?""", (uid,))
        cur.execute("""UPDATE users SET username='admin', role='admin', is_active=1,
                       verified_at=? WHERE id=?""",
                    (utcnow_str(), uid))
    else:
        cur.execute("""INSERT INTO users
            (id_number, username, first_name, last_name, email, password_hash,
             role, is_active, verified_at, consent_at, consent_version)
            VALUES (?,?,?,?,?,?,?,?,?,?,?)""",
            ("9999-9999", "admin", "System", "Administrator", admin_email,
             admin_hash, "admin", 1, utcnow_str(), utcnow_str(), PRIVACY_VERSION))
        uid = cur.lastrowid
    # Set the seed password once. After that, password changes made through the
    # Forgot Password flow survive a server restart.
    if not cur.execute("SELECT 1 FROM password_history WHERE user_id=?", (uid,)).fetchone():
        cur.execute("UPDATE users SET password_hash=? WHERE id=?", (admin_hash, uid))
        cur.execute("INSERT INTO password_history (user_id, password_hash) VALUES (?,?)",
                    (uid, admin_hash))

    # One-time repair for the legacy account whose password predates the
    # password_history table. It only runs when that user has no password
    # history, so a password changed later through Forgot Password is kept.
    repair_email = "sja.shanahjoyatienza@gmail.com"
    repair_password = "Eventra123"
    repair_user = cur.execute("SELECT id FROM users WHERE email=?", (repair_email,)).fetchone()
    if repair_user and repair_user["id"] != uid and not cur.execute(
            "SELECT 1 FROM password_history WHERE user_id=?", (repair_user["id"],)).fetchone():
        repair_hash = generate_password_hash(repair_password)
        cur.execute("UPDATE users SET password_hash=? WHERE id=?",
                    (repair_hash, repair_user["id"]))
        cur.execute("INSERT INTO password_history (user_id, password_hash) VALUES (?,?)",
                    (repair_user["id"], repair_hash))
    conn.commit()
    conn.close()


def utcnow():
    """Naive UTC, consistent with the TIMESTAMP strings stored in SQLite."""
    return datetime.now(timezone.utc).replace(tzinfo=None)


def utcnow_str():
    return utcnow().strftime("%Y-%m-%d %H:%M:%S")


def pht_now():
    return datetime.now(ZoneInfo("Asia/Manila"))


def parse_ts(value):
    if not value:
        return None
    try:
        return datetime.strptime(str(value)[:19], "%Y-%m-%d %H:%M:%S")
    except (ValueError, TypeError):
        return None


init_db()


# ---------------------------------------------------------------------------
# Server-side sessions (HttpOnly, SameSite, idle timeout, ID regeneration)
# ---------------------------------------------------------------------------
SESSION_COOKIE = "eventra_sid"


def sess():
    if not hasattr(g, "eventra_session"):
        g.eventra_session = {}
        g.eventra_sid = None
    return g.eventra_session


def flash_msg(message, category="info"):
    sess().setdefault("flashes", []).append({"message": str(message), "category": category})


def ordinal(n):
    """1 -> 1st, 2 -> 2nd, 3 -> 3rd, 11 -> 11th, etc."""
    if 10 <= n % 100 <= 20:
        suffix = "th"
    else:
        suffix = {1: "st", 2: "nd", 3: "rd"}.get(n % 10, "th")
    return f"{n}{suffix}"


def csrf_token():
    token = sess().get("csrf")
    if not token:
        token = secrets.token_urlsafe(32)
        sess()["csrf"] = token
    return token


def regenerate_session():
    """Rotate the session identifier after a successful authentication."""
    old = getattr(g, "eventra_sid", None)
    if old:
        conn = get_db_connection()
        conn.execute("DELETE FROM sessions WHERE sid = ?", (old,))
        conn.commit()
        conn.close()
    g.eventra_sid = None
    g.eventra_session = {}


def _load_session():
    sid = request.cookies.get(SESSION_COOKIE)
    g.eventra_sid = sid
    g.eventra_session = {}
    if not sid:
        return
    conn = get_db_connection()
    row = conn.execute("SELECT data, last_activity, absolute_expiry FROM sessions WHERE sid = ?",
                       (sid,)).fetchone()
    now = time.time()
    if row is not None:
        try:
            payload = json.loads(row["data"])
        except (ValueError, TypeError):
            payload = {}
        idle = now - float(row["last_activity"])
        # The short demo idle timeout applies only to authenticated sessions.
        # Anonymous CSRF/CAPTCHA sessions get a long window instead.
        idle_limit = IDLE_SECONDS if payload.get("user_id") else PUBLIC_SESSION_SECONDS
        if idle > idle_limit or now > float(row["absolute_expiry"]):
            conn.execute("DELETE FROM sessions WHERE sid = ?", (sid,))
            conn.commit()
            g.eventra_sid = None
        else:
            g.eventra_session = payload
    conn.close()


@app.before_request
def security_gate():
    _load_session()
    # POST requests must carry a CSRF token from this exact session.
    if request.method == "POST":
        supplied = request.form.get("csrf_token") or request.headers.get("X-CSRF-Token", "")
        expected = sess().get("csrf", "")
        if not expected or not supplied or not hmac.compare_digest(str(supplied), str(expected)):
            log_event("CSRF_REJECTED", details=request.endpoint or request.path)
            return render_template("error.html", code=403,
                                   message="Forbidden: invalid or missing CSRF token."), 403
    # No activity log or script file is reachable through a browser URL.
    path = request.path.lower()
    if path.startswith(("/scripts/", "/config", "/eventra_config", "/instance/", "/data/")):
        abort(404)
    return None


@app.after_request
def persist_session_and_headers(response):
    if getattr(g, "skip_session_persist", False):
        response.headers["X-Frame-Options"] = "DENY"
        response.headers["X-Content-Type-Options"] = "nosniff"
        response.headers["Referrer-Policy"] = "no-referrer"
        response.headers["Cache-Control"] = "no-store"
        return response
    data = getattr(g, "eventra_session", None)
    sid = getattr(g, "eventra_sid", None)
    now = time.time()
    conn = get_db_connection()
    if data:
        if not sid:
            sid = secrets.token_urlsafe(32)
        if data.get("_permanent"):
            lifetime = 7 * 24 * 3600
        elif data.get("user_id"):
            lifetime = IDLE_SECONDS
        else:
            lifetime = PUBLIC_SESSION_SECONDS
        absolute = now + lifetime
        payload = {k: v for k, v in data.items() if not k.startswith("_")}
        conn.execute("""INSERT INTO sessions (sid, data, last_activity, absolute_expiry)
                        VALUES (?,?,?,?)
                        ON CONFLICT(sid) DO UPDATE SET data=excluded.data,
                        last_activity=excluded.last_activity,
                        absolute_expiry=excluded.absolute_expiry""",
                     (sid, json.dumps(payload), now, absolute))
        conn.commit()
        response.set_cookie(SESSION_COOKIE, sid, httponly=True,
                            samesite="Lax", secure=request.is_secure, path="/")
    elif sid:
        conn.execute("DELETE FROM sessions WHERE sid = ?", (sid,))
        conn.commit()
        response.delete_cookie(SESSION_COOKIE, path="/")
    conn.close()
    response.headers["X-Frame-Options"] = "DENY"
    response.headers["X-Content-Type-Options"] = "nosniff"
    response.headers["Referrer-Policy"] = "no-referrer"
    response.headers["Cache-Control"] = "no-store"
    return response


def unread_notification_count():
    uid = sess().get("user_id")
    if not uid:
        return 0
    conn = get_db_connection()
    count = conn.execute(
        "SELECT COUNT(*) c FROM notifications WHERE user_id=? AND is_read=0", (uid,)
    ).fetchone()["c"]
    conn.close()
    return count


@app.context_processor
def inject_common():
    s = sess()
    # Generate the visible CAPTCHA question on page loads. POST requests keep
    # the existing answer so verify_captcha() can check it.
    if request.method == "GET":
        for _purpose in ("login", "admin", "register", "forgot"):
            if not s.get("captcha_" + _purpose):
                set_basic_captcha(_purpose)
    return {
        "csrf_token": csrf_token(),
        "flashes": s.pop("flashes", []),
        "form_errors": s.pop("form_errors", {}),
        "form_values": s.pop("form_values", {}),
        "active_tab": s.pop("active_tab", "login"),
        "register_step": s.pop("register_step", 1),
        "s": s,
        "prospect": PROSPECT,
        "system_name": SYSTEM_NAME,
        "system_subtitle": SYSTEM_SUBTITLE,
        "system_description": SYSTEM_DESCRIPTION,
        "seed": SEED,
        "idle_seconds": IDLE_SECONDS,
        "lockout": lockout_info(),
        "questions": QUESTION_BANK,
        "name_extensions": NAME_EXTENSIONS,
        "ticket_types": TICKET_TYPES,
        "recaptcha_site_key": conf("RECAPTCHA_SITE_KEY", ""),
        "privacy_version": PRIVACY_VERSION,
        "sender_email": conf("SENDER_EMAIL", ""),
        "captcha_mode": conf("CAPTCHA_MODE", "recaptcha"),
        "captcha_nonce": secrets.token_hex(4),
        "notification_unread": unread_notification_count(),
    }


# ---------------------------------------------------------------------------
# Logging, e-mail, CAPTCHA, OTP, lockout helpers
# ---------------------------------------------------------------------------
def log_event(event_type, username_typed="", user_id=None, details=""):
    try:
        conn = get_db_connection()
        conn.execute("""INSERT INTO activity_log
            (event_type, username_typed, user_id, ip_address, user_agent, details, created_at)
            VALUES (?,?,?,?,?,?,?)""",
            (event_type, str(username_typed)[:200], user_id,
             request.remote_addr or "0.0.0.0",
             str(request.headers.get("User-Agent", ""))[:300],
             str(details)[:500], utcnow_str()))
        conn.commit()
        conn.close()
    except Exception:
        logging.exception("Could not write activity log entry %s", event_type)


def add_notification(conn, user_id, reservation_id, kind, title, message, details=""):
    """Persist a user notification. Caller commits the connection."""
    conn.execute("""INSERT INTO notifications
        (user_id, reservation_id, type, title, message, details, created_at)
        VALUES (?,?,?,?,?,?,?)""",
        (user_id, reservation_id, kind, title[:150], message[:500],
         str(details or "")[:500], utcnow_str()))


def send_mail(to, subject, body):
    if not conf("SENDER_PASSWORD"):
        logging.warning("SMTP app password is not configured; mail not sent to %s", to)
        return False
    msg = MIMEText(body)
    msg["Subject"] = subject
    msg["From"] = conf("SENDER_EMAIL")
    msg["To"] = to
    last_error = None
    for attempt in range(2):
        try:
            with smtplib.SMTP_SSL("smtp.gmail.com", 465, timeout=20) as server:
                server.login(conf("SENDER_EMAIL"), conf("SENDER_PASSWORD"))
                server.send_message(msg)
            return True
        except Exception as exc:
            last_error = exc
            if attempt == 0:
                time.sleep(2)
    logging.exception("SMTP failure sending to %s after 2 attempts: %s", to, last_error)
    return False


def send_mail_async(to, subject, body):
    """Send mail in a daemon thread so login never waits on SMTP."""
    worker = threading.Thread(target=send_mail, args=(to, subject, body), daemon=True)
    worker.start()


def send_otp_email_async(email, purpose, code, expires_at):
    """Queue OTP delivery without blocking the redirect to /verify-otp."""
    worker = threading.Thread(
        target=send_otp_email, args=(email, purpose, code, expires_at), daemon=True
    )
    worker.start()


def send_alert_email_async(user, subject, lines):
    """Queue security alerts; request data is captured before threading."""
    host_url = request.host_url.rstrip("/")
    ip_address = request.remote_addr or "0.0.0.0"
    user_agent = str(request.headers.get("User-Agent", "unknown"))[:300]
    log_event("ALERT_EMAIL_SENT", user["username"] or user["email"], user["id"],
              details=subject)
    body = (
        f"Hello {user['first_name']},\n\n{subject}\n\n" + "\n".join(lines) + "\n\n"
        "If this was not you, reset your password now:\n"
        f"{host_url}/forgot-password\n\n"
        f"Time (Philippine time): {pht_now().strftime('%Y-%m-%d %H:%M:%S')}\n"
        f"IP address: {ip_address}\n"
        f"Browser / device: {user_agent}\n"
    )
    send_mail_async(delivery_email(user), f"{PROSPECT} - {subject}", body)


def delivery_email(user):
    """Admin mail goes to the configured admin inbox, never to a placeholder address."""
    if user["role"] == "admin":
        return conf("ADMIN_EMAIL", user["email"])
    return user["email"]


def send_otp_email(email, purpose, code, expires_at):
    labels = {"register": "Verify your account", "login": "Your log-in code",
              "reset": "Password reset code"}
    expiry_pht = (expires_at + timedelta(hours=8)).strftime("%Y-%m-%d %H:%M:%S")
    body = (
        f"Hello,\n\n{PROSPECT} -- {labels.get(purpose, 'Verification code')}\n\n"
        f"Your 6-digit code is: {code}\n"
        f"It expires at {expiry_pht} Philippine time.\n\n"
        "If you did not request this code, ignore this email and consider changing your password.\n"
    )
    sent = send_mail(email, f"{PROSPECT} - {labels.get(purpose, 'Verification code')}", body)
    if not sent and conf("DEV_OTP_FALLBACK", True):
        print(f"[DEV OTP FALLBACK] {purpose} code for {email}: {code} "
              f"(expires {expiry_pht} PHT)", flush=True)
    return sent


def send_alert_email(user, subject, lines):
    body = (
        f"Hello {user['first_name']},\n\n{subject}\n\n" + "\n".join(lines) + "\n\n"
        "If this was not you, reset your password now:\n"
        f"{request.host_url.rstrip('/')}/forgot-password\n\n"
        f"Time (Philippine time): {pht_now().strftime('%Y-%m-%d %H:%M:%S')}\n"
        f"IP address: {request.remote_addr or '0.0.0.0'}\n"
        f"Browser / device: {request.headers.get('User-Agent', 'unknown')}\n"
    )
    sent = send_mail(delivery_email(user), f"{PROSPECT} - {subject}", body)
    log_event("ALERT_EMAIL_SENT", user["username"] or user["email"], user["id"],
              details=subject)
    return sent


def basic_captcha_question():
    """Five-character image CAPTCHA; the answer lives only in the session.

    Ambiguous characters (0/O/1/I) are excluded so the code stays readable.
    Comparison in verify_captcha() is case-insensitive.
    """
    alphabet = "ABCDEFGHJKLMNPQRSTUVWXYZ23456789"
    code = "".join(alphabet[secrets.randbelow(len(alphabet))] for _ in range(5))
    return code, code


def set_basic_captcha(purpose):
    """Create a fresh basic CAPTCHA for one purpose and return its question."""
    question, answer = basic_captcha_question()
    sess()["captcha_" + purpose] = answer
    sess()["captcha_q_" + purpose] = question
    if conf("DEV_OTP_FALLBACK", True):
        print(f"[DEV CAPTCHA] {purpose}: {question} answer={answer}", flush=True)
    return question


def verify_captcha(purpose="login"):
    """Server-side CAPTCHA check. The answer is never trusted from the browser."""
    if not conf("CAPTCHA_ENABLED", True):
        return True
    supplied = re.sub(r"\s+", "", request.form.get("captcha_text") or "").upper()
    expected = (sess().get("captcha_" + purpose) or "").upper()
    sess()["captcha_" + purpose] = ""  # one answer per attempt; new question needed
    return bool(expected and supplied and hmac.compare_digest(supplied, expected))


@app.route("/captcha/<purpose>.png")
def captcha_image(purpose):
    """Basic arithmetic CAPTCHA; answer kept only in the session."""
    if purpose not in ("login", "admin", "register", "forgot"):
        abort(404)
    question = sess().get("captcha_q_" + purpose)
    answer = sess().get("captcha_" + purpose)
    if not question or not answer:
        question = set_basic_captcha(purpose)
        answer = sess()["captcha_" + purpose]

    # Keep the answer and its visible question in sync in the stored session.
    sid = getattr(g, "eventra_sid", None)
    if sid:
        conn = get_db_connection()
        now = time.time()
        cur = conn.execute(
            "UPDATE sessions SET data = json_set(json_set(COALESCE(data, '{}'), ?, ?), ?, ?), "
            "last_activity = ? WHERE sid = ?",
            ("$.captcha_" + purpose, answer, "$.captcha_q_" + purpose, question, now, sid))
        if cur.rowcount == 0:
            conn.execute(
                "INSERT INTO sessions (sid, data, last_activity, absolute_expiry) "
                "VALUES (?, ?, ?, ?)",
                (sid, json.dumps({"captcha_" + purpose: answer,
                                  "captcha_q_" + purpose: question}), now,
                 now + IDLE_SECONDS))
        conn.commit()
        conn.close()
        g.skip_session_persist = True

    from io import BytesIO
    from PIL import Image, ImageDraw, ImageFont

    image = Image.new("RGB", (220, 54), (9, 14, 31))
    draw = ImageDraw.Draw(image)
    font = ImageFont.load_default(size=30)

    # Noise lines and dots: a plain text question is not an image CAPTCHA.
    for _ in range(9):
        draw.line((secrets.randbelow(220), secrets.randbelow(54),
                   secrets.randbelow(220), secrets.randbelow(54)),
                  fill=(96, 74, 40), width=1)
    for _ in range(40):
        draw.point((secrets.randbelow(220), secrets.randbelow(54)),
                   fill=(126, 108, 72))

    # Slight rotation/offset per character for distortion.
    x = 14
    for ch in question:
        glyph = Image.new("RGBA", (36, 46), (0, 0, 0, 0))
        ImageDraw.Draw(glyph).text((2, 2), ch, font=font, fill=(255, 246, 216, 255))
        glyph = glyph.rotate(secrets.randbelow(21) - 10, expand=False)
        image.paste(glyph, (x, 3 + secrets.randbelow(7)), glyph)
        x += 39

    output = BytesIO()
    image.save(output, format="PNG")
    response = make_response(output.getvalue())
    response.headers["Content-Type"] = "image/png"
    response.headers["Cache-Control"] = "no-store"
    return response


@app.route("/captcha/<purpose>/refresh")
def captcha_refresh(purpose):
    """Generate a fresh CAPTCHA and return the URL of its new image."""
    if purpose not in ("login", "admin", "register", "forgot"):
        abort(404)
    set_basic_captcha(purpose)
    return jsonify({"src": url_for("captcha_image", purpose=purpose)})


def create_otp(conn, user_id, purpose):
    code = "%06d" % secrets.randbelow(1_000_000)
    expires = utcnow() + timedelta(minutes=SEED["otp_minutes"])
    conn.execute("UPDATE otps SET used = 1 WHERE user_id = ? AND purpose = ? AND used = 0",
                 (user_id, purpose))
    conn.execute("""INSERT INTO otps
        (user_id, purpose, code_hash, expires_at, attempts, used, resend_count, last_sent_at, created_at)
        VALUES (?,?,?,?,?,?,?,?,?)""",
        (user_id, purpose, generate_password_hash(code), expires.strftime("%Y-%m-%d %H:%M:%S"),
         0, 0, 0, utcnow_str(), utcnow_str()))
    conn.commit()
    log_event("OTP_SENT", details="purpose=" + purpose, user_id=user_id)
    return code, expires


def get_user(identifier):
    conn = get_db_connection()
    user = conn.execute("SELECT * FROM users WHERE LOWER(username) = LOWER(?) "
                        "OR LOWER(email) = LOWER(?)", (identifier, identifier)).fetchone()
    conn.close()
    return user


def lockout_remaining(user):
    if not user or not user["locked_until"]:
        return 0
    until = parse_ts(user["locked_until"])
    return max(0, int((until - utcnow()).total_seconds())) if until else 0


def lockout_info():
    """Report the lockout that started in this session, even if the username field changed."""
    s = sess()
    anon_lock = s.get("anon_locked_until")
    if anon_lock:
        until = parse_ts(anon_lock)
        remaining = max(0, int((until - utcnow()).total_seconds())) if until else 0
        if remaining <= 0:
            s.pop("anon_locked_until", None)
            s["login_failed"] = 0
        else:
            return {"remaining": remaining, "tier": 0}
    uid = s.get("locked_user_id")
    user = None
    if uid:
        conn = get_db_connection()
        user = conn.execute("SELECT * FROM users WHERE id=?", (uid,)).fetchone()
        conn.close()
    if user is None:
        username = s.get("last_login_username", "")
        if not username:
            return {"remaining": 0, "tier": 0}
        user = get_user(username)
    remaining = lockout_remaining(user)
    if uid and remaining <= 0:
        s.pop("locked_user_id", None)
        s.pop("last_lock_tier", None)
    return {"remaining": remaining, "tier": user["lockout_tier"] if user else 0}


def is_ip_blocked(ip):
    conn = get_db_connection()
    row = conn.execute("SELECT blocked_until FROM ip_blocks WHERE ip_address = ? "
                       "ORDER BY id DESC LIMIT 1", (ip,)).fetchone()
    conn.close()
    if not row:
        return False, 0
    remaining = 0
    until = parse_ts(row["blocked_until"])
    if until:
        remaining = max(0, int((until - utcnow()).total_seconds()))
    return remaining > 0, remaining


def count_ip_failures(ip):
    conn = get_db_connection()
    cutoff = (utcnow() - timedelta(seconds=IP_WINDOW_SECONDS)).strftime("%Y-%m-%d %H:%M:%S")
    row = conn.execute("SELECT COUNT(*) AS c FROM activity_log WHERE event_type='LOGIN_FAILED' "
                       "AND ip_address=? AND created_at >= ?", (ip, cutoff)).fetchone()
    conn.close()
    return row["c"]


def block_ip_if_needed(ip):
    blocked, _ = is_ip_blocked(ip)
    if blocked or count_ip_failures(ip) < IP_THRESHOLD:
        return
    conn = get_db_connection()
    conn.execute("INSERT INTO ip_blocks (ip_address, blocked_until, created_at) VALUES (?,?,?)",
                 (ip, (utcnow() + timedelta(seconds=IP_BLOCK_SECONDS)).strftime("%Y-%m-%d %H:%M:%S"),
                  utcnow_str()))
    conn.commit()
    conn.close()
    log_event("IP_BLOCKED", details="ip=" + ip)


def record_failure(user, username_typed):
    """Increment the shared lockout counter; send one alert per tier/episode."""
    blocked_now, _ = is_ip_blocked(request.remote_addr or "0.0.0.0")
    if user is None:
        block_ip_if_needed(request.remote_addr or "0.0.0.0")
        return 0
    conn = get_db_connection()
    # Serialise concurrent failures on the same account: SQLite takes a write
    # lock here, so two requests cannot both read count=2 and both write 3.
    conn.execute("BEGIN IMMEDIATE")
    row = conn.execute("SELECT failed_attempts, lockout_tier, locked_until FROM users WHERE id=?",
                       (user["id"],)).fetchone()
    count = int(row["failed_attempts"] or 0) + 1
    tier = 0
    locked_until = row["locked_until"]
    if count in (3, 6, 9):
        tier = {3: 1, 6: 2, 9: 3}[count]
        seconds = LOCKOUT_SECONDS[tier]
        locked_until = (utcnow() + timedelta(seconds=seconds)).strftime("%Y-%m-%d %H:%M:%S")
    conn.execute("UPDATE users SET failed_attempts=?, lockout_tier=?, locked_until=? WHERE id=?",
                 (count, tier or (row["lockout_tier"] or 0), locked_until, user["id"]))
    conn.commit()
    conn.close()
    log_event("LOGIN_FAILED", username_typed, user["id"])
    if tier:
        sess()["locked_user_id"] = user["id"]
        sess()["last_lock_tier"] = tier
        log_event("LOCKOUT_TIER_%d" % tier, username_typed, user["id"], details="failures=" + str(count))
        conn = get_db_connection()
        already = conn.execute("SELECT id FROM alert_events WHERE user_id=? AND tier=? AND episode=?",
                               (user["id"], tier, (count - 1) // 3 + 1)).fetchone()
        conn.close()
        if not already:
            conn = get_db_connection()
            conn.execute("INSERT OR IGNORE INTO alert_events (user_id,tier,episode,sent_at) VALUES (?,?,?,?)",
                         (user["id"], tier, (count - 1) // 3 + 1, utcnow_str()))
            conn.commit()
            conn.close()
            send_alert_email_async(user, "Failed sign-in attempts on your account",
                                   [f"Failed attempts: {count}",
                                    f"Lockout tier: {tier} ({LOCKOUT_SECONDS[tier]} seconds)"])
    block_ip_if_needed(request.remote_addr or "0.0.0.0")
    return count


def password_is_weak(password):
    if len(password) < SEED["password_min"] or len(password) > SEED["password_max"]:
        return True
    if not re.search(r"[A-Za-z]", password) or not re.search(r"\d", password):
        return True
    return False


def password_strength(password):
    if password_is_weak(password):
        return "Weak"
    if len(password) >= 12 or re.search(r"[^A-Za-z0-9]", password):
        return "Strong"
    return "Medium"


def check_password_history(conn, user_id, plaintext_password):
    """Refuse reuse of any of the last three passwords."""
    rows = conn.execute("SELECT password_hash FROM password_history WHERE user_id=? "
                        "ORDER BY id DESC LIMIT 3", (user_id,)).fetchall()
    return any(check_password_hash(row["password_hash"], plaintext_password) for row in rows)


# ---------------------------------------------------------------------------
# Validation (server side -- works with JavaScript disabled)
# ---------------------------------------------------------------------------
def _normalize_answer(value):
    return re.sub(r"\s+", " ", (value or "").strip()).lower()


def validate_name(value, label, required=True):
    value = (value or "").strip()
    if not value:
        return None if not required else f"{label} is required."
    if len(value) > SEED["name_max"]:
        return f"{label} must be {SEED['name_max']} characters or fewer."
    if re.search(r"\d", value):
        return f"Numbers are not allowed in {label}."
    if re.search(r"[^A-Za-z ]", value):
        return f"Special characters are not allowed in {label}."
    if "  " in value:
        return "Double space is not allowed."
    if re.search(r"([A-Za-z])\1\1", value, re.IGNORECASE):
        return "Three consecutive identical letters are not allowed."
    letters = [c for c in value if c.isalpha()]
    if letters and value.upper() == value:
        return "Do not use all capital letters."
    if value[0].islower():
        return "First letter of your name must be capital."
    if len(value) < 2:
        return f"{label} must be at least 2 characters."
    for word in value.split():
        if word[0] != word[0].upper() or word[1:] != word[1:].lower():
            return f"{label} must be in Title Case (e.g. Juan Carlo)."
    return None


def validate_title_place(value, label):
    value = (value or "").strip()
    if not value:
        return f"{label} is required."
    if len(value) < 2 or len(value) > 50:
        return f"{label} must be 2 to 50 characters."
    if not re.fullmatch(r"[A-Za-z]+(?: [A-Za-z]+)*", value):
        return f"{label} may contain letters and spaces only."
    if value != value.title():
        return f"{label} must be in Title Case."
    return None


def calculate_age(birthdate):
    try:
        born = datetime.strptime(birthdate, "%Y-%m-%d").date()
    except (ValueError, TypeError):
        return None
    today = utcnow().date()
    if born > today:
        return None
    return today.year - born.year - ((today.month, today.day) < (born.month, born.day))


def validate_registration(form):
    e = {}
    v = {}
    fields = [
        "id_number", "first_name", "middle_name", "last_name", "name_extension",
        "extension_other", "birthdate", "purok", "barangay", "city", "province",
        "country", "zip", "email", "username", "ticket_type", "event_date",
        "ticket_reference", "special_requests", "security_q1", "security_q2",
        "security_q3", "privacy_consent",
    ]
    for f in fields:
        v[f] = (form.get(f) or "").strip()

    # ID number (primary business key)
    if not re.fullmatch(r"\d{4}-\d{4}", v["id_number"]):
        e["id_number"] = "ID Number must follow the format xxxx-xxxx."

    # Names
    e["first_name"] = validate_name(v["first_name"], "First Name")
    e["middle_name"] = validate_name(v["middle_name"], "Middle Name", required=False)
    e["last_name"] = validate_name(v["last_name"], "Family Name")
    if v["name_extension"] not in NAME_EXTENSIONS:
        e["name_extension"] = "Please select a valid name extension."
    elif v["name_extension"] == "Other":
        if v["extension_other"] not in LEGACY_EXTENSIONS:
            e["extension_other"] = "Please enter a valid extension (I, II, III, IV, IX or X)."

    # Birthdate / age
    if not v["birthdate"]:
        e["birthdate"] = "Birthdate is required."
    elif not parse_ts(v["birthdate"] + " 00:00:00"):
        e["birthdate"] = "Please enter a valid birthdate."
    else:
        age = calculate_age(v["birthdate"])
        if age is None:
            e["birthdate"] = "Birthdate cannot be in the future."
        elif age < 18:
            e["birthdate"] = "You must be at least 18 years old to register."

    # Address
    purok = v["purok"]
    if not purok:
        e["purok"] = "Purok / Street is required."
    elif not 3 <= len(purok) <= 50 or not re.fullmatch(r"[A-Za-z0-9]+(?: [A-Za-z0-9]+)*", purok):
        e["purok"] = "Purok / Street must be 3-50 letters, digits and single spaces."
    for key, label in (("barangay", "Barangay"), ("city", "Municipality / City"),
                       ("province", "Province"), ("country", "Country")):
        problem = validate_title_place(v[key], label)
        if problem:
            e[key] = problem
    if not re.fullmatch(r"\d{4}", v["zip"]):
        e["zip"] = "ZIP Code must be exactly 4 digits."

    # Email / username
    email = v["email"].lower()
    v["email"] = email
    if not email:
        e["email"] = "Email is required."
    elif len(email) > 100 or not re.fullmatch(r"[^@\s]+@[^@\s]+\.[A-Za-z]{2,}", email):
        e["email"] = "Please enter a valid email address."
    username = v["username"]
    if not re.fullmatch(r"[A-Za-z][A-Za-z0-9]{%d,%d}" %
                        (SEED["username_min"] - 1, SEED["username_max"] - 1), username):
        e["username"] = (f"Username must be {SEED['username_min']} to {SEED['username_max']} characters, "
                         "start with a letter, and use letters and digits only.")

    # Passwords
    password = form.get("password", "")
    confirm = form.get("confirm_password", "")
    if not password or not confirm:
        e["password"] = "Password and Re-enter Password are required."
    elif password != confirm:
        e["confirm_password"] = "Passwords do not match."
    elif password_is_weak(password):
        e["password"] = "Password must be at least 8 characters and include a letter and a number."
    elif len(password) > SEED["password_max"]:
        e["password"] = f"Password must be {SEED['password_max']} characters or fewer."

    # Security questions and answers
    for i in (1, 2, 3):
        q = v.get(f"security_q{i}")
        a = (form.get(f"security_a{i}") or "").strip()
        v[f"security_q{i}"] = q
        if q not in QUESTION_BANK:
            e[f"security_q{i}"] = "Please choose a valid security question."
        if not 2 <= len(a) <= 50 or not re.fullmatch(r"[A-Za-z]+(?: [A-Za-z]+)*", a):
            e[f"security_a{i}"] = "Answer must be 2-50 characters, letters and spaces only, with no double spaces."
        else:
            v[f"security_a{i}"] = _normalize_answer(a)

    selected = [v.get(f"security_q{i}") for i in (1, 2, 3)]
    if len(set(selected)) != 3:
        e["security_q3"] = "Each security question must be different."

    # System fields
    if v["ticket_type"] not in TICKET_TYPES:
        e["ticket_type"] = "Please select a valid ticket type."
    if not v["event_date"]:
        e["event_date"] = "Event Date is required."
    elif not parse_ts(v["event_date"] + " 00:00:00") or v["event_date"] < utcnow().strftime("%Y-%m-%d"):
        e["event_date"] = "Event Date must be a valid date and cannot be in the past."
    if not re.fullmatch(r"\d{4}-\d{4}", v["ticket_reference"]):
        e["ticket_reference"] = "Ticket Reference must follow the format xxxx-xxxx."
    special = v["special_requests"]
    if special and (len(special) > 200 or not re.fullmatch(r"[A-Za-z0-9 ,.]+", special)):
        e["special_requests"] = "Special Requests may contain letters, digits, spaces, commas and periods only (200 characters or fewer)."

    if not form.get("privacy_consent"):
        e["privacy_consent"] = "You must agree to the Privacy Notice to register."

    # Uniqueness (checked only when the individual formats are valid)
    conn = get_db_connection()
    if not e.get("id_number") and conn.execute("SELECT 1 FROM users WHERE id_number=?", (v["id_number"],)).fetchone():
        e["id_number"] = "This ID Number is already registered."
    if not e.get("email") and conn.execute("SELECT 1 FROM users WHERE email=?", (email,)).fetchone():
        e["email"] = "This email is already registered."
    if not e.get("username") and conn.execute("SELECT 1 FROM users WHERE username=?", (username,)).fetchone():
        e["username"] = "This username is already taken."
    if not e.get("ticket_reference"):
        ref_hash = hashlib.sha256(v["ticket_reference"].encode()).hexdigest()
        if conn.execute("SELECT 1 FROM users WHERE ticket_reference_hash=?", (ref_hash,)).fetchone():
            e["ticket_reference"] = "This Ticket Reference is already registered."
    conn.close()

    # Optional fields legitimately return None ("no error"); drop those keys so
    # an all-valid form is not mistaken for a failed one.
    e = {key: message for key, message in e.items() if message}
    v.pop("privacy_consent", None)
    for key in ("password", "confirm_password"):
        v.pop(key, None)
    return e, v


# ---------------------------------------------------------------------------
# Routes -- public pages
# ---------------------------------------------------------------------------
@app.route("/")
def index():
    return render_template("index.html")


@app.route("/privacy")
def privacy():
    return render_template("privacy.html")


@app.route("/api/username-check")
def username_check():
    username = (request.args.get("username") or "").strip()
    valid = bool(re.fullmatch(r"[A-Za-z][A-Za-z0-9]{%d,%d}" %
                              (SEED["username_min"] - 1, SEED["username_max"] - 1), username))
    taken = False
    if valid:
        conn = get_db_connection()
        taken = bool(conn.execute("SELECT 1 FROM users WHERE username = ?", (username,)).fetchone())
        conn.close()
    return jsonify({"valid": valid, "taken": taken})


@app.route("/register", methods=["GET", "POST"])
def register():
    # Dedicated registration page; the POST path below is the existing auth flow.
    if request.method == "GET":
        return render_template("register.html")
    # Honeypot: real users never see this field; bots fill it. Fail silently.
    if request.form.get("website"):
        flash_msg("If this email is available, your account has been created.", "success")
        return redirect(url_for("register"))
    if not verify_captcha("register"):
        log_event("CAPTCHA_FAILED", details="register")
        flash_msg("CAPTCHA code did not match. Click Refresh and type the current code exactly.", "error")
        return redirect(url_for("register"))

    errors, values = validate_registration(request.form)
    if errors:
        sess()["form_errors"] = errors
        step_fields = {
            1: ("id_number", "birthdate", "first_name", "middle_name", "last_name",
                "name_extension", "extension_other"),
            2: ("purok", "barangay", "city", "province", "country", "zip"),
            3: ("email", "username", "password", "confirm_password"),
            4: ("security_q1", "security_q2", "security_q3",
                "security_a1", "security_a2", "security_a3"),
            5: ("ticket_type", "event_date", "ticket_reference", "special_requests",
                "privacy_consent"),
        }
        first_step = next((step for step in range(1, 6)
                           if any(k in errors for k in step_fields[step])), 5)
        sess()["register_step"] = first_step
        form_values = {k: val for k, val in values.items()
                       if not k.startswith("security_a")}
        # Keep the read-only Age visible even when JavaScript is turned off.
        form_values["age"] = calculate_age(values.get("birthdate", "")) or ""
        sess()["form_values"] = form_values
        sess()["active_tab"] = "register"
        return redirect(url_for("register"))

    fid = request.form["first_name"].strip()
    email = values["email"]
    conn = get_db_connection()
    pwhash = generate_password_hash(request.form["password"])
    new_user = conn.execute("""INSERT INTO users
        (id_number, username, first_name, middle_name, last_name, name_extension,
         extension_other, birthdate, age, purok, barangay, city, province, country,
         zip, email, password_hash, role, is_active, consent_at, consent_version,
         security_q1, security_a1, security_q2, security_a2, security_q3, security_a3,
         ticket_type, event_date, ticket_reference_enc, ticket_reference_hash,
         special_requests, created_at)
        VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)""",
        (values["id_number"], values["username"], fid, values["middle_name"],
         values["last_name"], values["name_extension"], values["extension_other"],
         values["birthdate"], calculate_age(values["birthdate"]), values["purok"],
         values["barangay"], values["city"], values["province"], values["country"],
         values["zip"], email, pwhash, "user", 0, utcnow_str(), PRIVACY_VERSION,
         values["security_q1"], generate_password_hash(values["security_a1"]),
         values["security_q2"], generate_password_hash(values["security_a2"]),
         values["security_q3"], generate_password_hash(values["security_a3"]),
         values["ticket_type"], values["event_date"],
         encrypt_value(values["ticket_reference"]),
         hashlib.sha256(values["ticket_reference"].encode()).hexdigest(),
         values["special_requests"], utcnow_str()))
    uid = new_user.lastrowid
    conn.execute("INSERT INTO password_history (user_id, password_hash) VALUES (?,?)", (uid, pwhash))
    code, expires = create_otp(conn, uid, "register")
    conn.close()

    log_event("REGISTERED", values["username"], uid)
    sess()["otp_context"] = {"user_id": uid, "purpose": "register",
                             "email": email, "name": fid}
    flash_msg("Account saved. Enter the 6-digit code sent to your email to activate it.", "success")
    send_otp_email_async(email, "register", code, expires)
    return redirect(url_for("verify_otp_page"))


# ---------------------------------------------------------------------------
# Login (password -> OTP -> session)
# ---------------------------------------------------------------------------
def begin_login(force_admin=False):
    # Admin login is protected by CSRF, lockout, password and OTP. CAPTCHA is
    # kept on the public login, registration and forgot-password forms only.
    if not force_admin and not verify_captcha("login"):
        log_event("CAPTCHA_FAILED", details="login")
        flash_msg("CAPTCHA code did not match. Click Refresh and type the current code exactly.", "error")
        return redirect(url_for("index"))

    identifier = (request.form.get("username") or "").strip().lower()
    password = request.form.get("password", "")
    remember = bool(request.form.get("remember"))
    sess()["last_login_username"] = identifier
    generic = "Invalid username or password."

    def failed_attempt_message():
        """Show at most attempts 1-3; the visible counter is session-only."""
        attempt = min(int(sess().get("login_failed", 0)), 3)
        base = f"{ordinal(attempt)} attempt - {generic}"
        if attempt < 3:
            stored = int(user["failed_attempts"] or 0) if user else 0
            next_tier = min(3, (stored // 3) + 1)
            left = 3 - attempt
            return (f"{base} {left} {'attempt' if left == 1 else 'attempts'} remaining "
                    f"before a {LOCKOUT_SECONDS[next_tier]}-second lockout.")
        tier = int(sess().get("last_lock_tier", 1))
        return f"{base} Account locked for {LOCKOUT_SECONDS[tier]} seconds."

    if not identifier or not password:
        flash_msg("Please enter your username and password.", "error")
        return redirect(url_for("admin_login_page") if force_admin else url_for("index"))

    # Unknown usernames cannot be stored per account, so their throttle lives
    # in the server-side session. The response is identical to a locked account.
    anon_lock = sess().get("anon_locked_until")
    if anon_lock:
        until = parse_ts(anon_lock)
        left = max(0, int((until - utcnow()).total_seconds())) if until else 0
        if left > 0:
            flash_msg(f"Too many failed attempts. Try again in {left} seconds.", "error")
            return redirect(url_for("admin_login_page") if force_admin else url_for("index"))
        sess().pop("anon_locked_until", None)
        sess()["login_failed"] = 0

    ip = request.remote_addr or "0.0.0.0"
    blocked, remaining = is_ip_blocked(ip)
    if blocked:
        flash_msg(f"Too many failed attempts. Try again in {remaining} seconds.", "error")
        return redirect(url_for("admin_login_page") if force_admin else url_for("index"))

    user = get_user(identifier)
    # The server clears an expired lock and resets the counter to zero.
    if user and user["locked_until"] and lockout_remaining(user) <= 0:
        conn = get_db_connection()
        # Keep the cumulative count so the next set of 3 failures escalates.
        conn.execute("UPDATE users SET lockout_tier=0, locked_until=NULL "
                     "WHERE id=?", (user["id"],))
        conn.commit()
        conn.close()
        log_event("LOGIN_UNLOCKED", identifier, user["id"])
        user = get_user(identifier)
        sess()["login_failed"] = 0
        sess().pop("locked_user_id", None)
        sess().pop("last_lock_tier", None)
    if user is None:
        check_password_hash(DUMMY_HASH, password)
        log_event("LOGIN_FAILED", identifier)
        record_failure(None, identifier)
        count = min(int(sess().get("login_failed", 0)) + 1, 3)
        sess()["login_failed"] = count
        if count >= 3:
            sess()["anon_locked_until"] = (utcnow() + timedelta(seconds=LOCKOUT_SECONDS[1])) \
                .strftime("%Y-%m-%d %H:%M:%S")
        flash_msg(failed_attempt_message(), "error")
        return redirect(url_for("admin_login_page") if force_admin else url_for("index"))

    remaining_lock = lockout_remaining(user)
    if remaining_lock > 0:
        flash_msg(f"Account temporarily locked. Try again in {remaining_lock} seconds.", "error")
        return redirect(url_for("admin_login_page") if force_admin else url_for("index"))

    if not check_password_hash(user["password_hash"], password):
        count = record_failure(user, identifier)
        sess()["login_failed"] = min(count, 3)
        flash_msg(failed_attempt_message(), "error")
        return redirect(url_for("admin_login_page") if force_admin else url_for("index"))

    if force_admin and user["role"] != "admin":
        flash_msg("Invalid username or password.", "error")
        return redirect(url_for("admin_login_page"))
    if not user["is_active"]:
        flash_msg("Please verify your account with the code sent to your email.", "error")
        return redirect(url_for("index"))

    conn = get_db_connection()
    conn.execute("UPDATE users SET failed_attempts=0, lockout_tier=0, locked_until=NULL WHERE id=?",
                 (user["id"],))
    code, expires = create_otp(conn, user["id"], "login")
    conn.close()
    sess().pop("anon_locked_until", None)
    sess().pop("locked_user_id", None)
    sess().pop("last_lock_tier", None)
    recipient = delivery_email(user)
    sess()["otp_context"] = {"user_id": user["id"], "purpose": "login",
                             "email": recipient, "name": user["first_name"],
                             "role": user["role"], "remember": remember}
    sess().pop("login_failed", None)
    send_otp_email_async(recipient, "login", code, expires)
    flash_msg("A 6-digit log-in code has been sent to your email.", "success")
    return redirect(url_for("verify_otp_page"))


@app.route("/login", methods=["POST"])
def login():
    return begin_login(False)


@app.route("/admin/login", methods=["GET"])
def admin_login_page():
    return render_template("admin_login.html")


@app.route("/admin/login", methods=["POST"])
def admin_login():
    return begin_login(True)


# ---------------------------------------------------------------------------
# OTP verification and resend
# ---------------------------------------------------------------------------
@app.route("/verify-otp", methods=["GET"])
def verify_otp_page():
    if not sess().get("otp_context"):
        return redirect(url_for("index"))
    return render_template("verify_otp.html", ctx=sess()["otp_context"])


@app.route("/verify-otp", methods=["POST"])
def verify_otp_submit():
    ctx = sess().get("otp_context")
    if not ctx:
        return redirect(url_for("index"))
    code = re.sub(r"\D", "", request.form.get("otp") or "")
    conn = get_db_connection()
    row = conn.execute("SELECT * FROM otps WHERE user_id=? AND purpose=? ORDER BY id DESC LIMIT 1",
                       (ctx["user_id"], ctx["purpose"])).fetchone()
    if row is None or row["used"] or row["attempts"] >= OTP_MAX_ATTEMPTS:
        conn.close()
        flash_msg("This code is no longer valid. Please request a new one.", "error")
        return redirect(url_for("verify_otp_page"))
    expires = parse_ts(row["expires_at"])
    if not expires or utcnow() > expires:
        conn.close()
        conn = get_db_connection()
        conn.execute("UPDATE otps SET used=1 WHERE id=?", (row["id"],))
        conn.commit()
        conn.close()
        log_event("OTP_FAILED", ctx.get("email"), ctx["user_id"], "expired")
        flash_msg("The verification code has expired. Please request a new one.", "error")
        return redirect(url_for("verify_otp_page"))

    if not check_password_hash(row["code_hash"], code):
        attempts = int(row["attempts"]) + 1
        conn.execute("UPDATE otps SET attempts=?%s WHERE id=?" % (", used=1" if attempts >= OTP_MAX_ATTEMPTS else ""),
                     (attempts, row["id"]))
        conn.commit()
        conn.close()
        log_event("OTP_FAILED", ctx.get("email"), ctx["user_id"], "attempt " + str(attempts))
        flash_msg("Invalid verification code. Use only the newest code from your email. " +
                  ("Too many attempts; request a new code." if attempts >= OTP_MAX_ATTEMPTS
                   else f"{OTP_MAX_ATTEMPTS - attempts} attempt(s) remaining."), "error")
        return redirect(url_for("verify_otp_page"))

    conn.execute("UPDATE otps SET used=1 WHERE id=?", (row["id"],))
    conn.commit()
    conn.close()

    if ctx["purpose"] == "register":
        conn = get_db_connection()
        conn.execute("UPDATE users SET is_active=1, verified_at=? WHERE id=?",
                     (utcnow_str(), ctx["user_id"]))
        conn.commit()
        conn.close()
        log_event("ACCOUNT_VERIFIED", ctx.get("email"), ctx["user_id"])
        sess().pop("otp_context", None)
        flash_msg("Account verified. You can now log in.", "success")
        return redirect(url_for("index"))

    if ctx["purpose"] == "login":
        conn = get_db_connection()
        user = conn.execute("SELECT * FROM users WHERE id=?", (ctx["user_id"],)).fetchone()
        conn.close()
        regenerate_session()
        s = sess()
        s["csrf"] = secrets.token_urlsafe(32)
        s["user_id"] = user["id"]
        s["user_name"] = f"{user['first_name']} {user['last_name']}"
        s["user_email"] = user["email"]
        s["user_role"] = user["role"]
        if ctx.get("remember"):
            s["_permanent"] = True
        log_event("LOGIN_SUCCESS", user["username"], user["id"], "session created")
        flash_msg(f"Welcome, {user['first_name']}!", "success")
        return redirect(url_for("admin_dashboard") if user["role"] == "admin" else url_for("dashboard"))

    # Password reset OTP
    s = sess()
    s["pwreset_otp_ok"] = True
    s["pwreset_user_id"] = ctx["user_id"]
    s.pop("otp_context", None)
    flash_msg("Code accepted. You may now set a new password.", "success")
    return redirect(url_for("reset_password_page"))


@app.route("/otp/resend", methods=["POST"])
def otp_resend():
    ctx = sess().get("otp_context")
    if not ctx:
        return redirect(url_for("index"))
    conn = get_db_connection()
    row = conn.execute("SELECT * FROM otps WHERE user_id=? AND purpose=? ORDER BY id DESC LIMIT 1",
                       (ctx["user_id"], ctx["purpose"])).fetchone()
    if row:
        sent = parse_ts(row["last_sent_at"])
        if sent and (utcnow() - sent).total_seconds() < OTP_RESEND_COOLDOWN:
            conn.close()
            flash_msg("Please wait 60 seconds before requesting another code.", "error")
            return redirect(url_for("verify_otp_page"))
        since = (utcnow() - timedelta(minutes=15)).strftime("%Y-%m-%d %H:%M:%S")
        resends = conn.execute("SELECT COUNT(*) AS c FROM otps WHERE user_id=? AND purpose=? "
                               "AND created_at >= ?", (ctx["user_id"], ctx["purpose"], since)).fetchone()["c"]
        if resends - 1 >= OTP_MAX_RESENDS:  # count only re-sends, not the original code
            conn.close()
            flash_msg("Too many resends. Please restart the flow.", "error")
            return redirect(url_for("index"))
    conn.close()

    conn = get_db_connection()
    code, expires = create_otp(conn, ctx["user_id"], ctx["purpose"])
    conn.close()
    send_otp_email_async(ctx["email"], ctx["purpose"], code, expires)
    flash_msg("A new code has been sent to your email.", "success")
    return redirect(url_for("verify_otp_page"))


# ---------------------------------------------------------------------------
# Forgot / change password
# ---------------------------------------------------------------------------
@app.route("/forgot-password", methods=["GET"])
def forgot_password_page():
    return render_template("forgot_password.html")


@app.route("/forgot-password", methods=["POST"])
def forgot_password_start():
    if not verify_captcha("forgot"):
        log_event("CAPTCHA_FAILED", details="forgot-password")
        flash_msg("CAPTCHA code did not match. Click Refresh and type the current code exactly.", "error")
        return redirect(url_for("forgot_password_page"))
    identifier = (request.form.get("username") or "").strip().lower()
    if not identifier:
        flash_msg("Please enter your username.", "error")
        return redirect(url_for("forgot_password_page"))
    blocked, remaining = is_ip_blocked(request.remote_addr or "0.0.0.0")
    if blocked:
        flash_msg(f"Too many failed attempts. Try again in {remaining} seconds.", "error")
        return redirect(url_for("forgot_password_page"))
    user = get_user(identifier)
    s = sess()
    s["pwreset_stage"] = "question"
    s.pop("pwreset_chosen", None)
    s["pwreset_user_id"] = user["id"] if user else None
    s["pwreset_username"] = identifier
    registered = [user[f"security_q{i}"] for i in (1, 2, 3)] if user else []
    # Store the exact stored question values (Q1/Q4/Q6 for new registrations,
    # legacy keys for older rows) so the server can find the matching hash.
    # Keep exactly three choices even for unknown users (no enumeration).
    allowed = [q for q in registered if q][:3]
    for q in list(SECURITY_QUESTIONS) + list(QUESTION_BANK):
        if len(allowed) >= 3:
            break
        if q not in allowed:
            allowed.append(q)
    s["pwreset_questions"] = allowed
    if user:
        log_event("RESET_REQUESTED", identifier, user["id"])
    return redirect(url_for("forgot_password_verify_page"))


@app.route("/forgot-password/verify", methods=["GET"])
def forgot_password_verify_page():
    if sess().get("pwreset_stage") != "question":
        return redirect(url_for("forgot_password_page"))
    return render_template("forgot_password_verify.html",
                           questions_list=sess().get("pwreset_questions", []),
                           chosen_question=sess().get("pwreset_chosen", ""))


@app.route("/forgot-password/verify", methods=["POST"])
def forgot_password_verify_submit():
    s = sess()
    if s.get("pwreset_stage") != "question":
        return redirect(url_for("forgot_password_page"))
    chosen = (request.form.get("security_q") or "").strip()
    allowed = s.get("pwreset_questions", [])
    match = next((q for q in allowed if q.lower() == chosen.lower()), None)
    s["pwreset_chosen"] = match or chosen
    if match is None:
        s["form_errors"] = {"security_q": "Please choose one of your registered questions."}
        return redirect(url_for("forgot_password_verify_page"))
    chosen = match

    answer = _normalize_answer(request.form.get("security_answer", ""))
    repeat = _normalize_answer(request.form.get("security_repeat", ""))
    if answer != repeat:
        s["form_errors"] = {"security_repeat": "Answers do not match."}
        return redirect(url_for("forgot_password_verify_page"))
    if not 2 <= len(answer) <= 50 or not re.fullmatch(r"[A-Za-z]+(?: [A-Za-z]+)*", answer):
        s["form_errors"] = {"security_answer":
                            "Answer must be 2-50 characters, letters and spaces only, with no double spaces."}
        return redirect(url_for("forgot_password_verify_page"))

    uid = s.get("pwreset_user_id")
    user = None
    if uid:
        conn = get_db_connection()
        user = conn.execute("SELECT * FROM users WHERE id=?", (uid,)).fetchone()
        conn.close()

    # Find which of the user's three registered slots owns the chosen question.
    target_hash = None
    if user and user["is_active"]:
        for i in (1, 2, 3):
            if user[f"security_q{i}"] == chosen:
                target_hash = user[f"security_a{i}"]
                break
    correct = False
    if target_hash:
        correct = check_password_hash(target_hash, answer)
    else:
        # Unknown user, admin, or legacy row with no answer: spend the same hash
        # work and fail generically instead of passing None (which raises 500).
        check_password_hash(DUMMY_HASH, answer)
    if not correct:
        if user:
            record_failure(user, s.get("pwreset_username", ""))
        flash_msg("The answer does not match our records. Please try again.", "error")
        return redirect(url_for("forgot_password_verify_page"))

    conn = get_db_connection()
    code, expires = create_otp(conn, user["id"], "reset")
    conn.close()
    recipient = delivery_email(user)
    s["otp_context"] = {"user_id": user["id"], "purpose": "reset",
                        "email": recipient, "name": user["first_name"]}
    s.pop("pwreset_chosen", None)
    send_otp_email_async(recipient, "reset", code, expires)
    flash_msg("A password reset code has been sent to your email.", "success")
    return redirect(url_for("verify_otp_page"))


@app.route("/reset-password", methods=["GET"])
def reset_password_page():
    # Direct URL access is refused unless all earlier steps -- including OTP -- passed.
    if not sess().get("pwreset_otp_ok") or not sess().get("pwreset_user_id"):
        flash_msg("Please answer your security questions and verify the OTP first.", "error")
        return redirect(url_for("forgot_password_page"))
    return render_template("reset_password.html")


@app.route("/reset-password", methods=["POST"])
def reset_password_submit():
    s = sess()
    if not s.get("pwreset_otp_ok") or not s.get("pwreset_user_id"):
        return redirect(url_for("forgot_password_page"))
    password = request.form.get("password", "")
    confirm = request.form.get("confirm_password", "")
    if password != confirm:
        flash_msg("Mismatch Password.", "error")
        return redirect(url_for("reset_password_page"))
    if password_is_weak(password):
        flash_msg("Password must be at least 8 characters and include a letter and a number.", "error")
        return redirect(url_for("reset_password_page"))

    conn = get_db_connection()
    uid = s["pwreset_user_id"]
    pwhash = generate_password_hash(password)
    if check_password_history(conn, uid, password):
        conn.close()
        flash_msg("You cannot reuse a recent password.", "error")
        return redirect(url_for("reset_password_page"))
    user = conn.execute("SELECT * FROM users WHERE id=?", (uid,)).fetchone()
    conn.execute("UPDATE users SET password_hash=? WHERE id=?", (pwhash, uid))
    conn.execute("INSERT INTO password_history (user_id, password_hash) VALUES (?,?)", (uid, pwhash))
    conn.commit()
    conn.close()

    log_event("PASSWORD_CHANGED", user["username"], uid)
    send_alert_email_async(user, "Your password was changed",
                           ["Your password was changed successfully.",
                            "If this was not you, reset your password now."])
    for key in ("pwreset_email", "pwreset_stage", "pwreset_user_id", "pwreset_username",
                "pwreset_questions", "pwreset_otp_ok", "otp_context"):
        s.pop(key, None)
    flash_msg("Successfully Change Password.", "success")
    return redirect(url_for("index"))


# ---------------------------------------------------------------------------
# Dashboards
# ---------------------------------------------------------------------------
@app.route("/home")
def home_page():
    if not sess().get("user_id"):
        return redirect(url_for("index"))
    if sess().get("user_role") == "admin":
        return redirect(url_for("admin_dashboard"))
    return render_template("home.html", name=sess().get("user_name"))


@app.route("/dashboard")
def dashboard():
    if not sess().get("user_id"):
        flash_msg("Please log in to access your dashboard.", "error")
        return redirect(url_for("index"))
    if sess().get("user_role") == "admin":
        return redirect(url_for("admin_dashboard"))

    uid = sess().get("user_id")
    conn = get_db_connection()
    reservations = [dict(r) for r in conn.execute(
        "SELECT * FROM resort_requests WHERE user_id=? ORDER BY id DESC LIMIT 50", (uid,)
    ).fetchall()]
    review_rows = conn.execute(
        "SELECT * FROM venue_reviews WHERE user_id=? ORDER BY id DESC", (uid,)
    ).fetchall()
    reviews = {r["reservation_id"]: dict(r) for r in review_rows}
    for reservation in reservations:
        reservation["review"] = reviews.get(reservation["id"])

    notification_rows = conn.execute("""
        SELECT n.*, r.venue_name, r.reservation_date
        FROM notifications n
        LEFT JOIN resort_requests r ON r.id = n.reservation_id
        WHERE n.user_id=?
        ORDER BY n.id DESC LIMIT 50
    """, (uid,)).fetchall()
    notifications = [dict(n) for n in notification_rows]
    unread_count = sum(1 for n in notifications if not n["is_read"])
    notice = next((n for n in notifications if not n["is_read"]), None)
    if notice:
        conn.execute("UPDATE notifications SET is_read=1 WHERE id=?", (notice["id"],))
        conn.commit()
        notice["is_read"] = 1
        unread_count = max(0, unread_count - 1)
    conn.close()

    # Your Selection is only the current active request. Approved, rejected,
    # unavailable and completed records belong to history.
    selection = next((r for r in reservations if r["status"] == "pending"), None)
    return render_template("user_dashboard.html", name=sess().get("user_name"),
                           selection=selection, reservations=reservations,
                           notifications=notifications, unread_count=unread_count,
                           notice=notice, today=pht_now().date().isoformat())


@app.route("/resort/select", methods=["POST"])
def select_resort():
    """Save a member's venue choice plus preferred date for admin approval."""
    uid = sess().get("user_id")
    if not uid or sess().get("user_role") == "admin":
        flash_msg("Please log in as a member to select a resort.", "error")
        return redirect(url_for("index"))

    key = (request.form.get("venue_key") or "").strip()
    reservation_date = (request.form.get("reservation_date") or "").strip()
    venue = VENUE_CATALOG.get(key)
    if not venue:
        flash_msg("Invalid resort selection.", "error")
        return redirect(url_for("dashboard"))

    try:
        chosen_date = datetime.strptime(reservation_date, "%Y-%m-%d").date()
    except (ValueError, TypeError):
        flash_msg("Please choose a valid reservation date.", "error")
        return redirect(url_for("dashboard"))
    if chosen_date < pht_now().date():
        flash_msg("Reservation date cannot be in the past.", "error")
        return redirect(url_for("dashboard"))

    conn = get_db_connection()
    cursor = conn.execute("""INSERT INTO resort_requests
        (user_id, venue_key, venue_name, venue_location, venue_price,
         status, created_at, reservation_date)
        VALUES (?,?,?,?,?, 'pending', ?, ?)""",
        (uid, key, venue[0], venue[1], venue[2], utcnow_str(), reservation_date))
    reservation_id = cursor.lastrowid
    add_notification(
        conn, uid, reservation_id, "submitted", "Reservation submitted",
        f"Your request for {venue[0]} on {reservation_date} was sent to the admin for review.",
        venue[1]
    )
    conn.commit()
    conn.close()
    log_event("RESORT_SELECTED", sess().get("user_name", ""), uid,
              details=f"{key} on {reservation_date}")
    flash_msg("Reservation sent to the admin for approval.", "success")
    return redirect(url_for("dashboard"))


@app.route("/notifications")
def notifications_page():
    uid = sess().get("user_id")
    if not uid:
        flash_msg("Please log in to view your notifications.", "error")
        return redirect(url_for("index"))
    conn = get_db_connection()
    notifications = [dict(r) for r in conn.execute("""
        SELECT n.*, r.venue_name, r.reservation_date, r.status AS reservation_status
        FROM notifications n
        LEFT JOIN resort_requests r ON r.id = n.reservation_id
        WHERE n.user_id=?
        ORDER BY n.id DESC LIMIT 100
    """, (uid,)).fetchall()]
    conn.close()
    return render_template("notifications.html", notifications=notifications)


@app.route("/history")
def history_page():
    uid = sess().get("user_id")
    if not uid:
        flash_msg("Please log in to view your reservation history.", "error")
        return redirect(url_for("index"))
    if sess().get("user_role") == "admin":
        return redirect(url_for("admin_dashboard"))

    conn = get_db_connection()
    reservations = [dict(r) for r in conn.execute(
        "SELECT * FROM resort_requests WHERE user_id=? ORDER BY id DESC LIMIT 100", (uid,)
    ).fetchall()]
    review_rows = conn.execute(
        "SELECT * FROM venue_reviews WHERE user_id=? ORDER BY id DESC", (uid,)
    ).fetchall()
    reviews = {r["reservation_id"]: dict(r) for r in review_rows}
    for reservation in reservations:
        reservation["review"] = reviews.get(reservation["id"])
    owner = conn.execute("SELECT ticket_reference_enc FROM users WHERE id=?", (uid,)).fetchone()
    conn.close()
    ticket_reference = ""
    if owner and owner["ticket_reference_enc"]:
        try:
            ticket_reference = decrypt_value(owner["ticket_reference_enc"])
        except Exception:
            ticket_reference = ""
    return render_template("history.html", name=sess().get("user_name"),
                           reservations=reservations, ticket_reference=ticket_reference,
                           today=pht_now().date().isoformat())


@app.route("/notifications/<int:notification_id>/read", methods=["POST"])
def notification_read(notification_id):
    uid = sess().get("user_id")
    if not uid:
        return redirect(url_for("index"))
    conn = get_db_connection()
    row = conn.execute("SELECT user_id FROM notifications WHERE id=?", (notification_id,)).fetchone()
    if not row or row["user_id"] != uid:
        conn.close()
        abort(404)
    conn.execute("UPDATE notifications SET is_read=1 WHERE id=?", (notification_id,))
    conn.commit()
    conn.close()
    next_url = request.form.get("next", "")
    if not next_url.startswith("/") or next_url.startswith("//"):
        next_url = url_for("notifications_page")
    return redirect(next_url)


@app.route("/notifications/read-all", methods=["POST"])
def notifications_read_all():
    uid = sess().get("user_id")
    if not uid:
        return redirect(url_for("index"))
    conn = get_db_connection()
    conn.execute("UPDATE notifications SET is_read=1 WHERE user_id=? AND is_read=0", (uid,))
    conn.commit()
    conn.close()
    flash_msg("All notifications marked as read.", "success")
    return redirect(url_for("notifications_page"))


@app.route("/reviews/submit", methods=["POST"])
def submit_review():
    uid = sess().get("user_id")
    if not uid or sess().get("user_role") == "admin":
        flash_msg("Please log in as a member to submit a review.", "error")
        return redirect(url_for("index"))

    try:
        reservation_id = int(request.form.get("reservation_id", ""))
        stars = int(request.form.get("stars", ""))
    except (ValueError, TypeError):
        flash_msg("Invalid review details.", "error")
        return redirect(url_for("dashboard"))
    review_text = (request.form.get("review") or "").strip()[:1000]
    if stars < 1 or stars > 5:
        flash_msg("Please choose a rating from 1 to 5 stars.", "error")
        return redirect(url_for("dashboard"))
    if len(review_text) < 3:
        flash_msg("Please write a short review before submitting.", "error")
        return redirect(url_for("dashboard"))

    conn = get_db_connection()
    row = conn.execute("SELECT * FROM resort_requests WHERE id=? AND user_id=?",
                       (reservation_id, uid)).fetchone()
    if not row:
        conn.close()
        abort(404)
    if row["status"] != "completed":
        conn.close()
        flash_msg("You can only review a completed reservation.", "error")
        return redirect(url_for("dashboard"))
    try:
        reserved_date = datetime.strptime(row["reservation_date"], "%Y-%m-%d").date()
    except (ValueError, TypeError):
        conn.close()
        flash_msg("This reservation has no valid date.", "error")
        return redirect(url_for("dashboard"))
    if reserved_date > pht_now().date():
        conn.close()
        flash_msg("You can only review after the reservation date has passed.", "error")
        return redirect(url_for("dashboard"))
    if conn.execute("SELECT 1 FROM venue_reviews WHERE reservation_id=?",
                    (reservation_id,)).fetchone():
        conn.close()
        flash_msg("You already submitted a review for this reservation.", "error")
        return redirect(url_for("dashboard"))

    conn.execute("""INSERT INTO venue_reviews
        (reservation_id, user_id, venue_key, venue_name, stars, review, created_at)
        VALUES (?,?,?,?,?,?,?)""",
        (reservation_id, uid, row["venue_key"], row["venue_name"],
         stars, review_text, utcnow_str()))
    add_notification(conn, uid, reservation_id, "review", "Review submitted",
                     f"Your {stars}-star review for {row['venue_name']} was submitted.",
                     review_text[:200])
    conn.commit()
    conn.close()
    log_event("REVIEW_SUBMITTED", row["venue_name"], uid, details=str(reservation_id))
    flash_msg("Thank you. Your review was submitted.", "success")
    return redirect(url_for("dashboard"))


def require_admin():
    if sess().get("user_role") != "admin" or not sess().get("user_id"):
        if sess().get("user_id"):
            log_event("ADMIN_ACCESS_DENIED", sess().get("user_name", ""))
            return render_template("error.html", code=403, message="Access denied."), 403
        return redirect(url_for("admin_login_page"))
    return None


@app.route("/admin/resort/<int:request_id>/<decision>", methods=["POST"])
@app.route("/admin/resort/<int:request_id>/review", methods=["POST"])
def decide_resort_request(request_id, decision=None):
    """Decide a reservation, enforce date availability, and notify the member."""
    denied = require_admin()
    if denied:
        return denied
    if decision in (None, "review", "decision"):
        decision = request.form.get("decision", "")
    if decision not in ("approve", "reject"):
        abort(404)

    remark = (request.form.get("remark") or "").strip()[:300]
    conn = get_db_connection()
    row = conn.execute("SELECT * FROM resort_requests WHERE id=?", (request_id,)).fetchone()
    if not row:
        conn.close()
        flash_msg("Resort request not found.", "error")
        return redirect(url_for("admin_dashboard"))
    if row["status"] != "pending":
        conn.close()
        flash_msg("That request was already decided.", "error")
        return redirect(url_for("admin_dashboard"))
    if not row["reservation_date"]:
        conn.close()
        flash_msg("This request has no reservation date.", "error")
        return redirect(url_for("admin_dashboard"))

    conflict = None
    if decision == "approve":
        conflict = conn.execute("""SELECT id FROM resort_requests
            WHERE id<>? AND venue_key=? AND reservation_date=? AND status='approved'
            LIMIT 1""",
            (request_id, row["venue_key"], row["reservation_date"])).fetchone()

    if conflict:
        new_status = "unavailable"
        note = remark or "Venue is already reserved on this date. Please choose another date."
        title = "Venue unavailable"
        message = (f"{row['venue_name']} is already approved for another reservation on "
                   f"{row['reservation_date']}. Please choose another date.")
        admin_flash = "Cannot approve: venue already reserved on that date. User notified."
        flash_category = "error"
    elif decision == "approve":
        new_status = "approved"
        note = remark or "Approved by administrator"
        title = "Reservation approved"
        message = (f"Your reservation for {row['venue_name']} on {row['reservation_date']} "
                   "was approved by the admin.")
        admin_flash = "Reservation approved. User notified."
        flash_category = "success"
    else:
        new_status = "rejected"
        note = remark or "Rejected by administrator"
        title = "Reservation rejected"
        message = (f"Your reservation for {row['venue_name']} on {row['reservation_date']} "
                   "was not approved. Please choose another venue or date.")
        admin_flash = "Reservation rejected. User notified."
        flash_category = "success"

    conn.execute("""UPDATE resort_requests
        SET status=?, decided_at=?, decided_by=?, decision_note=?, user_notified_at=NULL
        WHERE id=?""",
        (new_status, utcnow_str(), sess().get("user_id"), note, request_id))
    add_notification(conn, row["user_id"], request_id, new_status, title, message,
                     f"{row['venue_name']} | {row['reservation_date']} | {note}")
    conn.commit()
    user = conn.execute("SELECT email, username FROM users WHERE id=?",
                        (row["user_id"],)).fetchone()
    conn.close()

    log_event("RESORT_" + new_status.upper(), row["venue_name"], row["user_id"],
              details=str(request_id))
    if user:
        subject = {
            "approved": "Reservation approved",
            "rejected": "Reservation needs revision",
            "unavailable": "Venue unavailable for your date",
        }[new_status]
        body = (
            f"Hello {user['username']},\n\n"
            f"Your reservation for {row['venue_name']} on {row['reservation_date']} "
            f"is now {new_status}.\n{note}\n\n"
            f"Submitted: {row['created_at']} UTC\n"
        )
        send_mail_async(user["email"], f"{PROSPECT} - {subject}", body)
    flash_msg(admin_flash, flash_category)
    return redirect(url_for("admin_dashboard"))


@app.route("/admin/resort/<int:request_id>/complete", methods=["POST"])
def complete_resort_request(request_id):
    """Mark an approved reservation as Completed after its reservation date."""
    denied = require_admin()
    if denied:
        return denied

    remark = (request.form.get("remark") or "").strip()[:300]
    conn = get_db_connection()
    row = conn.execute("SELECT * FROM resort_requests WHERE id=?", (request_id,)).fetchone()
    if not row:
        conn.close()
        flash_msg("Reservation not found.", "error")
        return redirect(url_for("admin_dashboard"))
    if row["status"] != "approved":
        conn.close()
        flash_msg("Only approved reservations can be completed.", "error")
        return redirect(url_for("admin_dashboard"))
    try:
        reserved_date = datetime.strptime(row["reservation_date"], "%Y-%m-%d").date()
    except (ValueError, TypeError):
        conn.close()
        flash_msg("This reservation has no valid date.", "error")
        return redirect(url_for("admin_dashboard"))
    if reserved_date > pht_now().date():
        conn.close()
        flash_msg("You can only complete a reservation after its date has passed.", "error")
        return redirect(url_for("admin_dashboard"))

    note = remark or "Marked completed by administrator"
    conn.execute("""UPDATE resort_requests
        SET status='completed', completed_at=?, decision_note=?, user_notified_at=NULL
        WHERE id=?""", (utcnow_str(), note, request_id))
    add_notification(
        conn, row["user_id"], request_id, "completed", "Reservation completed",
        f"Your reservation for {row['venue_name']} on {row['reservation_date']} is now completed. "
        "You can submit your review.",
        note
    )
    conn.commit()
    user = conn.execute("SELECT email, username FROM users WHERE id=?", (row["user_id"],)).fetchone()
    conn.close()

    log_event("RESORT_COMPLETED", row["venue_name"], row["user_id"], details=str(request_id))
    if user:
        body = (
            f"Hello {user['username']},\n\n"
            f"Your reservation for {row['venue_name']} on {row['reservation_date']} is now completed.\n"
            f"{note}\n\nYou can now log in to submit your rating and review.\n"
        )
        send_mail_async(user["email"], f"{PROSPECT} - Reservation completed", body)
    flash_msg("Reservation marked as completed. User notified.", "success")
    return redirect(url_for("admin_dashboard"))


def dashboard_payload():
    conn = get_db_connection()
    now = utcnow()
    today_start = (pht_now().replace(hour=0, minute=0, second=0, microsecond=0)
                   .astimezone(timezone.utc).replace(tzinfo=None).strftime("%Y-%m-%d %H:%M:%S"))
    day_start = (now - timedelta(hours=24)).strftime("%Y-%m-%d %H:%M:%S")

    def count(sql, params=()):
        return conn.execute(sql, params).fetchone()["c"]

    summary = {
        "login_success": count("SELECT COUNT(*) c FROM activity_log WHERE event_type='LOGIN_SUCCESS' AND created_at>=?", (today_start,)),
        "login_failed": count("SELECT COUNT(*) c FROM activity_log WHERE event_type='LOGIN_FAILED' AND created_at>=?", (today_start,)),
        "accounts_locked": count("SELECT COUNT(*) c FROM users WHERE locked_until>?", (utcnow_str(),)),
        "ips_blocked": count("SELECT COUNT(*) c FROM ip_blocks WHERE blocked_until>?", (utcnow_str(),)),
        "otp_sent": count("SELECT COUNT(*) c FROM activity_log WHERE event_type='OTP_SENT' AND created_at>=?", (today_start,)),
        "otp_failed": count("SELECT COUNT(*) c FROM activity_log WHERE event_type='OTP_FAILED' AND created_at>=?", (today_start,)),
        "alerts": count("SELECT COUNT(*) c FROM activity_log WHERE event_type='ALERT_EMAIL_SENT' AND created_at>=?", (today_start,)),
        "total_users": count("SELECT COUNT(*) c FROM users"),
        "active_users": count("SELECT COUNT(*) c FROM users WHERE is_active=1"),
        "verified_users": count("SELECT COUNT(*) c FROM users WHERE verified_at IS NOT NULL"),
        "pending_requests": count("SELECT COUNT(*) c FROM resort_requests WHERE status='pending'"),
        "approved_requests": count("SELECT COUNT(*) c FROM resort_requests WHERE status='approved'"),
        "rejected_requests": count("SELECT COUNT(*) c FROM resort_requests WHERE status='rejected'"),
        "unavailable_requests": count("SELECT COUNT(*) c FROM resort_requests WHERE status='unavailable'"),
        "completed_requests": count("SELECT COUNT(*) c FROM resort_requests WHERE status='completed'"),
        "total_reviews": count("SELECT COUNT(*) c FROM venue_reviews"),
    }

    failed_rows = conn.execute("SELECT created_at FROM activity_log WHERE event_type='LOGIN_FAILED' "
                               "AND created_at>=?", (day_start,)).fetchall()
    buckets = {}
    for row in failed_rows:
        ts = parse_ts(row["created_at"])
        if ts:
            key = (ts + timedelta(hours=8)).strftime("%H:00")
            buckets[key] = buckets.get(key, 0) + 1
    hours = [(pht_now() - timedelta(hours=i)).strftime("%H:00") for i in range(23, -1, -1)]
    chart = [{"hour": h, "count": buckets.get(h, 0)} for h in hours]

    top_ips = []
    for row in conn.execute("""SELECT ip_address, COUNT(*) c FROM activity_log
            WHERE event_type='LOGIN_FAILED' AND created_at>=?
            GROUP BY ip_address ORDER BY c DESC LIMIT 5""", (day_start,)):
        blocked, remaining = is_ip_blocked(row["ip_address"])
        top_ips.append({"ip": row["ip_address"], "count": row["c"],
                        "blocked": blocked, "remaining": remaining})

    flags = [dict(r) for r in conn.execute(
        "SELECT pattern, target, details, flag_date FROM security_flags ORDER BY id DESC LIMIT 50")]

    where = ["1=1"]
    params = []
    date_from = request.args.get("date_from", "")
    date_to = request.args.get("date_to", "")
    event_type = request.args.get("event_type", "")
    username = request.args.get("username", "")
    ip = request.args.get("ip", "")
    if date_from:
        where.append("created_at >= ?"); params.append(date_from + " 00:00:00")
    if date_to:
        where.append("created_at <= ?"); params.append(date_to + " 23:59:59")
    if event_type:
        where.append("event_type = ?"); params.append(event_type)
    if username:
        where.append("LOWER(COALESCE(username_typed,'')) LIKE LOWER(?)"); params.append("%" + username + "%")
    if ip:
        where.append("ip_address LIKE ?"); params.append("%" + ip + "%")
    events = [dict(r) for r in conn.execute(
        "SELECT id, event_type, username_typed, user_id, ip_address, user_agent, details, created_at "
        "FROM activity_log WHERE " + " AND ".join(where) + " ORDER BY id DESC LIMIT 50", params)]

    # Read-only connection between the admin view and registered users.
    users = []
    for row in conn.execute("""
        SELECT u.id, u.username, u.email, u.role, u.is_active, u.verified_at,
               u.failed_attempts, u.lockout_tier, u.locked_until,
               (SELECT a.created_at FROM activity_log a
                WHERE a.user_id = u.id AND a.event_type = 'LOGIN_SUCCESS'
                ORDER BY a.id DESC LIMIT 1) AS last_login
        FROM users u
        ORDER BY u.id
    """).fetchall():
        if lockout_remaining(row) > 0:
            status = "Locked"
        elif row["is_active"]:
            status = "Active"
        else:
            status = "Pending"
        users.append({
            "id": row["id"],
            "username": row["username"] or "—",
            "email": row["email"],
            "role": row["role"],
            "status": status,
            "verified": "Yes" if row["verified_at"] else "No",
            "failed": row["failed_attempts"] or 0,
            "tier": row["lockout_tier"] or 0,
            "last_login": row["last_login"] or "—",
        })

    resort_requests = []
    for row in conn.execute("""
        SELECT r.id, r.user_id, r.venue_key, r.venue_name, r.venue_location,
               r.venue_price, r.status, r.created_at, r.decided_at, r.decision_note,
               r.reservation_date, r.completed_at, u.username, u.email
        FROM resort_requests r
        JOIN users u ON u.id = r.user_id
        ORDER BY CASE r.status WHEN 'pending' THEN 0 ELSE 1 END, r.id DESC
        LIMIT 50
    """).fetchall():
        conflict = conn.execute("""SELECT id FROM resort_requests
            WHERE id<>? AND venue_key=? AND reservation_date=? AND status='approved'
            LIMIT 1""",
            (row["id"], row["venue_key"], row["reservation_date"])).fetchone()
        review_row = conn.execute(
            "SELECT stars, review, created_at FROM venue_reviews WHERE reservation_id=?",
            (row["id"],)
        ).fetchone()
        try:
            reserved_date = datetime.strptime(row["reservation_date"], "%Y-%m-%d").date()
        except (ValueError, TypeError):
            reserved_date = None
        can_complete = row["status"] == "approved" and reserved_date is not None \
            and reserved_date <= pht_now().date()
        resort_requests.append({
            "id": row["id"],
            "user_id": row["user_id"],
            "username": row["username"] or "—",
            "email": row["email"],
            "venue": row["venue_name"],
            "location": row["venue_location"],
            "price": row["venue_price"],
            "reservation_date": row["reservation_date"] or "—",
            "status": row["status"],
            "available": not conflict,
            "can_complete": can_complete,
            "created_at": row["created_at"],
            "decided_at": row["decided_at"] or "—",
            "completed_at": row["completed_at"] or "—",
            "note": row["decision_note"] or "",
            "review": dict(review_row) if review_row else None,
        })

    reviews = [dict(r) for r in conn.execute("""
        SELECT vr.id, vr.reservation_id, vr.venue_key, vr.venue_name, vr.stars,
               vr.review, vr.created_at, u.username, u.email
        FROM venue_reviews vr
        JOIN users u ON u.id = vr.user_id
        ORDER BY vr.id DESC LIMIT 50
    """).fetchall()]

    venue_stats = []
    for stat in conn.execute("""
        SELECT venue_key, venue_name, COUNT(*) total, ROUND(AVG(stars), 2) average
        FROM venue_reviews
        GROUP BY venue_key, venue_name
        ORDER BY average DESC, total DESC
    """).fetchall():
        distribution = {}
        for star in range(1, 6):
            distribution[star] = conn.execute(
                "SELECT COUNT(*) c FROM venue_reviews WHERE venue_key=? AND stars=?",
                (stat["venue_key"], star)
            ).fetchone()["c"]
        venue_stats.append({
            "venue_key": stat["venue_key"],
            "venue": stat["venue_name"],
            "total": stat["total"],
            "average": stat["average"],
            "distribution": distribution,
        })

    admin_notifications = [dict(r) for r in conn.execute("""
        SELECT n.id, n.type, n.title, n.message, n.created_at, u.username
        FROM notifications n
        JOIN users u ON u.id = n.user_id
        ORDER BY n.id DESC LIMIT 50
    """).fetchall()]

    conn.close()
    return {"summary": summary, "chart": chart, "top_ips": top_ips,
            "flags": flags, "events": events, "users": users,
            "requests": resort_requests, "reviews": reviews,
            "venue_stats": venue_stats, "notifications": admin_notifications}


@app.route("/admin/dashboard")
def admin_dashboard():
    denied = require_admin()
    if denied:
        return denied
    log_event("ADMIN_VIEWED_DASHBOARD", sess().get("user_name", ""))
    return render_template("admin_dashboard.html", name=sess().get("user_name"),
                           payload=dashboard_payload())


@app.route("/admin/api/dashboard")
def admin_dashboard_data():
    if sess().get("user_role") != "admin" or not sess().get("user_id"):
        return jsonify({"error": "Unauthorized"}), 403
    return jsonify(dashboard_payload())


@app.route("/logout")
def logout():
    conn = get_db_connection()
    sid = getattr(g, "eventra_sid", None)
    if sid:
        conn.execute("DELETE FROM sessions WHERE sid=?", (sid,))
        conn.commit()
    conn.close()
    g.eventra_sid = None
    g.eventra_session = {}
    if request.args.get("reason") == "idle":
        flash_msg("You have been logged out due to inactivity.", "success")
    else:
        flash_msg("You have been logged out.", "success")
    return redirect(url_for("index"))


# ---------------------------------------------------------------------------
# Error handling / entry point
# ---------------------------------------------------------------------------
@app.errorhandler(500)
def server_error(_error):
    logging.exception("Unhandled server error")
    return render_template("error.html", code=500,
                           message="Something went wrong. Please try again later."), 500


@app.errorhandler(404)
def not_found(_error):
    return render_template("error.html", code=404, message="Page Not Found."), 404


if __name__ == "__main__":
    app.run(debug=False, host="127.0.0.1", port=5000)