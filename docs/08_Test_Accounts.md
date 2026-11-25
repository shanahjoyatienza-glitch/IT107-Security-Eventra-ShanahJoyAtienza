# Test Accounts

Use these accounts for the live demo. All are **active and OTP-verified** in
`eventra.db`. Because email delivery can be delayed in the lab, the terminal also
prints the codes as `[DEV OTP FALLBACK]` and `[DEV CAPTCHA]` — keep the terminal
visible during the demo.

| Role | Username | Password | Email / inbox | Notes |
|---|---|---|---|---|
| Administrator | `admin` | `Admin123!` | configured `ADMIN_EMAIL` | Created directly in the DB, never through registration. Use `/admin/login` (no CAPTCHA there), then OTP. Opens `/admin/dashboard`. |
| Member | `shanahjoy` | the password typed at registration | `shanahjoy.archive@example.com` | Kept as an active spare account. Its former Gmail was freed on 25 Nov 2026 for a fresh registration — see note below. |
| Member | `demo_user1` | `DemoPass123!` | `demo1@example.com` | Spare member for lockout / password-change demos; OTP printed to terminal. |
| Member | `demo_user2` | `DemoPass123!` | `demo2@example.com` | Spare member for attack tests; OTP printed to terminal. |

## Account history / email correction

- The original member `shanahjoy` (user id 6) was deleted earlier at the owner's
  request; its data was preserved in `eventra_backup_before_account_delete.db`
  (ignored by Git).
- A new registration then created user id 26 with the same username but a **typo**
  email (`sj.shanahjoyatienza@gmail.com`, missing the `a`), so the registration OTP
  could never arrive and the account stayed inactive.
- On 25 Nov 2026 the email on user 26 was corrected to
  `sja.shanahjoyatienza@gmail.com`, the expired OTP and stale session were removed,
  and the account was activated (`is_active = 1`, `verified_at` set). An
  `ACCOUNT_VERIFIED` event was appended to the log. **The password is the one typed
  during that registration** (the old `Eventra123` hash was not copied over).
- The 95 `activity_log` rows that reference user id 6 were deliberately **kept** —
  the handout requires the log to be append-only.
- **Important:** `sja.shanahjoyatienza@gmail.com` is now **free for a new
  registration**. The username `shanahjoy` is still taken by the spare account,
  so the new account needs a different username.
- **Note:** that Gmail address is still the configured `ADMIN_EMAIL` and
  `SENDER_EMAIL`, so registration/login OTPs and administrator alerts all arrive
  in the same inbox. One inbox can serve both roles.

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
