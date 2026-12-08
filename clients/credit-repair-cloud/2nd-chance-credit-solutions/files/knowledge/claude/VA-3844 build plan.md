# VA-3844 build plan — 2nd Chance Credit Solutions (CRC Marketing Hub)

Built from a read-only audit (KontrolHighLevel + browser) on 25 Nov 2026. KHL access to this account is view-only, so all changes are made in the Marketing Hub UI.

## How the account already works
- Credit Repair Cloud (CRC) writes contacts into the Hub through its integration and sets **Lead Status** (Lead / Audit / Client / Cold) and **Needs Onboarding** (Yes/No). Confirmed with test client "Test Test" (audit log: created by Integration 67c012a0…).
- **Lead Status Update** workflow: Lead → adds to "New Lead - 30-Day Email Nurturing" + "SMS Sequence - Get Your Audit" (draft). Audit → adds "SMS Sequence - Sign Up…" (draft). Client → tag `client`, Leads Pipeline "Client", removes from the nurture workflows (this already stops prospect follow-up on enrollment).
- **Client Onboarding** (email) + **Client Onboarding - SMS**: start on Lead Status = Client, remind daily for ~7 days while Needs Onboarding ≠ No.
- **General Support Bot**: Conversation AI, auto-pilot, SMS only, qualifies leads and pushes self-service signup. 3 human-handover actions (tag `human handover` + task). Cannot book appointments. Signup link in prompt is broken: `https://2ndchancecs.getcredithelpnow.com{{contact.start_date}}`.
- Custom value `self_service_sign_up_flow` = `https://2ndchancecs.getcredithelpnow.com/`. Portal = `https://www.secureclientaccess.com/` (hardcoded).

## Build steps
1. Lead source: custom field "Lead Source" (Meta / Referral); "Add Referral" form; intake workflow sets source + Lead Status = Lead + opening SMS.
2. Referral consultation: new calendar "Referral Consultation"; Leads Pipeline stage "Consultation Booked"; restrict Client Onboarding appointment triggers to the onboarding calendar only.
3. AI bot: fix signup link, add AI disclosure + referral choice + consultation link, keep general support; notify owner on `human handover`.
4. Prospect follow-up: one sequence (existing 30-day email + one SMS sequence rewritten to link to signup) + day-7 owner call task; merge with 14-day campaign once received; stops via existing Client branch.
5. Onboarding reminders: SMS workflow → welcome, wait 2 days, day-2 SMS. Email workflow → welcome, wait 5 days, day-5 email with portal link, wait 2 days, day-7 notification + task + Incomplete stage. New "Onboarding Complete" workflow on Needs Onboarding = No → remove from both, Completed stage, completion email/SMS, call reminders.
6. Notifications: new signup (Lead Status = Client), human help (tag `human handover`).
7. Test end to end with fake contacts; delete test client; live call.

## Open items
- 14-day text campaign content (other work order) — ask Umer.
- Does a Hub-created lead with Lead Status = Lead sync into CRC? Test.
- "24-hour AI follow-up" meaning — unanswered.

## Noticed, not doing
- A2P custom value "Business Management Consultant" doesn't match a credit repair business.
- Onboarding calendar slug starts with "bookwithusplumbing".
