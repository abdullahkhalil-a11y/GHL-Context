# VA-3844 status audit — 1 Dec 2026

## 1. Built (verified)
| Area | What | State |
|---|---|---|
| AI bot (General Support Bot) | Prompt: fixed signup link, AI disclosure, consultation optional for all, Existing Clients rule; sleep-on-workflow OFF; Auto Follow-up (24h stopped replying / busy, contact-requested time, 9am–8pm contact TZ) | LIVE |
| Campaign pause | AI Takeover – Pause Campaign (any reply → remove from Hamza's 14-Day); pause step also in Human Help Alert, Email Reply Alert, Consultation Booked | DRAFT |
| Onboarding day 2/5/7 | Onboarding Reminders - SMS v2, Email v2, Onboarding Complete | DRAFT (old versions still LIVE) |
| Owner alerts | New Signup Alert, Human Help Alert, Email Reply Alert | DRAFT |
| Intake | Add Referral form (consent), Lead Intake, Referral Consultation calendar (ET), Consultation Booked stage, Lead Source + Referred By fields | form/calendar/stage live; workflows DRAFT |
| 30-Day Email series | Stop on response ON | LIVE |
| Hamza (VA-3849) | 14-Day Unified Prospect Nurture Sequence, 14-Day Campaign – Opt-Out & Handover Stop | DRAFT (his) |

## 2. Tested
- ✅ CRC → Hub sync (test client "Test Test", 25 Nov): contact created by CRC integration, Lead Status = Client, Needs Onboarding = Yes, Signed Agreement No→Yes live; old onboarding workflows + Lead Status Update fired.
- ❌ Not observed: Needs Onboarding → No (test client stuck at 86% — Credit Hero Score task).
- ❌ Everything else untested (all new items are drafts).

## 3. Promised to client, not yet done
| # | Promise | Owner | Status |
|---|---|---|---|
| P1 | Campaign stays paused while AI handles + AI follow-up; resumes only per agreed conditions, no repeats | Hamza (resume) + me (pause) | pause built; resume = Hamza |
| P2 | Requested future follow-up date overrides 24h AI follow-up AND 72h resume | me + Hamza | AI side LIVE; resume side NOT handled — Hamza's resume can't see the AI's scheduled date. Needs a signal (e.g. bot Auto Follow-up "Trigger Workflow" → tag `followup_requested`; Hamza's resume skips contacts with it) |
| P3 | "Your personal follow-up task remains in place" | me | ⚠️ Only owner task today = Human Help Alert (handover) + bot handover task. No task for "needs time to think" prospects. Earlier she asked for personal alerts for high-intent only — clarify on call; don't build new unless agreed. |
| P4 | Test consultation bookings AND no-shows | me / Hamza | ❌ No no-show follow-up exists. Client asked in VA-3849 for reschedule follow-up on no-show — confirm if Hamza's scope; else small draft WF: Appointment status = No-show (Referral Consultation) → SMS reschedule link + notify Neil |
| P5 | Test independent enrollment, human handoff, sales → onboarding transition | me | ❌ |
| P6 | Combined campaign schedule incl. exact pause/resume timing + conditions | Hamza (messages) + me (pause/AI rules) | ❌ |
| P7 | Everything Draft until client approves | — | ✅ holding |
| P8 | Live call: demo + show pause automations, take over chat, edit availability, monitor pipeline; finalise consultation hours | me | ❌ |
| P9 | Hours breakdown | Umer | passed on (confirm) |

## 4. Open coordination with Hamza
- Entry: live "Lead Status Update" adds new leads to OLD 30-Day Email series → switch to 14-Day (who edits?).
- Enrollment: remove from 14-Day when Lead Status = Client (who edits?).
- P2 requested-date signal.
- P4 no-show follow-up owner.
- Joint test session.

## 5. Go-live switch (after client approval)
Publish: SMS v2, Email v2, Onboarding Complete, New Signup Alert, Human Help Alert, Email Reply Alert, AI Takeover – Pause Campaign, Lead Intake, Consultation Booked (+ Hamza's). Draft: old Client Onboarding + Client Onboarding - SMS. Re-point Client Onboarding Re-Enroll → Email v2. Never publish "SMS Sequence - Sign Up" (superseded).

## 6. Small leftovers
- Add Referral form: both consent boxes required (decide).
- Referral Consultation calendar custom slug "not valid" warning.
- Test client "Test Test" in CRC → delete after testing.
- Unknown: Hub-created lead with Lead Status = Lead → does it sync into CRC? (test)
- Meta lead path: no Meta landing-page form yet (separate task) — add its trigger to Lead Intake when it exists.
