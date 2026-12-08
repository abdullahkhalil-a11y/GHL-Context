# Journey tests (for the live walkthrough / go-live)

_Real automations only run on published workflows, so most of these can only run **after** the client approves, or together with the client on the live call. Use a test contact with Abdullah's phone/email. Source: 4 Dec client reply + 1 Dec audit._

| # | Journey | How to trigger | Expect | Result |
|---|---|---|---|---|
| J1 | Referral intake | Submit "Add Referral" form | Lead Source = Referral, Lead Status = Lead, AI welcome SMS | |
| J2 | Hand-off | Reply "can I talk to a real person" | tag `human handover`, bot stops, Neil email + in-app, removed from campaigns | |
| J3 | Requested follow-up | "Text me Tuesday 3pm" | follow-up scheduled in contact TZ, tag `followup_requested`, 72h resume skips | |
| J4 | Reschedule | Ask for a new time after J3 | replaces the first follow-up | |
| J5 | AI follow-up | Go quiet 24h | personalised follow-up 9am–8pm contact TZ | |
| J6 | Campaign pause/resume | Reply during 14-Day | tag `campaign_paused`; after 72h resumes next unsent step unless skipped | |
| J7 | Email reply | Reply to a campaign email | lands in Conversations, Email Reply Alert, removed from 14-Day | |
| J8 | Consultation | Book Referral Consultation; then mark no-show | stage Consultation Booked, tag `consultation_booked`, Neil notified; no-show → reschedule SMS | |
| J9 | Enrollment | Lead Status → Client (CRC) | sales messages stop, New Signup Alert, onboarding starts | |
| J10 | Onboarding | Needs Onboarding = Yes | day 2 SMS, day 5 email (portal link), day 7 task for Neil | |
| J11 | Onboarding complete | Needs Onboarding = No | reminders stop, completion email/SMS, stage Completed | |
| J12 | Existing client | Client texts in | no selling, portal link | |
| J13 | Opt-out | STOP | DND, everything stops | |
| J14 | Cancellation | "I want to cancel" | hand-off to Neil, no retention pressure | |

Client PDF (2 Dec) states J1, J2, J3, J5, J8, J9, J10, J11, J13 passed on 1 Dec with test contacts. 14-day pause/resume and email replies were still pending. The 1 Dec status audit (probably written before those tests) lists them as untested, and no test log is kept here, so treat them as **not re-verified**. Most ran while the workflows were briefly published, before the 2 Dec revert to Draft.
