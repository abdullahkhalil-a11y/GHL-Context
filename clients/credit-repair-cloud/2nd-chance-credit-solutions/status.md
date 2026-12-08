# Status — 2nd Chance Credit Solutions (VA-3844)

_Last updated: 2026-12-08. Built from the project's memory notes and build files; dates say when each item was last checked. Anything not re-checked since then is a working note, not live state._

## Where things stand (one paragraph)
The whole new build is in GHL as **Drafts / Mode Off**, waiting for the client to test and approve. The old General Support Bot and the old onboarding workflows are still live. The client has had the AI review package and sent three rounds of feedback (round 2 applied, round 3 = reply only). The email blocker of the last week is fixed: on 8 Dec the client verified the domain registrant email, the suspension lifted, and **reply.2ndchancecs.com verified in GHL** (send + receive tested). Remaining: a few DNS clean-ups for CRC, a test contact to clean up, the switch of the sending domain, and the live walkthrough + go-live.

## Waiting on the client / CRC
- [ ] **Root DMARC:** CRC to add TXT `_dmarc.2ndchancecs.com` = `v=DMARC1; p=none; rua=mailto:reports@2ndchancecs.com` (doesn't exist; seen 8 Dec 16:37 UTC).
- [ ] **Duplicate DMARC on the subdomain:** two `_dmarc.reply` TXT records; delete the plain one, keep the one with `rua=` (8 Dec 16:12 UTC).
- [ ] **Nameservers:** NS changed to ns1/ns2.mycreditrepairsite.com (CRC's cPanel) by someone after the suspension lifted. CRC to confirm that was intentional (8 Dec 16:12 UTC).
- [ ] **Website not published:** 2ndchancecs.com shows an empty "Index of /" page (8 Dec). Separate from VA-3844, but blocks merchant approval.
- [ ] **info@2ndchancecs.com receiving:** root MX now points at itself (CRC mail). Client to test that info@ receives; untested since the suspension lifted.
- [ ] **Client testing / approval** of Sales Bot v2 + all drafts, then the **live walkthrough call** (booking link was given in the 4 Dec reply).
- [ ] **Lawyer-approved wording** for cancellation policy + 90-Day Progress Guarantee before it goes in the KB (draft in `files/client-package/KB draft - guarantee and cancellation (not applied).md`).
- [ ] Decide whether "Requested Follow-up – Clear" should fire automatically (today nothing fires it, so flagged leads never auto-resume).

## To do (Abdullah)
- [ ] Clean up test contact **"Test Test"** created by the 8 Dec inbound email test: it got tag `client` and an opportunity in Client Onboarding – Onboarding Re-Enroll. Delete or untag before handover (needs Abdullah's OK).
- [ ] Switch **Settings > Email Services > Domain Configuration** from getcredithelpnow.com to reply.2ndchancecs.com once DNS is stable, and start warm-up (Abdullah's call).
- [ ] Sales Bot v2 leftovers (from memory, may already be done — check the bot first): updated prompt with follow-up rule + "already a client" rule pasted with Mode Off; "I'm already a client" FAQ; 30 scenarios run; client login can open AI Agents > Conversation AI; PDF sent. The 2 Dec next-steps file says all of these were done on 2 Dec.
- [ ] Sync the inventory (`inventory/README.md`).
- [ ] At go-live: full test journeys with Hamza (VA-3849), delete CRC test client "Test Test", live training call.

## Go-live switch (only after client approval)
- Publish: Onboarding Reminders SMS v2 + Email v2, Onboarding Complete, New Signup Alert, Human Help Alert, Email Reply Alert, AI Takeover – Pause Campaign, 14-Day Resume – 72h Check, Requested Follow-up – Flag, Lead Intake, Consultation Booked, Consultation No-Show Follow-up, Enrollment – Stop Prospect Campaign, Prospect – Personal Call Task (Day 7), 14-Day Campaign – Start for New Leads, plus Hamza's 14-Day sequence.
- Set to Draft: old Client Onboarding + Client Onboarding – SMS (and their old reminders). Re-point Client Onboarding Re-Enroll → Email v2.
- Turn off the 30-day email enrollment in live "Lead Status Update".
- Sales Bot v2 → Auto-Pilot; decide the General Support Bot's fate (two bots can't share one SMS deploy rule).
- Never publish "SMS Sequence – Sign Up" (superseded).

## Done (verified, with date)
- 2026-12-08 16:13 UTC — GHL shows **reply.2ndchancecs.com VERIFIED** (IP active, SSL issued, warm-up ready).
- 2026-12-08 16:37 UTC — test send via reply.2ndchancecs.com: SPF + DKIM pass.
- 2026-12-08 16:43 UTC — inbound reply to info@reply.2ndchancecs.com landed in HighLevel Conversations (new contact "Test Test").
- 2026-12-08 16:12 UTC — client verified the registrant email; registrar suspension lifted; all 6 reply.* records resolve publicly.
- 2026-12-08 (KHL) — sub-account is under KHL agency "Credit Repair Cloud" with full control.
- 2026-12-04 — round 3 (CRC agreement draft): reply only, no GHL/prompt/KB changes (Abdullah's call). Combined reply in `files/client-package/Client reply - combined (4 Dec).md`.
- 2026-12-03 — round 2 applied: new v2 prompt (Mode Off), 6 objection answers rewritten, 3 FAQs added → 23 FAQs.
- 2026-12-03 — 72h pause/resume built (all Draft): AI Takeover – Pause Campaign (SMS-only, tags `campaign_paused`), 14-Day Resume – 72h Check, Consultation Booked adds `consultation_booked`, 14-Day Campaign – Start for New Leads.
- 2026-12-03 — "Requested Follow-up – Flag" is fired by both bots' "Follow-up requested" action.
- 2026-12-02 — Sales Bot v2 Mode Off, 30 test scenarios (28 pass; soft spot: "I get paid Friday"/"let me think" don't offer a check-back), Neil = Account Admin, client package sent. Workflows fully reverted to the old published set (Draft promise).
- 2026-11-25…27 — fields Lead Source + Referred By, Add Referral form, Referral Consultation calendar (America/New_York, Mon–Fri 8–5), Leads Pipeline stage Consultation Booked; General Support Bot prompt fixes live (signup link, AI disclosure, consultation optional), Auto Follow-up live, 30-Day Email stop-on-response.
- 2026-11-25 — CRC → Hub sync seen working with CRC test client "Test Test" (Lead Status = Client, Needs Onboarding = Yes).

## Assumed / not verified
- The two "Test Test" contacts (25 Nov CRC test client and 8 Dec email-test contact) may be the same GHL contact — not checked.
- Whether a Hub-created lead with Lead Status = Lead syncs back into CRC — never tested.
- Needs Onboarding → No has never been seen happen (test client stuck at 86%).
- Workflow states above are from 2–3 Dec notes; nothing has been published since as far as the notes say, but re-check in GHL/KHL before acting.
- Sales Bot v2 settings flagged but unchanged: hand-over reactivates after 8h; manual-message sleep 1h; max 15 messages per conversation.
- Domain Configuration still on getcredithelpnow.com (true on 8 Dec 16:43 UTC).
- GHL deletes an unverified sending domain after ~30 days (was Jan 3); no longer relevant now that it verified.
