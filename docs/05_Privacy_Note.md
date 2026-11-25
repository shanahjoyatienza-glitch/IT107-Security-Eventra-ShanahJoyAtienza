# Privacy Note — Republic Act No. 10173 (Data Privacy Act of 2012)

**Controller:** Shanah Joy C. Atienza · EVENTRA — Resort & Event Management System
**Effective version:** v1.0 · **Contact:** the email configured as `SENDER_EMAIL`
in the private config file.

## What is collected, why, and how long it is kept

| Data | Classification | Why it is needed | Retention |
|---|---|---|---|
| ID Number, First / Middle / Family Name, Name Extension | Personal information | Unique identity and correct naming of the account holder | While the account exists |
| Birthdate and computed Age | Personal information | Enforce the 18+ registration rule | While the account exists |
| Purok/Street, Barangay, City, Province, Country, ZIP | Personal information | Contact and location context for a booking | While the account exists |
| Email address | Personal information | OTP delivery, security alerts, account recovery | While the account exists |
| Username, password hash | Personal information / credential | Authentication | Hash kept while account exists |
| Three security-question answers (hashed) | Sensitive personal information | Password recovery | While the account exists |
| Ticket Type, Event Date, Special Requests | Personal information (booking preference) | Fulfil and review a reservation | While account exists / audit period |
| **Ticket Reference** | Sensitive personal information | Uniquely identify the member's ticket; encrypted at rest (AES-256) | While account exists |
| IP address, user agent, event details in `activity_log` | Personal information (security telemetry) | Detect and investigate attacks | Retained as append-only audit history |
| Consent timestamp and privacy version | Personal information | Evidence of consent under RA 10173 | While account exists and audit period |

## How it is protected

- Passwords, security answers and OTPs are salted one-way hashes; never readable.
- Ticket Reference is AES-256-CBC encrypted with a random IV and shown only to its
  owner, on the History page.
- All queries use bound parameters; all output is escaped; CSRF tokens protect
  every POST; CAPTCHA protects registration, login and recovery.
- Sessions are server-side with HttpOnly/SameSite cookies, idle timeout and logout
  destruction; security headers are sent on every response.
- Only the admin role can view the read-only monitoring dashboard, and every view
  is itself logged.

## Consent

The registration form links to this notice and requires an unchecked-by-default
checkbox with the exact RA 10173 wording. Registration is refused if it is not
ticked, and the date/time plus notice version are stored in `users.consent_at` and
`users.consent_version`.

## Rights and contact

The data subject may request access, correction or deletion of personal data by
contacting the controller at the configured contact email. Security logs are kept
append-only for accountability, so deletion requests for log records are evaluated
against that legal obligation.
