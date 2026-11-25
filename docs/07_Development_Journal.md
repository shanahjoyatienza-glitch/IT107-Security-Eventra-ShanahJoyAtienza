# Development Journal

One entry per week. **Fill the exact dates and commit counts from your Git log
before submission** — placeholders are marked with `____`. Write each reflection
in your own words; the sample wording below records the work actually done.

---

## Week 1 — ____ to ____

**What I built this week**
Proposed EVENTRA, derived the seed table from student number 241-00280, created the
Flask project skeleton, `init_db()` schema, the private config file outside the web
root, `.gitignore`, `config.sample.py`, and the first registration/login templates.
Sent a test email through the configured SMTP account.

**Where I got stuck**
Understanding how the seeded lockout and OTP expiry values interact, and making
sure no secret was written into a tracked file.

**How I solved it**
Put every seeded value in one `SEED` dictionary and referenced it everywhere
instead of duplicating numbers; moved credentials to the parent-directory config.

**What I learned about security**
A rule is only real when the server enforces it; UI messaging must not be the only
line of defence.

**Commits this week:** ____

## Week 2 — ____ to ____

**What I built this week**
Completed all core and system registration fields with paired browser/server
validation, privacy notice and consent timestamp, honeypot, image CAPTCHA, and
registration OTP activation. Added name, address, age and uniqueness checks.

**Where I got stuck**
Making the CAPTCHA answer survive a failed POST without leaking into the page, and
keeping field-specific error messages under each input.

**How I solved it**
Stored the answer in the server session only, consumed it on every attempt, and
stored `form_errors` / `form_values` in the session for re-rendering after redirect.

**What I learned about security**
Server-side validation must still hold with JavaScript disabled; hashing security
answers prevents a database leak from becoming account takeover.

**Commits this week:** ____

## Week 3 — ____ to ____

**What I built this week**
Two-step login (password then OTP), progressive lockout at 23/46/92 s, IP blocking,
security-alert emails, Forgot Password and Change Password with last-3 password
history, activity logging of all 16 event types, and session hardening.

**Where I got stuck**
Preventing username enumeration while still showing a “Forgot Password?” link after
two failures; making the back button harmless after logout.

**How I solved it**
Used one generic failure message for both unknown usernames and wrong passwords,
and enforced protection on the server with session checks plus `no-store` headers
instead of relying on JavaScript.

**What I learned about security**
Lockouts and alerts protect the owner but must never confirm to an attacker that
an account exists.

**Commits this week:** ____

## Week 4 — ____ to ____

**What I built this week**
Admin-only read-only monitoring dashboard with summary cards, 24-hour chart, top
IPs, flags and filtered events; `scripts/monitor.py` for the four attack patterns;
AES-256 encryption of the ticket reference with owner-only decryption; member
Home, Dashboard, History and Notifications pages and desktop UI polish.

**Where I got stuck**
Showing attacker-controlled log data safely on the dashboard and proving the
encrypted field was really decrypted only for its owner.

**How I solved it**
Jinja autoescape plus `textContent` for dynamic rows, no edit/delete paths on the
log table, and a single `decrypt_value()` call on the member's own History page.

**What I learned about security**
Monitoring is itself accountable — every dashboard view is logged — and encryption
at rest is only useful when the authorised owner can actually read the value.

**Commits this week:** ____
