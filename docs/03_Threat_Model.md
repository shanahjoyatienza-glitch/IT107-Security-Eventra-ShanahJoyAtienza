# Threat Model — one row per required protection

CIA: **C** Confidentiality · **I** Integrity · **A** Availability

| # | Threat | Vulnerability | Countermeasure | CIA | How I tested it |
|---|---|---|---|---|---|
| 1 | Attacker injects SQL through a field or URL parameter | User input joined into SQL strings | `?` bound parameters in every query (`app.py`, `scripts/monitor.py`) | C, I | Logged in with `' OR '1'='1` → generic failure, no SQL error |
| 2 | Attacker runs script in another user's/admin's browser | Raw attacker input displayed in pages or logs | Jinja autoescape, `tojson\|forceescape`, `textContent` in JS; no `\|safe` | C, I | Logged `<script>`-shaped username → check `activity_log` view, renders as text |
| 3 | Cross-site request forgery forces a state change | POST without proof of session origin | CSRF token in every POST, checked in `before_request` | I | Deleted `csrf_token` with browser tools → HTTP 403 + `CSRF_REJECTED` |
| 4 | Attacker learns whether a username exists | Different error messages or lockout behaviour | Identical “Invalid username or password.”; forgot password behaves the same for unknown users | C | Compared wrong-username vs wrong-password responses side by side |
| 5 | Brute force from one machine across many accounts | No global rate limit | 8 failures / 10 min from one IP → 10-minute block, checked before auth | A | 8 bad logins from one IP → 9th attempt blocked |
| 6 | Stolen or reused session; idle workstation | Predictable session ID, no expiry, no logout cleanup | Server-side sid, regeneration after OTP, HttpOnly + SameSite=Lax, 8-min idle, logout deletes row, `Cache-Control: no-store` | C | Captured sid before/after OTP (changes); idled past timeout; Back after logout shows login |
| 7 | Reuse of an old password | Only current hash stored | `password_history` keeps last 3 hashes, reuse refused | C | Reset to current password → “You cannot reuse a recent password.” |
| 8 | Bot auto-registers accounts | No invisible trap field | Hidden `website` honeypot; filled → silent generic success, no record | I | Filled hidden field via DevTools → no user row created |
| 9 | Attack goes unnoticed | No central event record | 16 event types in append-only `activity_log` with IP/UA/time | C, I, A | Triggered flows and read rows in admin dashboard |
| 10 | Stack trace leaks implementation details | Debug mode / raw exceptions | `debug=False`, generic `error.html`, real errors to log outside web root | C | Forced bad input → generic error page; traceback only in external log |
| 11 | App Password or key leaks from source control | Secrets committed | Real config outside web root; `config.sample.py` has obvious dummies; `.gitignore` | C | Searched repo/history for credentials; sample contains placeholders only |
| 12 | Clickjacking / MIME sniffing | Missing response headers | `X-Frame-Options: DENY`, `X-Content-Type-Options: nosniff` on every response | C, I | `curl -I` on `/`, static files, 404 and 403 responses |
| 13 | Sensitive field readable by anyone with DB access | Ticket reference stored in plaintext | AES-256-CBC with random IV; decrypted only for the owner; hashes cannot be reversed | C | Opened DB: ciphertext only; owner's History shows plaintext |

## Residual / documented trade-offs

- `id_number` is a UNIQUE business key; the physical table PK is a surrogate
  autoincrement `id` (see Design Decisions).
- `/api/username-check` intentionally answers “taken / available” because the
  handout requires a live availability check; login and forgot-password still
  use identical generic messages, so this is a *registration* disclosure only.
- JS files under `/static/js/` must remain browser-reachable or the pages break;
  real protection is server-side validation, not hiding the source.
