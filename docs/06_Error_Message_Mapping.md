# Error Message Mapping — every validation rule and its exact message

Messages are defined server-side in `app.py` (`validate_name`, `validate_registration`,
`reset_password_submit`) and rendered directly under the offending field by
`_macros.html`. They are reproduced verbatim below.

## Core fields

| Field | Rule / bad input | Exact message |
|---|---|---|
| ID Number | Not `xxxx-xxxx` | `ID Number must follow the format xxxx-xxxx.` |
| ID Number | Already registered | `This ID Number is already registered.` |
| First / Middle / Family Name | Empty (required only) | `<Label> is required.` |
| Any name field | Longer than 20 characters | `<Label> must be 20 characters or fewer.` |
| Any name field | `Ju4n` | `Numbers are not allowed in <Label>.` |
| Any name field | `Juan!` | `Special characters are not allowed in <Label>.` |
| Any name field | `Juan  Carlo` | `Double space is not allowed.` |
| Any name field | `Juaaan` / `JuAaan` | `Three consecutive identical letters are not allowed.` |
| Any name field | `JUAN` | `Do not use all capital letters.` |
| Any name field | `juan` | `First letter of your name must be capital.` |
| Any name field | Fewer than 2 characters | `<Label> must be at least 2 characters.` |
| Any name field | Not Title Case | `<Label> must be in Title Case (e.g. Juan Carlo).` |
| Name Extension | Value not in Jr. / Sr. / Other / blank | `Please select a valid name extension.` |
| Extension (Other) | Not I, II, III, IV, IX, X | `Please enter a valid extension (I, II, III, IV, IX or X).` |
| Birthdate | Empty | `Birthdate is required.` |
| Birthdate | Unparseable | `Please enter a valid birthdate.` |
| Birthdate | Future date | `Birthdate cannot be in the future.` |
| Birthdate | Age 17 or younger | `You must be at least 18 years old to register.` |
| Purok / Street | Empty | `Purok / Street is required.` |
| Purok / Street | Bad length/characters or double space | `Purok / Street must be 3-50 letters, digits and single spaces.` |
| Barangay / City / Province / Country | Empty or bad format | `<Label> is required.` / `<Label> must be in Title Case (e.g. Sample City).` |
| ZIP Code | Not exactly 4 digits | `ZIP Code must be exactly 4 digits.` |
| Email | Empty | `Email is required.` |
| Email | `juan@` / >100 chars | `Please enter a valid email address.` |
| Email | Already registered | `This email is already registered.` |
| Username | Bad length/characters/start | `Username must be 8 to 16 characters, start with a letter, and use letters and digits only.` |
| Username | Already taken | `This username is already taken.` |
| Password / Re-enter | Either empty | `Password and Re-enter Password are required.` |
| Re-enter Password | `Passwords do not match.` case | `Passwords do not match.` |
| Password | Weak | `Password must be at least 8 characters and include a letter and a number.` |
| Password | Longer than 64 | `Password must be 64 characters or fewer.` |
| Security question 1–3 | Not one of the eight available questions | `Please choose a valid security question.` |
| Security questions | Same question selected twice or three times | `Each security question must be different.` |
| Security answer 1–3 | Wrong length or characters | `Answer must be 2-50 characters, letters and spaces only, with no double spaces.` |
| Privacy consent | Box not ticked | `You must agree to the Privacy Notice to register.` |
| CAPTCHA | Empty answer on final registration step | `Please enter the CAPTCHA characters.` |
| CAPTCHA | Wrong answer | `CAPTCHA code did not match. Click Refresh and type the current code exactly.` |

## System fields

| Field | Rule / bad input | Exact message |
|---|---|---|
| Ticket Type | Not in the allowed list | `Please select a valid ticket type.` |
| Event Date | Empty | `Event Date is required.` |
| Event Date | Invalid or past | `Event Date must be a valid date and cannot be in the past.` |
| Ticket Reference | Not `xxxx-xxxx` | `Ticket Reference must follow the format xxxx-xxxx.` |
| Ticket Reference | Already registered | `This Ticket Reference is already registered.` |
| Special Requests | >200 chars or disallowed char | `Special Requests may contain letters, digits, spaces, commas and periods only (200 characters or fewer).` |

## Login, OTP and password change

| Situation | Exact message |
|---|---|
| Wrong username or password, 1st failure | `1st attempt - Invalid username or password. 2 attempts remaining before a 30-second lockout.` |
| Wrong username or password, 2nd failure | `2nd attempt - Invalid username or password. 1 attempt remaining before a 30-second lockout.` |
| Wrong username or password, 3rd failure | `3rd attempt - Invalid username or password. Account locked for 30 seconds.` |
| Wrong username or password (all cases) | The counter comes only from the session, so an unknown username and a wrong password look identical |
| Missing username or password | `Please enter your username and password.` |
| Account locked | `Account temporarily locked. Try again in <n> seconds.` |
| IP blocked | `Too many failed attempts. Try again in <n> seconds.` |
| Unverified account at login | `Please verify your account with the code sent to your email.` |
| Wrong OTP | `Invalid verification code. Use only the newest code from your email. <n> attempt(s) remaining.` |
| OTP exhausted / cancelled | `This code is no longer valid. Please request a new one.` |
| OTP expired | `The verification code has expired. Please request a new one.` |
| No question chosen at recovery | `Please choose one of your registered questions.` |
| Reset answers mismatch | `Answers do not match.` |
| Reset answer bad format | `Answer must be 2-50 characters, letters and spaces only, with no double spaces.` |
| Reset answer wrong | `The answer does not match our records. Please try again.` |
| Idle warning (demo timeout) | `Your session will expire in <n> seconds due to inactivity.` |
| Automatic logout after idle timeout | `You have been logged out due to inactivity.` |
| Manual logout | `You have been logged out.` |
| Direct URL to Change Password | `Please answer your security questions and verify the OTP first.` |
| Reset password mismatch | `Mismatch Password.` |
| Weak reset password | `Password must be at least 8 characters and include a letter and a number.` |
| Recent password reused | `You cannot reuse a recent password.` |
| Password changed successfully | `Successfully Change Password.` |
| Non-admin opens admin dashboard | `Access denied.` |
