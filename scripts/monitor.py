"""
IT 107 monitoring script -- run from a terminal:

    python scripts/monitor.py

Scans the last 24 hours of the activity log, detects four attack patterns,
writes one flag per pattern/target/day, and prints a console report.
It is intentionally NOT a web route; Flask returns 404 for /scripts/*.
"""

import os
import sqlite3
import sys
from collections import defaultdict
from datetime import datetime, timedelta, timezone
from zoneinfo import ZoneInfo

BASE_DIR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
PARENT_DIR = os.path.dirname(BASE_DIR)
for _p in (PARENT_DIR, BASE_DIR):
    if _p not in sys.path:
        sys.path.insert(0, _p)
try:
    import eventra_config as cfg
except ImportError:
    import config_sample as cfg

DB_NAME = getattr(cfg, "DB_NAME", os.path.join(BASE_DIR, "eventra.db"))
IP_THRESHOLD = 8 + 0  # seeded: 8 + D2, D2 = 0


def parse_ts(value):
    try:
        return datetime.strptime(str(value)[:19], "%Y-%m-%d %H:%M:%S")
    except (ValueError, TypeError):
        return None


def pht_hour(utc_naive):
    aware = utc_naive.replace(tzinfo=timezone.utc)
    return int(aware.astimezone(ZoneInfo("Asia/Manila")).hour)


def main():
    conn = sqlite3.connect(DB_NAME)
    conn.row_factory = sqlite3.Row
    since = (datetime.now(timezone.utc).replace(tzinfo=None) - timedelta(hours=24)).strftime("%Y-%m-%d %H:%M:%S")
    rows = conn.execute(
        "SELECT id, event_type, username_typed, user_id, ip_address, details, created_at "
        "FROM activity_log WHERE created_at >= ?", (since,)).fetchall()
    pht_today = datetime.now(ZoneInfo("Asia/Manila"))
    today = pht_today.strftime("%Y-%m-%d")

    findings = []  # (severity, pattern, target, details)

    # 1. IP over threshold -- failures across ANY account
    ip_counts = defaultdict(lambda: [0, set()])
    for row in rows:
        if row["event_type"] == "LOGIN_FAILED":
            ip_counts[row["ip_address"]][0] += 1
            ip_counts[row["ip_address"]][1].add(row["username_typed"] or "(unknown)")
    for ip, (count, users) in ip_counts.items():
        if count >= IP_THRESHOLD:
            findings.append(("HIGH", "IP_OVER_THRESHOLD", ip,
                             "%d failures, %d usernames" % (count, len(users))))

    # 2. Account targeted from 3 or more different IPs
    user_ips = defaultdict(set)
    user_fails = defaultdict(int)
    for row in rows:
        if row["event_type"] == "LOGIN_FAILED":
            name = row["username_typed"] or "(unknown)"
            user_ips[name].add(row["ip_address"])
            user_fails[name] += 1
    for name, ips in user_ips.items():
        if len(ips) >= 3:
            findings.append(("MED", "ACCOUNT_TARGETED", name,
                             "failures from %d IPs (%d failures)" % (len(ips), user_fails[name])))

    # 3. OTP guessing -- 5+ failures for one account inside 10 minutes
    otp_times = defaultdict(list)
    otp_names = {}
    for row in rows:
        if row["event_type"] == "OTP_FAILED":
            key = row["user_id"] or row["username_typed"] or row["ip_address"]
            ts = parse_ts(row["created_at"])
            if ts:
                otp_times[key].append(ts)
                otp_names[key] = row["username_typed"] or str(row["user_id"])
    for key, times in otp_times.items():
        times.sort()
        worst = 0
        for i, start in enumerate(times):
            window = [t for t in times[i:] if t - start <= timedelta(minutes=10)]
            worst = max(worst, len(window))
        if worst >= 5:
            findings.append(("MED", "OTP_GUESSING", otp_names[key],
                             "%d wrong OTPs in 10 min" % worst))

    # 4. Off-hours successful log-in (midnight to 5 AM Philippine time)
    for row in rows:
        if row["event_type"] == "LOGIN_SUCCESS":
            ts = parse_ts(row["created_at"])
            if ts and pht_hour(ts) < 5:
                findings.append(("LOW", "OFF_HOURS_LOGIN",
                                 row["username_typed"] or "(unknown)",
                                 "log-in at %s PHT" %
                                 ts.replace(tzinfo=timezone.utc).astimezone(
                                     ZoneInfo("Asia/Manila")).strftime("%H:%M")))

    new_flags = 0
    existing_flags = 0
    for severity, pattern, target, details in findings:
        cur = conn.execute(
            "INSERT OR IGNORE INTO security_flags (pattern, target, details, flag_date, created_at) "
            "VALUES (?,?,?,?,?)",
            (pattern, target, details, today,
             datetime.now(timezone.utc).replace(tzinfo=None).strftime("%Y-%m-%d %H:%M:%S")))
        if cur.rowcount:
            new_flags += 1
        else:
            existing_flags += 1
        print("[%-4s] %-20s %-20s %s" % (severity, pattern, target, details))
    conn.commit()
    conn.close()

    print("IT 107 Monitoring Report  -  %s" %
          pht_today.strftime("%Y-%m-%d %H:%M PHT"))
    print("Scanned: %d events (last 24 hours)" % len(rows))
    print("New flags written: %d      Already flagged today: %d" % (new_flags, existing_flags))


if __name__ == "__main__":
    main()
