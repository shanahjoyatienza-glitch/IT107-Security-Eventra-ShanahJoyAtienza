# ---------------------------------------------------------------------------
# config.sample.py  -- COMMITTED. Contains FAKE values only.
# Copy this file to the parent folder as `eventra_config.py` and put your real
# secrets there. That real file is listed in .gitignore and is never committed.
# ---------------------------------------------------------------------------

# Flask cookie signing key (generate with: python -c "import secrets; print(secrets.token_hex(32))")
SECRET_KEY = "CHANGE_ME_TO_A_LONG_RANDOM_SECRET"

# Database: your existing SQLite file. Use an absolute path.
DB_NAME = "REPLACE_WITH_ABSOLUTE_PATH_TO/eventra.db"

# Gmail SMTP -- use a 16-character Google APP PASSWORD, not your Gmail password.
SENDER_EMAIL = "sja.shanahjoyatienza@gmail.com"
SENDER_PASSWORD = "YOUR_GMAIL_APP_PASSWORD_HERE"
ADMIN_EMAIL = "sja.shanahjoyatienza@gmail.com"   # inbox that receives admin OTPs and alerts

# Google reCAPTCHA v2 keys for this site.
RECAPTCHA_SITE_KEY = "YOUR_RECAPTCHA_SITE_KEY"
RECAPTCHA_SECRET_KEY = "YOUR_RECAPTCHA_SECRET_KEY"
CAPTCHA_ENABLED = True
# Choose "recaptcha" (Google v2; add your domain in the Google console) or
# "image" (self-contained image CAPTCHA; works on localhost). Both are checked server-side.
CAPTCHA_MODE = "recaptcha"

# AES-256 key material. A random-looking passphrase; the app derives a 256-bit key from it.
ENCRYPTION_KEY = "CHANGE_ME_TO_A_32_BYTE_BASE64_KEY"

# Error log lives OUTSIDE the web root.
ERROR_LOG = "REPLACE_WITH_ABSOLUTE_PATH_TO/eventra_errors.log"

# Local development only: print the OTP to the terminal if SMTP fails.
DEV_OTP_FALLBACK = True
