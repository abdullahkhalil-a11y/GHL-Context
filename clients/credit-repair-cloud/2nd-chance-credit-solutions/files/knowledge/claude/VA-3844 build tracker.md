# VA-3844 build tracker — 2nd Chance Credit Solutions

Orchestrator: Claude (Opus). Builders: KontrolHighLevel (KHL) — FULL CONTROL since 27 Nov 01:25 PKT (builds, backups, rollback_push); Sonnet browser agents only for things KHL can't do (bot settings, forms, calendars UI).
Account: hub.creditrepaircloud.com, location XyS1SCXGjuArFdmET7CA (KHL subaccount 01a20e83-f044-75fb-8915-640f3adf023d, agency Royal Review).

## Ground rules
- Abdullah approves each batch before any change is made.
- KHL update_workflow keeps pre/post snapshots → rollback_push to undo.
- New workflows are built as DRAFT; published only after test + approval. Client: keep everything Draft until she approves final messaging + logic.
- No double messages: old and new versions of a sending workflow are NEVER both published.
- Test only with fake contacts using Abdullah's phone/email. No CRC purchases, credit reports or disputes.

## Batch 1 — Foundations
| # | Item | Status | Notes |
|---|---|---|---|
| 1.1 | Field "Lead Source" | VERIFIED | contact.lead_source |
| 1.1b | Field "Referred By" | VERIFIED | contact.referred_by |
| 1.2 | Form "Add Referral" | VERIFIED | consent text filled; both consents required |
| 1.3 | Calendar "Referral Consultation" | VERIFIED | Neil's schedule America/New_York, Mon–Fri 8–5; client finalises hours on call. Client wants ONE consultation calendar everywhere (optional for all leads). |
| 1.4 | Stage "Consultation Booked" | VERIFIED | 27 Nov: order Lead, Consultation Booked, Cold Lead, Audit, Client |

## Batch 2 — Owner notifications / pauses (DRAFT)
| # | Item | Status | Notes |
|---|---|---|---|
| 2.1 | "Human Help Alert" | BUILT (draft) · VERIFIED | removes from 30-Day Email, Get Your Audit, Sign Up seq + 14-Day; email + in-app to Neil |
| 2.2 | "New Signup Alert" | BUILT (draft) · VERIFIED | |
| 2.3 | "Email Reply Alert" | BUILT (draft) · VERIFIED | + remove from 14-Day |
| 2.4 | "AI Takeover – Pause Campaign" | BUILT (draft) · VERIFIED | KHL 01a21989-aec8-7616-8f5a-949480bcb15d; Customer Replied (all channels) → remove from 14-Day. Allow re-entry OFF → ON (27 Nov). |

## Batch 3 — Onboarding day 2/5/7 (v2)
| # | Item | Status | Notes |
|---|---|---|---|
| 3.1 | SMS v2 | BUILT (draft) · VERIFIED | |
| 3.2 | Email v2 | BUILT (draft) · VERIFIED | |
| 3.3 | Onboarding Complete | BUILT (draft) · VERIFIED | |
| 3.4 | Go-live switch | TODO | publish v2 + Complete + alerts; draft old Client Onboarding + Client Onboarding - SMS; re-point Re-Enroll → Email v2 |

## Batch 4 — AI bot + intake
| # | Item | Status | Notes |
|---|---|---|---|
| 4.1 | Bot prompt | LIVE · VERIFIED | 27 Nov: "Referral Leads" section replaced by "Free Consultation (optional for everyone)"; appointment rule updated. Rest of prompt verified intact via KHL (snapshot before change 27 Nov 01:57). |
| 4.1c | Sleep on workflow message OFF | LIVE · VERIFIED | |
| 4.2 | Stop Bot action | AVAILABLE | use if follow-ups reach enrolled clients |
| 4.3 | "Lead Intake" | BUILT (draft) · VERIFIED | |
| 4.4 | "Consultation Booked" | BUILT (draft) · VERIFIED | + remove from 14-Day |
| 4.5 | AI Auto Follow-up | LIVE · VERIFIED | 24h stopped replying/busy, contact-requested time, 9am–8pm contact TZ |

## Batch 5 — Prospect follow-up (now owned by VA-3849 / Hamza M)
| # | Item | Status | Notes |
|---|---|---|---|
| 5.0 | Hamza's "14-Day Unified Prospect Nurture Sequence" | DRAFT (Hamza) | KHL 01a21972-1539-74fc-97fc-00850149e3fd; "Last Sent" field tracks position; re-add resumes; cold check at end. First SMS still "[Sender name]". Client: sender "Neil – 2nd Chance Credit Solutions", info@2ndchancecs.com, P.O. BOX 14925 Philadelphia PA 19149, hours 10am–6pm contact TZ. |
| 5.1 | My "SMS Sequence - Sign Up" draft | SUPERSEDED | leave draft, never publish |
| 5.1b | 30-Day Email Nurturing: Stop on response | LIVE | likely retired once 14-day replaces it |
| 5.2 | Lead Status Update Lead branch → 14-Day instead of 30-Day Email | TODO | agree with Hamza |
| 5.3 | Enrollment → remove from 14-Day | TODO | agree with Hamza |
| 5.4 | 72h resume logic | HAMZA | |

## Batch 6 — Test & handover
| # | Item | Status | Notes |
|---|---|---|---|
| 6.x | Full journeys: Meta, referral, active/abandoned AI chat, 24h follow-up, requested follow-up, handover, email reply, consultation booking, enrollment, onboarding incomplete/complete, opt-out | TODO | joint with Hamza |
| 6.y | Delete test clients in CRC; live call training | TODO | |

## Open questions
- Hamza: split confirmed? entry switch + enrollment removal; which other workflow he changed.
- Hours breakdown request → Umer.
- Hub-created lead with Lead Status = Lead → syncs into CRC?

## Change log
- 25 Nov · Batches 0–4 · fields, form, calendar, stage, alerts, onboarding v2, bot prompt live, Lead Intake, Consultation Booked.
- 26 Nov ~01:40 · client updates · stop on response, handover/email removal, form consent, schedule TZ → NY.
- 26 Nov ~02:07 · LIVE bot · Auto Followup.
- 27 Nov ~01:26 · KHL · draft "AI Takeover – Pause Campaign"; "Pause 14-Day Campaign" step added to Human Help Alert, Email Reply Alert, Consultation Booked.
- 27 Nov ~02:02 · browser · LIVE bot prompt: consultation optional for all leads; Pause Campaign re-entry ON; Leads Pipeline stage order fixed.
