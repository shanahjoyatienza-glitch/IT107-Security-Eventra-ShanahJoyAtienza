# Design Decisions — every “Your call” in the handout

## 1. Password hashing algorithm and settings (§4.4)

Passwords are hashed with Werkzeug's `generate_password_hash()` (scrypt in the
installed Werkzeug, with a per-user random salt). Scrypt is deliberately slow and
memory-hard, so an attacker who steals the database cannot cheaply brute-force
hashes. Salt values are generated per hash, so identical passwords produce
different stored values. Plaintext is never written to the database or logs.

## 2. What makes a password Weak / Medium / Strong (§4.9)

- **Weak:** shorter than 8 characters, longer than 64, or missing a letter or a
  digit. Weak passwords cannot be submitted.
- **Medium:** passes the weak check but is shorter than 12 characters and has no
  non-alphanumeric character.
- **Strong:** at least 12 characters **or** contains a non-alphanumeric character.

Reasoning: the seeded minimum is 8 (D2 = 0), the handout maximum is 64, and length
plus character variety is a simple, explainable proxy for entropy. The rule is
implemented identically in `password_is_weak()` / `password_strength()` on the
server and in `strengthOf()` in `static/js/security.js`.

## 3. Why security answers are hashed (§5)

A security answer is a bearer secret: anyone who reads it can pass recovery. It is
lower-cased first (`_normalize_answer`) and then hashed with the same salted
function as passwords, so “Bantay” and “bantay” both match while the database holds
no readable answer. Plain text would turn a database leak into a full account
takeover.

## 4. Does a failed CAPTCHA count as a failed log-in? (§7)

No. A CAPTCHA failure returns to the form with `CAPTCHA_FAILED` logged, but it does
not increment the account or IP failure counter. Reason: the bot may not be targeting
a specific account, and counting it would let anyone lock a real user out simply by
sending bad CAPTCHA answers. The lockout counters are driven only by credential
and security-answer failures.

## 5. Is disabling the Back button enough? (§8)

No. Disabling a button is client-side and trivially bypassed; the browser may also
serve a cached protected page. Real protection is server-side: every protected
route checks `sess()['user_id']`, logout deletes the server session row, and all
responses send `Cache-Control: no-store` plus `X-Frame-Options: DENY`. Even if a
cached page is displayed, it contains no private data and any navigation is sent
back to the login page.

## 6. How the verified user reaches Change Password (§10)

Forgot Password is a staged server-side flow in the session:
`pwreset_stage = "question"` → the user **chooses one** of their three registered
questions and answers it twice → the server checks the answer against the hash
stored in that question's slot → `create_otp(..., "reset")` → `otp_context` →
correct OTP sets `pwreset_otp_ok` and `pwreset_user_id` only then.
`/reset-password` refuses direct URL access unless both flags are present, and the
flags are popped on success, making the reset single-use. The session ID is server
side, so a user cannot forge these flags from the browser.

## 7. Hashing is not encryption (§12 note)

Passwords, security answers and OTPs are only ever *compared*, so one-way salted
hashes are correct. The ticket reference must be *shown again* to its owner, so it
is encrypted with AES-256-CBC and a fresh random IV (`encrypt_value` /
`decrypt_value`); decryption happens on the owner's History page only. A
`SHA-256` lookup hash is also stored solely for the uniqueness check.

## 8. Should the app's DB account be able to delete log rows? (§13.3)

No, in principle: the monitoring identity should have INSERT-only rights on
`activity_log`. In this local Flask/SQLite build there is a single DB user, so the
application code enforces the policy instead: there is no `UPDATE` or `DELETE` on
`activity_log` anywhere, no edit/delete/clear button in the dashboard, and
`scripts/monitor.py` only inserts flags. This is documented as a compensating
control.

## 9. Scheduling the monitoring script (§14.2)

On Windows, Task Scheduler can run
`python C:\Users\Shanah\Desktop\management_final\scripts\monitor.py` every 15
minutes with "Run whether user is logged on or not". On Linux, cron:
`*/15 * * * * /usr/bin/python3 /path/to/scripts/monitor.py`. The script deduplicates
by pattern + target + day, so frequent runs never create duplicate flags. For the
demo it is run by hand from the terminal.

## 10. Can a JavaScript file really be hidden? (§15)

No. A `<script src>` request and a typed address are indistinguishable to the
server, so hiding `static/js/*.js` would break every page. The handout's own note
acknowledges this. What matters is that no security decision is made in JavaScript:
CSRF, CAPTCHA, validation, lockout, session and admin checks are all re-enforced on
the server. `/scripts/*`, `/config*` and source files are blocked, but public
assets stay reachable by design.

## 11. Business key vs physical primary key (§4.4)

`id_number` is the primary *business* key and is enforced UNIQUE with its own
index. The physical table uses a surrogate autoincrement `id` so that internal
foreign keys (sessions, notifications, reviews, password history) stay stable and
small. This gives the same protection against duplicate registration without
rewiring every relationship in an existing database.

## 12. CAPTCHA choice (§7)

The project implements the “own CAPTCHA” option rather than reCAPTCHA: a five-
character code from an unambiguous alphabet, drawn with noise lines, dots and
per-character rotation by Pillow, stored only in the server-side session, compared
case-insensitively, and refreshed after every attempt. No third-party secret is
needed, and the answer never reaches the browser except as the rendered image.

## 13. Multi-step registration (new requirement)

The single registration form is now split into five gated steps: Identity
Details, Address Details, Account Details, Security Questions, and Eventra
Details (with Privacy consent and CAPTCHA). Each **Next** button re-runs the
same field rules as the server for its own step before showing the next step;
an invalid or empty required field keeps the user on the current step and shows
the exact message beneath that field. **Back** is always available and never
discards entered values. A five-dot step indicator shows progress. Submit runs
every step's checks again and the Flask route still repeats all validation on
the server, so hiding sections with browser tools cannot bypass a required
field. When the server finds an error it re-renders the form on the first step
containing that error. With JavaScript disabled, all sections stay visible and
the server-side validation still applies (handout S3).

## 14. Prospect name and header layout (§3)

The 5-item member header (Home / Dashboard / History / Notifications / Logout) is
a deliberate extension of the handout's Home / Log-out requirement: it makes the
reservation history and notification centre first-class pages instead of hiding
them in the dashboard. Logout still only appears for authenticated users and is
confirmed before navigating. The prospect name is rendered above the header on
every page, and header links are right-aligned.

## 15. Server-authoritative login lockout

Failures are counted in `users.failed_attempts` inside a `BEGIN IMMEDIATE`
transaction so concurrent wrong requests cannot both read count 2 and write 3.
The 3rd failure sets `locked_until = now + 15 s`; the next 3 cumulative failures
use 30 s, then 60 s (demo escalation; seeded values are 23 / 46 / 92 s). Every
login request checks `locked_until` before the password, and the login page
disables its inputs from the server-rendered remaining time. An expired lock is
cleared server-side (`locked_until = NULL`) while the cumulative count is kept
so the ladder escalates, and the event is logged as `LOGIN_UNLOCKED`; a
successful login resets the counter and the ladder. Unknown usernames use a
server-side session throttle with the same messages, so no account-existence is
revealed.
