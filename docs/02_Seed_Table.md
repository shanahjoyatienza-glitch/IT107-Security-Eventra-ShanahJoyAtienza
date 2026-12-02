# Personal Seed Table

**Student number:** 241-00280 → **D1 = 8** (second-to-last digit), **D2 = 0** (last digit).
`mod` = remainder after division. Place this table on the first page of the documentation.

| Parameter | Formula | Example (D1=4, D2=7) | Mine (D1=8, D2=0) | Where enforced |
|---|---|---|---|---|
| Min username length | 6 + (D1 mod 3) | 7 | **8** | `app.py` SEED → `validate_registration()` |
| Max username length | 16 + (D2 mod 5) | 18 | **16** | same |
| Min password length | 8 + (D2 mod 4) | 11 | **8** | `password_is_weak()` |
| Max length of each name field | 20 + D2 | 27 | **20** | `validate_name()` |
| Failed log-ins before “Forgot Password?” appears | 2 + (D1 mod 2) | 2 | **2** | `index.html` + `sess()['login_failed']` |
| Lockout tier 1 (seconds) | 15 + D1 | 19 | **23** | `record_failure()` |
| Lockout tier 2 (seconds) | 30 + (2 × D1) | 38 | **46** | same |
| Lockout tier 3 (seconds) | 60 + (4 × D1) | 76 | **92** | same |
| OTP expiry (minutes) | 3 + (D2 mod 3) | 4 | **3** | `create_otp()` |
| Idle session timeout (minutes) | 5 + (D1 mod 5) | 9 | **8** | `IDLE_SECONDS`, `security.js` |
| IP block threshold (failures / 10 min, any account) | 8 + D2 | 15 | **8** | `record_failure()`, `scripts/monitor.py` |
| Auth question A | Q[(D2 mod 8)+1] | Q8 | **Q1** — What was the name of your first pet? | `SECURITY_QUESTIONS` |
| Auth question B | Q[((D2+3) mod 8)+1] | Q3 | **Q4** — What is your mother’s maiden first name? | same |
| Auth question C | Q[((D2+5) mod 8)+1] | Q5 | **Q6** — What was the first song you learned by heart? | same |

The seeded questions (Q1, Q4, Q6) remain the default set used when an unknown
username is submitted to Forgot Password, so that path still behaves exactly
like a real account. For registration the system now exposes the **full eight-
question bank** (`QUESTION_BANK`) so users have at least six choices and must
pick three **different** questions. The three chosen keys are saved per user and
are the exact questions shown on the Forgot Password page; duplicate selections
are rejected on both client and server.

Additional constants: OTP max attempts **3**, resend cooldown **60 s**, max **3**
resends per 15 minutes, IP block duration **600 s** (10 minutes).

**Demo override:** the private config file (outside the web root) contains
`DEMO_IDLE_SECONDS = 10`, so the live demo uses a 10-second idle timeout with a
warning at 5 seconds and a post-logout message. Setting it to `0` restores the
seeded **8 minutes** for a rubric-exact demonstration. The seed value above is
unchanged and remains the documented requirement.

**Demo IP-block override:** `DEMO_IP_THRESHOLD = 999` keeps earlier test failures
from blocking this machine and hiding the 3-attempt lockout demo. Set it to `0`
to restore the seeded threshold of **8 failures in 10 minutes** and verify the
IP-blocking protection (rubric S4). The seeded value above is unchanged.

**Demo lockout escalation:** the private config contains
`DEMO_LOCKOUT_1_SECONDS = 15`, `DEMO_LOCKOUT_2_SECONDS = 30` and
`DEMO_LOCKOUT_3_SECONDS = 60`. Every set of 3 cumulative failures escalates the
lock: 15 s → 30 s → 60 s. A successful login resets the ladder; an expired lock
keeps the cumulative count so the next 3 failures use the next tier. Set any
value to `0` to restore its seeded value (23 / 46 / 92 seconds).

The short timeout applies only to **authenticated** sessions. Anonymous
login/register/forgot pages keep their CSRF token and CAPTCHA answer for 30
minutes, so a demo user has time to read the image CAPTCHA and type the answer
without the form being rejected as a CSRF failure.
