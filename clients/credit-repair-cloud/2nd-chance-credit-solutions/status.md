# Status — 2nd Chance Credit Solutions (VA-3844)

_Last updated: 2026-12-09 (PKT evening; reported by Abdullah via chat, not re-checked by Claude). Built from the project's memory notes and build files; dates say when each item was last checked. Anything not re-checked since then is a working note, not live state._

## Where things stand (one paragraph)
The whole new build is in GHL as **Drafts / Mode Off**, waiting for the client to test and approve. The old General Support Bot and the old onboarding workflows are still live. The client has had the AI review package and sent three rounds of feedback (round 2 applied, round 3 = reply only). The email blocker of the last week is fixed: on 8 Dec the client verified the domain registrant email, the suspension lifted, and **reply.2ndchancecs.com verified in GHL** (send + receive tested). On 9 Dec reply.2ndchancecs.com became the **default sending domain** and a real test email landed in the inbox. Next (as told to the client on 9 Dec): final end-to-end testing, the review package with the combined schedule, then the live call + go-live.

## Waiting on the client / CRC
- [ ] **Root DMARC:** CRC (Vida) says `_dmarc.2ndchancecs.com` is now saved (9 Dec). Client asked us to **recheck Thu 11 / Fri 12 Dec** for propagation. Expected value `v=DMARC1; p=none; rua=mailto:reports@2ndchancecs.com`. (8 Dec 21:43 UTC it was not live.)
- [ ] **DMARC on the subdomain:** live DNS (8 Dec 21:43 UTC) now returns **one** `_dmarc.reply` record, but its `rua=` is missing `mailto:` (should be `rua=mailto:reports@2ndchancecs.com`). Same drafted reply asks CRC to fix it.
- [ ] **Nameservers:** NS changed to ns1/ns2.mycreditrepairsite.com (CRC's cPanel) by someone after the suspension lifted. CRC to confirm that was intentional (8 Dec 16:12 UTC).
- [ ] **Website not published:** 2ndchancecs.com shows an empty "Index of /" page (8 Dec); still waiting on CRC (9 Dec). Separate from VA-3844, but blocks merchant approval.
- [ ] **info@2ndchancecs.com receiving:** root MX now points at itself (CRC mail). Client to test that info@ receives; untested since the suspension lifted.
- [ ] **Client testing / approval** of Sales Bot v2 + all drafts, then the **live walkthrough call** (booking link was given in the 4 Dec reply).
- [ ] **Lawyer-approved wording** for cancellation policy + 90-Day Progress Guarantee before it goes in the KB (draft in `files/client-package/KB draft - guarantee and cancellation (not applied).md`).
- [ ] Decide whether "Requested Follow-up – Clear" should fire automatically (today nothing fires it, so flagged leads never auto-resume).

## Next steps (in order)
1. [ ] **Finish the email test** (Abdullah): reply once to the 9 Dec test email and confirm it lands in Conversations; then remove his test contact from "New Lead - 30-Day Email Nurturing Sequence". Optional: start warm-up.
2. [ ] **Clean up "Test Test"** (8 Dec email-test contact): delete the contact and its Client Onboarding – Onboarding Re-Enroll opportunity (or remove tag `client`). Needs Abdullah's OK. First check it isn't the 25 Nov CRC test client.
3. [ ] **Sales Bot v2 check-up** (2 Dec notes say all done; confirm, don't redo):
   - [ ] Live prompt matches `testing/sales-bot-v2-prompt.md` (follow-up rule + "already a client" rule), Mode **Off**.
   - [ ] KB has the "I'm already a client" FAQ (`testing/sales-bot-v2-kb.md`).
   - [ ] Run `testing/30-scenarios.md` in "Try your agent" (not re-run since the 3 Dec prompt).
   - [ ] Client login (Neil, Account Admin) can open AI Agents > Conversation AI.
   - [ ] Client has the review PDF (`files/client-package/`).
4. [ ] **Re-sync inventory** before changing anything (first filled 8 Dec 21:52 UTC). Check the stray draft "New Workflow : 1796398675685" (probably an empty leftover) and whether "2nd Chance Website Lead Form" should feed Lead Intake.
5. [ ] **Custom value `prospect_booking_link`** is still `[Booking URL]` (KHL copy of 8 Dec); set it to the Referral Consultation link (Hamza / Abdullah).
6. [ ] **After client approval:** live walkthrough with `testing/journeys.md`, then the go-live switch below, then delete the CRC test client and do the training call.

## Go-live switch (only after client approval)
- Publish: Onboarding Reminders SMS v2 + Email v2, Onboarding Complete, New Signup Alert, Human Help Alert, Email Reply Alert, AI Takeover – Pause Campaign, 14-Day Resume – 72h Check, Requested Follow-up – Flag, Lead Intake, Consultation Booked, Consultation No-Show Follow-up, Enrollment – Stop Prospect Campaign, Prospect – Personal Call Task (Day 7), 14-Day Campaign – Start for New Leads, plus Hamza's 14-Day sequence.
- Set to Draft: old Client Onboarding + Client Onboarding – SMS (and their old reminders). Re-point Client Onboarding Re-Enroll → Email v2.
- Turn off the 30-day email enrollment in live "Lead Status Update".
- Sales Bot v2 → Auto-Pilot; decide the General Support Bot's fate (two bots can't share one SMS deploy rule).
- Never publish "SMS Sequence – Sign Up" (superseded).

## Done (verified, with date)
- 2026-12-09 (Abdullah) — Domain switch done: reply.2ndchancecs.com is the **Default Dedicated Domain**, verified, ready to send (shared IP, SSL issued, warm-up not started; optional). Sender: Neil Mustafa <info@2ndchancecs.com>.
- 2026-12-09 (Abdullah) — Test via "New Lead - 30-Day Email Nurturing Sequence": landed in inbox; mailed-by + signed-by reply.2ndchancecs.com; reply-to info@reply.2ndchancecs.com.
- 2026-12-09 — Client asked "where do we go from here"; reply sent: end-to-end testing → review package with combined schedule → live call.
- 2026-12-08 21:52 UTC (KHL) — published = old set only (Client Onboarding + SMS, Call Reminders, Re-Enroll, Cold Lead Status Update, Lead Status Update, 30-Day Email, Onboarding Call Booked); all VA-3844 workflows Draft; General Support Bot auto-pilot; Sales Bot v2 off.
- 2026-12-08 21:43 UTC — live DNS: the duplicate SPF/DKIM/MX entries in cPanel are harmless (live returns one of each).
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
