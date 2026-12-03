# IT 107 Handout Deliverables — Where to Find Them

This checklist maps every submission item to the file that satisfies it.

| Deliverable | File / evidence |
|---|---|
| System Proposal (Appendix A) | `docs/01_System_Proposal.md`; filled original template: `docs/IT107_Handout_Template_Filled.docx/pdf` |
| Seed table on first page | `docs/02_Seed_Table.md`; also filled in the template cover/table |
| Threat Model (Appendix B) | `docs/03_Threat_Model.md`; filled in template table 35 |
| Design Decisions (every “Your call”) | `docs/04_Design_Decisions.md` (15 decisions) |
| Privacy note (RA 10173) | `docs/05_Privacy_Note.md` and `templates/privacy.html` |
| Error Message Mapping | `docs/06_Error_Message_Mapping.md` |
| Development Journal | `docs/07_Development_Journal.md`; filled in template table 36 |
| SQL dump (all tables, 5+ records) | `docs/09_eventra_dump.sql` |
| Test accounts | `docs/08_Test_Accounts.md` |
| Monitoring script | `scripts/monitor.py` |
| Demo reset helper | `scripts/reset_demo.py` |
| Read-only admin dashboard | `templates/admin_dashboard.html`, `static/js/dashboard.js` |
| Multi-step registration | `templates/register.html`, `static/js/security.js` |
| Login lockout + countdown | `app.py`, `templates/index.html`, `static/css/luxury.css` |
| Git history (30+ commits) | 30 commits on `master`, pushed to the GitHub repository |
| Filled handout as PDF | `docs/IT107_Handout_Template_Filled.pdf` |

## Notes for the defense

- The seed uses student number **241-00280** → D1 = 8, D2 = 0.
- The handout requires PHP/MySQL; this implementation is Flask + SQLite. Explain
  the equivalent server-side controls clearly and do not claim the UI alone is
  the security boundary.
- Demo overrides (`DEMO_IDLE_SECONDS`, `DEMO_LOCKOUT_*`, `DEMO_IP_THRESHOLD`) are
  in the private config; set them to `0` to restore handout-seeded values.
