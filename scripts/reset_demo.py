"""Reset demo-only lockout state.

Run before a fresh login/lockout demonstration:

    python scripts/reset_demo.py

This clears IP blocks, per-account failure counters and alert deduplication,
and removes stale in-progress sessions. It deliberately does NOT touch the
append-only activity_log, users, reservations, notifications or reviews.
"""
import os
import sqlite3

BASE_DIR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
DB = os.path.join(BASE_DIR, "eventra.db")

conn = sqlite3.connect(DB)
ip_blocks = conn.execute("DELETE FROM ip_blocks").rowcount
counters = conn.execute(
    "UPDATE users SET failed_attempts=0, lockout_tier=0, locked_until=NULL "
    "WHERE failed_attempts<>0 OR lockout_tier<>0 OR locked_until IS NOT NULL"
).rowcount
alerts = conn.execute("DELETE FROM alert_events").rowcount
sessions = conn.execute(
    "DELETE FROM sessions WHERE json_extract(data,'$.otp_context') IS NOT NULL "
    "OR json_extract(data,'$.pwreset_stage') IS NOT NULL"
).rowcount
conn.commit()
conn.close()

print("EVENTRA demo reset complete")
print(f"  IP blocks cleared:        {ip_blocks}")
print(f"  Account counters cleared: {counters}")
print(f"  Alert dedupe cleared:     {alerts}")
print(f"  Stale sessions cleared:   {sessions}")
print("  Activity log preserved (append-only).")
