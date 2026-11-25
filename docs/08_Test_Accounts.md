# Test Accounts

Use these accounts for the live demo. All are **active and OTP-verified** in
`eventra.db`. Because email delivery can be delayed in the lab, the terminal also
prints the codes as `[DEV OTP FALLBACK]` and `[DEV CAPTCHA]` — keep the terminal
visible during the demo.

| Role | Username | Password | Email / inbox | Notes |
|---|---|---|---|---|
| Administrator | `admin` | `Admin123!` | configured `ADMIN_EMAIL` | Created directly in the DB, never through registration. Use `/admin/login` (no CAPTCHA there), then OTP. Opens `/admin/dashboard`. |
| Member | `demo_user1` | `DemoPass123!` | `demo1@example.com` | Spare member for lockout / password-change demos; OTP printed to terminal. |
| Member | `demo_user2` | `DemoPass123!` | `demo2@example.com` | Spare member for attack tests; OTP printed to terminal. |

## Removed account

The former member account `shanahjoy` (user id 6,
`sja.shanahjoyatienza@gmail.com`) was deleted on 25 Nov 2026 together with its
OTPs, password history and sessions. Its **Gmail address, username, ID number and
ticket reference are now free** for a fresh registration.

- A full pre-deletion backup is kept at `eventra_backup_before_account_delete.db`
  (ignored by Git).
- The 95 `activity_log` rows that reference user id 6 were deliberately **kept** —
  the handout requires the log to be append-only.
- **Note:** that Gmail address is still the configured `ADMIN_EMAIL`, so administrator
  OTPs and alerts will continue to arrive there. One inbox can serve both roles.

## Demo cautions

- Do **not** change the password of a demo account you still need later; use a spare user.
- Three wrong OTP entries cancel that code — request a new one with **Resend OTP**
  (60-second cooldown, 3 resends per 15 minutes).
- Lockout tiers are 23 / 46 / 92 seconds at 3 / 6 / 9 consecutive failures;
  an alert email is sent once per tier.
- After a failed login, clear the session or wait out the lockout before the next
  test so counters do not carry over.
- A newly registered account must be activated with its registration OTP before it
  can log in.

## SQL dump

`docs/09_eventra_dump.sql` is the full SQLite dump of the database (all tables,
with more than 5 test records). It contains **hashes and ciphertext only** — no
plaintext passwords, security answers or OTPs.
