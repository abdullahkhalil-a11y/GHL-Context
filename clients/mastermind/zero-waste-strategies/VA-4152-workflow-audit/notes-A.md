# VA-4152 Workflow Audit - Notes A (Zero Waste Strategies)

Subaccount (KHL): 01a2607d-7bf0-74ad-82e0-c162e3b5dce7. Read-only audit via KHL read_workflow / get_resource / list_* only. Synced 2026-12-10.
Read once only for reference: published "[MM Marketing Plans] Free Community - Joined" (c586) = form trigger -> grant group access -> tag -> remove from workflow -> create opportunity -> email (no findings reported on it).

Global notes (apply to several workflows):
- All 10 workflows: timezone = account, no time window, Stop on Response OFF (except 2.Lead Magnet draft = ON), allowMultiple (re-entry) ON (except Recipe = OFF), autoMarkAsRead ON for lead-magnet workflows.
- Folder listing (list_folders, workflow): [MM Marketing Plans] Lead Magnet (f9d9b644); [MM Marketing Plans] Lead Magnet For Existing Business (3e8bcd53 AND ce175884, same name twice); Sales Call Funnel (c98dbeb8); One Day Launch; Product Sales Page For Existing Business (x2); Sales Page Funnel. Newsletter Email and Recipe are in no folder.
- Calendars synced: 3 x "Free Consultation Call" (two inactive, one active = ehMolYDYiQwbCfWAgGDJ). Forms: 12 synced; "[MM Marketing Plans] Business Lead Magnet - Sign Up Form" exists twice, "Free Community Opt-in Form" twice (snapshot duplicates).
- Email templates referenced by the published/draft lead-magnet and newsletter workflows (e.g. 685191f1559c56395a4868e8, 6851cb35559c56b61148af10, 6855d0a5345ab755ececadd7, and the June-2025 follow-up templates in workflow 2) did NOT appear in the synced email_template list (72 rows). Could not confirm template bodies from KHL; verify in GHL UI (may just be sync gap).

---

## 1.Lead Magnet - Resource Guide Sign Up Confirmation Only (996b70f4) — published, folder: [MM Marketing Plans] Lead Magnet
- Trigger: Form Submitted, form.id is-any-of [LZdBXKB6BjH0ydWSEWRU] = "[MM Marketing Plans] Lead Magnet - Sign Up Form". Trigger active.
- Does: tags contact, sends internal notification to all users, sends one confirmation/download email. No follow-up.
- References: tag "lead magnet - optin"; custom values lead_magnet_type ("Resource Guide"), lead_magnet_your_full_name ("Zero Waste Strategies"); email template 685191f1559c56395a4868e8 (subject "[Ready To Go] Your Access Is Inside!"); from_email {{location.email}}.
- Findings:
  - [Duplicate/Conflict] [Medium] Draft "2.Lead Magnet - Confirmation + Follow Up" has the same form (LZdBXK...), same tag and same first 3 steps; if published both fire and the contact gets the confirmation email twice and a double internal notification -> keep only one; either fold the follow-up steps into this workflow or leave the draft unpublished/delete it.
  - [Improvement] [Medium] Only one email, no nurture/follow-up, so the lead magnet leads nowhere -> decide whether to use the 2.Lead Magnet follow-up sequence (replace, not add).
  - [Improvement] [Low] Allow re-entry ON: re-submitting the form re-sends the download email and re-notifies the team (acceptable for a "resend my guide" use; confirm intent).
  - [Improvement] [Low] Email template not found in synced template list; confirm body/download link (not verifiable here).
  - [Improvement] [Low] Naming/numbering "1." / "2." / "3." mixes confirmation-only and follow-up variants; rename to make the live one obvious.

## 3.Lead Magnet - Checklist Sign Up Confirmation Only (cc29748f) — published, folder: [MM Marketing Plans] Lead Magnet
- Trigger: Form Submitted, form.id is-any-of [OBxcnW0EcGuLgDxYM0xH]. Trigger active. Trigger name "Form Submitted - Lead Magnet Optin 2". Form name per read_workflow: "[MM Marketing Plans] Business Lead Magnet - Sign Up Form".
- Does: tags contact "lead magnet - optin", internal notification (title "New Checklist Optin!"), sends one confirmation/download email.
- References: tag "lead magnet - optin"; custom value _custom_valueslead_magnet_title2_ (the key is malformed but exists: "Sustainability Consulting Unlocked: 20 Steps..."); email template 6851cb35559c56b61148af10; from_name lead_magnet_your_full_name.
- Findings:
  - [Duplicate/Conflict] [High] This published workflow is on the same form as the two draft "1.Business Lead Magnet - Confirmation + Follow Up" copies (copy 1 uses form OBxcnW0... exactly; copy 2 uses gCA1y1..., the second form with the same name). Publishing copy 1 would send two sequences to every checklist optin, and the same form would also keep adding the generic "lead magnet - optin" tag -> before publishing any Business Lead Magnet draft, decide one workflow per form; remove this one or change it to the business tag/sequence.
  - [Duplicate/Conflict] [Medium] Tag mismatch: a form named "Business Lead Magnet" adds tag "lead magnet - optin" (same tag as the Resource Guide workflow) instead of "business lead magnet - optin" (which exists as a tag) -> cannot tell the two audiences apart in smart lists; add the distinct tag or confirm intentionally shared.
  - [Improvement] [Medium] Name says "Checklist" and notification mentions the checklist title, but the trigger form is named "Business Lead Magnet - Sign Up Form"; confirm the form really is the checklist optin and email template 6851cb35... is the checklist email.
  - [Improvement] [Low] Custom value key "_custom_valueslead_magnet_title2_" is malformed (merge works as typed but is fragile) -> rename key.
  - [Improvement] [Low] Same as workflow 1: single email only, re-entry ON, template not found in synced list.

## Newsletter Email (d27d772f) — published, folder: none
- Trigger: Form Submitted, form.id is-any-of [9tqQyW2DKcD1a4KTtf8A] = "Newsletter Optin". Trigger active.
- Does: sends one welcome email "[You're In!] Monthly Zero Waste Business Newsletter" (preheader "Get the latest Zero Waste updates!").
- References: email template 6855d0a5345ab755ececadd7; from_name "Zero Waste Strategies", from_email info@0waste.org; UTM/link tracking on.
- Findings:
  - [Improvement] [Medium] No tag added; the tags "newsletter" and "newsletter open" exist but this workflow does not apply "newsletter" -> add Add Tag "newsletter" so subscribers can be segmented for the monthly send.
  - [Improvement] [Low] No internal notification (the other optin workflows have one); optional.
  - [Improvement] [Low] Template 6855d0a5... is not in the synced template list (list has "Newsletter Welcome" 67e2e385...); confirm the right template is attached and that info@0waste.org is a verified sending address (other workflows use {{location.email}} / stacy@0waste.org).
  - [Improvement] [Low] Re-entry ON: each re-submission re-sends the welcome email.

## 2.Lead Magnet - Confirmation + Follow Up (a57e77ea) — draft, folder: [MM Marketing Plans] Lead Magnet
- Trigger: Form Submitted, form.id is-any-of [LZdBXKB6BjH0ydWSEWRU] ("[MM Marketing Plans] Lead Magnet - Sign Up Form"). Trigger is INACTIVE (active:false) as well as workflow draft.
- Does: tag, internal notification, confirmation email, then 6-email nurture over 12 days: +1d "How's it going so far?", +2d "The only true catalyst for change...", +4d "can you help me, help you?" (feedback), +3d "what's next? the answer is inside." (Push To Product #1), +2d "short email (but a must read)" (Push To Product #2). Ends with no goal/exit.
- References: tag "lead magnet - optin"; custom values lead_magnet_type, lead_magnet_your_full_name; templates 68518ede20e1fb70d9212849 (confirmation), 670412c842126a55b90173b9 (1-day), 685194717bbca94e63dea7f0, 68518ea7d06fca4344398021, 68519649c94dfd2bb61b2164, 6851981f43f3eb4c515b73e6. Workflow senderAddress stacy@0waste.org / "Zero Waste Strategies"; each email uses from_email {{location.email}}.
- Findings:
  - [Duplicate/Conflict] [High] If published it overlaps workflow 1 (published, same form LZdBXK...): double confirmation email and double notification -> publish only one; if this follow-up is wanted, replace workflow 1 with it (unpublish 1 first).
  - [Inactive] [Medium] Trigger itself is inactive, so publishing the workflow alone will not make it fire -> enable trigger when publishing.
  - [Improvement] [Medium] No goal/stop condition: contacts continue to receive "Push To Product" emails after they buy or book -> add Goal (purchase tag/Payment received or "sales funnel - offer purchased"/ "call funnel - offer purchased" tags) or remove-on-tag.
  - [Improvement] [Medium] Stop on Response is ON: any reply to an email stops the nurture (maybe desired, but contradicts continuing push emails) and re-entry ON -> confirm both settings.
  - [Improvement] [Low] Follow-up 1-day template is the old 670412c8... "1. Lead Magnet Follow Up - Next Day" with the rest rebuilt in June 2025 (mixed template generations) and "Push To Product" emails: verify they point to a real product URL (not checkable here); templates for steps 3-6 not found in synced list.
  - [Improvement] [Low] Notification title says "New Ebook Optin!" while the lead magnet is a Resource Guide.
  - [Improvement] [Low] Sender: workflow default stacy@0waste.org vs per-email {{location.email}}; no unsubscribe-handling issues seen (email only, no SMS).
  - What it does if published: on submit of the Resource Guide form, same as workflow 1 plus 5 follow-up emails; nothing stops it early.

## 1.Business Lead Magnet - Confirmation + Follow Up (b670752) — draft (copy 1), folder: [MM Marketing Plans] Lead Magnet For Existing Business (3e8bcd53)
- Trigger: Form Submitted, form.id is-any-of [OBxcnW0EcGuLgDxYM0xH]. Trigger INACTIVE.
- Does: tag "business lead magnet - optin", internal notification, Email 1 confirmation, then waits 1d/2d/4d/3d/2d between Emails 2-6 (1-day, 3-day, feedback "{{contact.first_name}} can you help me, help you?", "Push To Call", "Book A Call"), then waits 2d and a Goal "Booked Call" (appointment status confirmed on calendar 0Xav4hTy2QovPR51Y5xF, action exit) at the end.
- References: tag "business lead magnet - optin"; custom values business_lead_magnet_title (EMPTY), business_lead_magnet_your_full_name ("Zero Waste Strategies"), business_lead_magnet_your_first_name (EMPTY); templates 671a7589c735b2633dbab7bd, 671a7586f8232475b38ec19b, 671a7587cbb36d6b796c5cbd, 671a7587489a086fc900f521, 671a7588b398e349fed9d8f5, 671a7589f8232431a08ec1ad (all exist in template list as "Business Lead Magnet" templates); goal calendar 0Xav4h...
- Findings:
  - [Duplicate/Conflict] [High] Same form (OBxcnW0...) as published workflow 3 -> double send if published (see workflow 3). Also differs from copy 2 only by form id / templates / goal calendar.
  - [Broken] [High] Goal calendar 0Xav4hTy2QovPR51Y5xF is not the active "Free Consultation Call" calendar (active one is ehMolYDYiQwbCfWAgGDJ); points at one of the two inactive duplicate calendars, so the goal will never be met and people who book still get the "Book A Call" emails -> repoint goal to the live calendar.
  - [Broken] [Medium] Custom values business_lead_magnet_title and business_lead_magnet_your_first_name are blank: notification text reads "...to download your !" and Email 5 from_name is blank -> fill the values or switch to the lead_magnet_* ones.
  - [Improvement] [Medium] Goal sits at the very end after the last wait; it also exits only after email 6 + 2d; make sure goal is evaluated throughout (GHL goal jumps from anywhere, fine) but the final step otherwise leads nowhere (no tag/opportunity update on non-bookers).
  - [Inactive] [Medium] Trigger inactive + draft.
  - [Improvement] [Low] Notification title "New Ebook Optin!"; stopOnResponse OFF; re-entry ON.
  - What it does if published: form OBxcnW0 submissions get business tag + 6-email nurture to booking over ~14 days, running alongside workflow 3's confirmation.

## 1.Business Lead Magnet - Confirmation + Follow Up (e2ac71dd) — draft (copy 2), folder: [MM Marketing Plans] Lead Magnet For Existing Business (ce175884)
- Trigger: Form Submitted, form.id is-any-of [gCA1y1uXYBROrG0RhIwf]. Trigger INACTIVE.
- Does: identical step list to copy 1 (tag, notification, 6 emails with the same waits, goal "Booked Call").
- References: same tag/custom values/subjects as copy 1; templates 6a0b88d25b5e4b1659281525, ...ba766281521, ...1f2428151b, ...7a0328151d, ...593028151f, ...bb93128152b (exist in list); goal calendar E6E7Cb O73qd2spGdbqck (E6E7CbO73qd2spGdbqck).
- Copy 1 vs copy 2: identical steps/waits/subjects/settings (both created by snapshot; copy 2 on 2026-05-18, copy 1 on 2024-10-24). They differ ONLY in: trigger form id (OBxcnW0 vs gCA1y1 = the two same-named forms), email template IDs (671a... vs 6a0b88d2...), goal calendar id (0Xav4h vs E6E7Cb), and folder (both named "Lead Magnet For Existing Business", different ids).
- Findings:
  - [Duplicate/Conflict] [High] Exact duplicate of copy 1 (duplicate snapshot import); both on same-named form copies; if both published and both forms are used, double sequences. Delete the unused copy and the unused duplicate form/folder.
  - [Broken] [High] Goal calendar E6E7CbO73qd2spGdbqck is not the active calendar ehMolYDYiQwbCfWAgGDJ -> goal never met; repoint.
  - [Broken] [Medium] Same blank business_lead_magnet_title / your_first_name values as copy 1.
  - [Inactive] [Medium] Trigger inactive + draft.
  - [Improvement] [Low] Confirm which of the two "Business Lead Magnet - Sign Up Form" forms is on the live funnel page; the other can be removed.

## 1. Sales Call Appointment Confirmation + Reminder (94fa715b) — draft, folder: [MM Marketing Plans] Sales Call Funnel (c98dbeb8)
- Trigger: Appointment (raw), conditions: eventType == normal, appointment.status == confirmed, calendar.id == ehMolYDYiQwbCfWAgGDJ (the active "Free Consultation Call"). Trigger INACTIVE.
- Does: assign contact to user 5bycfSFaeXd6opSwZK87; create opportunity in pipeline "Sales Call Funnel" stage "Booked Appointment" (name "{{contact.name}} - Sales Call Booked", source attribution sessionSource); confirmation email; wait until 3 days before appointment (skip if passed) -> email; wait until 24h before (skip) -> email; wait until 20 min before (next) -> "See you in 20 minutes!".
- References: calendar ehMolYD... (valid, active); pipeline id BP50YHBVBC62TahRksZu / stage 2cb65baa... (pipeline "Sales Call Funnel" exists, ids not individually verified); user 5bycfSFaeXd6opSwZK87 (appears as a creator in the old location R6sVpNW6...; not verified present in this account); templates 670412c44d8a17e1aa0f00cb, 670412c6033069348c9f3013, 670412c78b954eb577f107c4, 670412c78b954e1c96f107c6 (exist as "Sales Call" templates); from_name {{user.name}}, from_email {{user.email}}.
- Findings:
  - [Inactive] [High] Workflow is draft AND its trigger is inactive, so the live calendar currently has no confirmation/reminder emails (calendar notifications for email/sms/reminder are also all off) -> publish and enable trigger after fixes.
  - [Broken] [High] Sender uses {{user.name}} / {{user.email}} (assigned user) while the calendar has no team members; if assigned user 5bycfSF... does not exist in this account the assign step fails and from name/email are blank -> use a real user or {{location.name}}/{{location.email}} (the Business copies already use the latter).
  - [Duplicate/Conflict] [Medium] Create Opportunity (not Find/Update) runs on every confirmed booking and a reschedule re-enters (appointment triggers always re-enter) -> duplicate opportunities; add Find Opportunity first / use update.
  - [Improvement] [Medium] No cancel/no-show handling and no Remove from Workflow other lead-magnet nurture; contacts in the lead magnet nurture (workflow 2) keep getting "Book a call" emails after booking, because this workflow does not remove them from workflow 2.
  - [Improvement] [Low] Reminders are email only (no SMS) with no SMS opt-out issue; no update to opportunity after call; Stop on Response off.
  - What it does if published: booking on the live calendar assigns user, creates a "Booked Appointment" opportunity, sends confirmation + 3-day, 1-day, 20-min emails.

## 2. Business Call Appointment Confirmation + Reminder (c12672a7) — draft (copy 1), folder: [MM Marketing Plans] Lead Magnet For Existing Business (3e8bcd53)
- Trigger: Appointment (raw), eventType == normal, status == confirmed, calendar.id == 0Xav4hTy2QovPR51Y5xF. Trigger INACTIVE.
- Does: Remove from workflow "1.Business Lead Magnet..." copy 1 (c0dfd98b); assign user 5C7K4p8VFUJGa5hny0RO (step named "[EDIT THIS]"); create opportunity in pipeline 13gS81iSdQE3QhbZiCCR stage 37e4a829... ("Business Sales Call Funnel"); confirmation email; 3-day, 24h, 20-min appointment-based reminder emails (same waits as workflow 1).
- References: calendar 0Xav4h... (not the active calendar); user 5C7K4p8VFUJGa5hny0RO (placeholder "EDIT THIS"); templates 671a758485e9f5af9aef02f7, 671a7584b398e31870d9d8ed, 671a75855004e66a6badc271, 671a75867932aa1dd0e4c66e (exist); custom value business_lead_magnet_your_first_name (blank) used as from_name of email 2.
- Findings:
  - [Broken] [High] Calendar 0Xav4h... is not the live calendar (ehMolYD... is the only active one) -> trigger can never fire for real bookings.
  - [Broken] [Medium] Step name "Assign to user [EDIT THIS]" still carries the template placeholder; user 5C7K4p8... (is the calendar's old team member from location R6sV...) may not exist here.
  - [Broken] [Medium] Email 2 from_name = business_lead_magnet_your_first_name which is blank -> blank sender name.
  - [Duplicate/Conflict] [High] On the same calendar as "1. Sales Call Appointment Confirmation + Reminder" if repointed to ehMolYD...: both would fire for every booking (two confirmations/reminders, two opportunities) -> one calendar, one confirmation workflow, or filter by tag/source.
  - [Duplicate/Conflict] [Medium] Create Opportunity runs on each booking/reschedule (no Find) -> duplicate opportunities; Remove from Workflow targets the copy-1 nurture only.
  - [Inactive] [Medium] Trigger inactive + draft.
  - What it does if published: confirmed booking removes the contact from business lead magnet nurture, assigns user, creates opportunity, sends confirmation and 3 reminders.

## 2. Business Call Appointment Confirmation + Reminder (e53371ec) — draft (copy 2), folder: [MM Marketing Plans] Lead Magnet For Existing Business (ce175884)
- Trigger: Appointment (raw), eventType == normal, status == confirmed, calendar.id == E6E7CbO73qd2spGdbqck. Trigger INACTIVE.
- Does: same as copy 1 but Remove from Workflow targets copy 2 nurture (23391c1c); pipeline y0z4sm3EXRVnCS4hf46w stage 47c849ab...; confirmation email from_name {{location.name}}.
- Copy 1 vs copy 2: identical step order/waits/subjects; differ in calendar id (0Xav4h vs E6E7Cb), remove-from-workflow target (copy-1 vs copy-2 lead magnet), pipeline/stage ids (13gS81/37e4a8 vs y0z4sm/47c849), template ids (671a... vs 6a0b88d2...), and folder; copy 1 email-2 from_name is the blank custom value in both.
- Findings:
  - [Broken] [High] Calendar E6E7Cb... is not the active calendar -> never fires.
  - [Duplicate/Conflict] [High] Exact functional duplicate of copy 1 (snapshot imported twice); delete the unused copy/folder.
  - [Broken] [Medium] "[EDIT THIS]" assign step and blank first-name from_name as copy 1.
  - [Duplicate/Conflict] [Medium] Same overlap risk with workflow 1 Sales Call once repointed.
  - [Inactive] [Medium] Trigger inactive + draft.

## Recipe - Email Drip Sequence (dbf470d5) — draft, folder: none
- Trigger: Form Submitted, conditions [] (no form filter = fires on EVERY form submission in the account). Trigger INACTIVE. Allow re-entry OFF.
- Does: Email 1 -> wait for open (or 1 day) -> if opened: wait 1 day (09:00-17:00 window) -> Email 2 -> same check -> Email 3 -> Email 4; if not opened: "Email N With New Subject" resend, wait 1 day, Go To the next email. Ends after Email 4.
- References: none real; 7 email actions with inline html "Create a text email here or build visual emails in Marketing > Emails > Templates..." and subjects "SUBJECT GOES HERE" / "NEW SUBJECT GOES HERE"; from {{location.name}} / {{location.email}}.
- Findings:
  - [Broken] [High] All 7 emails are the GHL default body and placeholder subjects ("SUBJECT GOES HERE"); publishing sends placeholder text to every form submitter -> do not publish as is.
  - [Broken] [High] Trigger has no form filter: would fire on every form in the account (including Newsletter, Lead Magnet, Free Community) on top of their own workflows -> add "Form is" filter before publishing.
  - [Inactive] [Medium] Draft with inactive trigger; it is a template ("Recipe") from the snapshot, not a live asset.
  - [Improvement] [Low] Each IF/ELSE has an empty "None" branch (dead end if neither opened nor not-opened evaluates, e.g. tracking off); open tracking is unreliable (bot/privacy opens) -> consider click-based branching.
  - [Improvement] [Low] No goal/stop, no tag or opportunity logic.
  - What it does if published: any form submit starts a 4-email drip of placeholder emails.

---

## Trigger index

| workflow (id short) | status | trigger type | exact filter value | tags added/removed | messages sent |
|---|---|---|---|---|---|
| 1.Lead Magnet - Resource Guide Sign Up Confirmation Only (996b70f4) | published | Form Submitted | form.id is-any-of LZdBXKB6BjH0ydWSEWRU ("[MM Marketing Plans] Lead Magnet - Sign Up Form") | adds "lead magnet - optin" | internal notification (all users); email "[Ready To Go] Your Access Is Inside!" |
| 3.Lead Magnet - Checklist Sign Up Confirmation Only (cc29748f) | published | Form Submitted | form.id is-any-of OBxcnW0EcGuLgDxYM0xH ("[MM Marketing Plans] Business Lead Magnet - Sign Up Form") | adds "lead magnet - optin" | internal notification; email "[Ready To Go] Your Access Is Inside!" |
| Newsletter Email (d27d772f) | published | Form Submitted | form.id is-any-of 9tqQyW2DKcD1a4KTtf8A ("Newsletter Optin") | none | email "[You're In!] Monthly Zero Waste Business Newsletter" |
| 2.Lead Magnet - Confirmation + Follow Up (a57e77ea) | draft (trigger inactive) | Form Submitted | form.id is-any-of LZdBXKB6BjH0ydWSEWRU | adds "lead magnet - optin" | internal notification; 6 emails (confirmation, 1d, 3d, feedback, product push 1, product push 2) |
| 1.Business Lead Magnet - Confirmation + Follow Up copy 1 (b670752) | draft (trigger inactive) | Form Submitted | form.id is-any-of OBxcnW0EcGuLgDxYM0xH | adds "business lead magnet - optin" | internal notification; 6 emails; goal: appointment confirmed on calendar 0Xav4hTy2QovPR51Y5xF |
| 1.Business Lead Magnet - Confirmation + Follow Up copy 2 (e2ac71dd) | draft (trigger inactive) | Form Submitted | form.id is-any-of gCA1y1uXYBROrG0RhIwf | adds "business lead magnet - optin" | internal notification; 6 emails; goal: appointment confirmed on calendar E6E7CbO73qd2spGdbqck |
| 1. Sales Call Appointment Confirmation + Reminder (94fa715b) | draft (trigger inactive) | Appointment (raw) | eventType == normal AND status == confirmed AND calendar.id == ehMolYDYiQwbCfWAgGDJ | none (creates opportunity "Sales Call Funnel" / "Booked Appointment"; assigns user 5bycfSF...) | 4 emails (confirmation, 3 days, 1 day, 20 min) |
| 2. Business Call Appointment Confirmation + Reminder copy 1 (c12672a7) | draft (trigger inactive) | Appointment (raw) | eventType == normal AND status == confirmed AND calendar.id == 0Xav4hTy2QovPR51Y5xF | none (removes from workflow c0dfd98b; creates opp pipeline 13gS81iSdQE3QhbZiCCR; assigns user 5C7K4p8...) | 4 emails (confirmation, 3 days, 1 day, 20 min) |
| 2. Business Call Appointment Confirmation + Reminder copy 2 (e53371ec) | draft (trigger inactive) | Appointment (raw) | eventType == normal AND status == confirmed AND calendar.id == E6E7CbO73qd2spGdbqck | none (removes from workflow 23391c1c; creates opp pipeline y0z4sm3EXRVnCS4hf46w; assigns user 5C7K4p8...) | 4 emails (confirmation, 3 days, 1 day, 20 min) |
| Recipe - Email Drip Sequence (dbf470d5) | draft (trigger inactive) | Form Submitted | no filter (conditions []) | none | up to 4 placeholder emails (+ resends with "NEW SUBJECT GOES HERE") |

Trigger conflicts to carry forward: form LZdBXK... (workflow 1 live + workflow 2 draft + Recipe no-filter); form OBxcnW0... (workflow 3 live + Business copy 1 draft); calendar ehMolYD... (Sales Call draft; the only active calendar; Business drafts point to inactive calendars); tag "lead magnet - optin" added by workflows 1, 3 and 2.
