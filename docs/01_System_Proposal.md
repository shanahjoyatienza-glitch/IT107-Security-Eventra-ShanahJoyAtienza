# IT 107 Final Laboratory Project — System Proposal

**System name (prospect):** EVENTRA — Resort & Event Management System
**Student:** Shanah Joy C. Atienza
**Student number:** 241-00280 (D1 = 8, D2 = 0)
**Course:** IT 107 · Information Assurance and Security 1

---

## System name

EVENTRA — Resort & Event Management System

## Who uses it

- **Members** — register, verify their account, log in with OTP, choose a Mindanao
  venue and reservation date, submit a request for approval, track its status,
  receive notifications, and rate completed reservations.
- **Administrator** — created directly in the database; reviews and approves or
  rejects requests, records remarks, marks reservations complete, and monitors
  security events through a read-only dashboard.

## What it stores

- Identity data: ID number, first/middle/family name, name extension, birthdate,
  age, complete six-field address, email, username.
- Authentication data: password hash, three hashed security-question answers,
  hashed one-time codes, password history hashes, session identifiers.
- Event data: ticket type, event date, **encrypted ticket reference**, special
  requests, resort requests, admin decisions, notifications, and venue reviews.
- Security data: activity log (event type, username typed, user ID, IP address,
  user agent, details, timestamp), security flags, lockout counters, IP blocks.

## Why the account needs protecting

The system holds personally identifiable information (full name, birthdate,
address, email), authentication secrets, and booking/financial-intent data
(package prices, ticket references). An attacker who gains access could impersonate
a member, alter or cancel bookings, and expose personal data. The account is the
only boundary between a visitor and that information, so registration, verification,
login, recovery, and monitoring are all enforced on the server.

## Sensitive field to encrypt at rest (protection 13)

**Ticket Reference** (`xxxx-xxxx`) is encrypted with **AES-256-CBC** using a random
16-byte IV on every write; only the owner's History page decrypts it for display.
Passwords, security answers and OTPs are *hashed* instead, because they are only
ever compared, never shown again.

## System fields (four, three different kinds)

| Field name | Kind | Required? | Rule | Error message |
|---|---|---|---|---|
| Ticket Type | Dropdown | Required | One of Wedding, Corporate, Birthday, Debut, Reception, Beach Party, Summit, Awards, Other | `Please select a valid ticket type.` |
| Event Date | Date | Required | Valid ISO date, not in the past | `Event Date must be a valid date and cannot be in the past.` |
| Ticket Reference | Formatted number | Required | `xxxx-xxxx`; encrypted at rest; unique | `Ticket Reference must follow the format xxxx-xxxx.` / `This Ticket Reference is already registered.` |
| Special Requests | Free text | Optional | Letters, digits, spaces, commas, periods; ≤ 200 chars | `Special Requests may contain letters, digits, spaces, commas and periods only (200 characters or fewer).` |

## Instructor decision

☐ Approved   ☐ Revise and resubmit

**Signature and date:** ______________________________
