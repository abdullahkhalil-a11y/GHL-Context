# Decisions & conventions — 2nd Chance Credit Solutions

## Naming conventions (as the account already does it)
- Workflows: plain names with "–" sub-parts, e.g. `AI Takeover – Pause Campaign`, `14-Day Resume – 72h Check`, `Onboarding Reminders - SMS v2`. New versions get ` v2`.
- Tags: lowercase with underscores for new ones (`followup_requested`, `campaign_paused`); older ones use spaces (`human handover`).
- Folder for campaign workflows: "Prospect Follow-Up – 14 Day".

## Decisions log
### 2026-12-08 · Don't move NS back or re-add the sending domain
- **Why:** re-adding gives a new DKIM key; the domain is verified now.

### 2026-12-04 · Round 3 = reply only
- **Why:** agreement wording isn't lawyer-approved; Abdullah chose no GHL/prompt/KB changes.

### 2026-12-02 · Full revert to Draft
- **Why:** honour the promise that nothing goes live until the client approves. Old onboarding set re-published.

### 2026-12-02 · Keep General Support Bot on Auto-Pilot
- **Why:** it answers real leads; Sales Bot v2 stays Off until approval.

### 2026-12-03 · 72h resume built by us (Hamza's sequence had none)
- **Why:** client promise P1/P2: campaign pauses while the AI talks and resumes after 72h unless a follow-up was requested.

### 2026-11-25 · Build in the Hub UI / KHL, new workflows as Draft
- **Why:** client asked to keep everything Draft; KHL snapshots allow rollback.
