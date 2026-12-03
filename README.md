# EVENTRA — Secure Registration, Authentication and Monitoring System

IT 107 Final Laboratory Project by **Shanah Joy C. Atienza** (student no. 241-00280).

This repository contains the Flask + SQLite implementation of EVENTRA: verified
registration, OTP login, password recovery, role-based access, reservations,
notifications, ratings, a read-only security dashboard and a monitoring script.

## Quick start

```powershell
python app.py
```

Open <http://127.0.0.1:5000>.

## Main pages

| URL | Purpose |
|---|---|
| `/` | Login |
| `/register` | Five-step registration wizard |
| `/home` | Member welcome page |
| `/dashboard` | Venue selection and reservation submission |
| `/history` | Reservation history and reviews |
| `/notifications` | Saved notifications |
| `/admin/login` | Administrator login |
| `/admin/dashboard` | Read-only security monitoring |

## Demo accounts

| Role | Username | Password |
|---|---|---|
| Admin | `admin` | `Admin123!` |
| Member | `demo_user1` | `DemoPass123!` |
| Member | `demo_user2` | `DemoPass123!` |

Before a lockout demonstration run:

```powershell
python scripts\reset_demo.py
```

## Documentation

See [`docs/`](docs/) for the seed table, proposal, design decisions, privacy
notice, error mapping, threat model, SQL dump, filled handout template and PDF.

## Security notes

- Passwords, security answers and OTPs are salted hashes.
- Ticket references are AES-256 encrypted and decrypted only for their owner.
- All POST requests require a CSRF token; all forms have server-side validation.
- Login failures use a per-account lockout (15 s → 30 s → 60 s demo ladder).
- The activity log is append-only and the admin dashboard is read-only.

Do not commit `eventra_config.py`, database files, or real secrets.
