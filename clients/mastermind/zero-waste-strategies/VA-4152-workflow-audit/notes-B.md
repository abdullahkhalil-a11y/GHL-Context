# Zero Waste Strategies - Workflow audit notes B (One Day Launch, purchase workflows, Fast 5 Lite)

Read-only audit via KHL (synced 2026-12-10). Subaccount 01a2607d-7bf0-74ad-82e0-c162e3b5dce7. All 10 workflows are draft and every trigger in them is `active:false`. Nothing was changed.
Note: this is a KHL sync snapshot, not a live execution check. Only the 10 listed workflows plus the published "Paid Community - Purchased" reference were read; the other 18 workflows in the account were not read, so "nothing else adds/removes X" below only covers the workflows I read.

## Cross-cutting facts (used by several sections)
- ODL hand-off chain (as built in the 5 ODL workflows):
  - Someone/something manually adds tag `one day launch - start invite workflow` -> WF1 Invite (nothing in the 10 read workflows adds this tag).
  - WF1 runs the invite emails. Registration form submit -> WF2. WF2 does `Remove from Workflow: WF1` (ghlId 3883598b = WF1) and adds tag `one day launch - registered`. WF1 also has a Goal on that tag.
  - WF2 ends with `Add to Workflow - Replay + Countdown` -> ghlId 5b02c552 = WF3 (input_trigger_params true). This is the ONLY entry to WF3 found (WF3 has 0 triggers). Entry happens after: wait until 15 min after event start, then 2 hours.
  - WF2b (upgrade order form) adds tag `one day launch - upgrade`; WF2 checks that tag at "1 day before 4:30pm" and skips the Upgrade Push email.
  - WF2c (trigger link click) only creates an opportunity.
  - WF3 goal tag `one day launch - purchased offer` is added by NONE of the 10 workflows read. The "Sales Funnel - Main Offer Purchased" workflow instead does `Remove from Workflow` -> 5b02c552 (WF3) and adds `sales funnel - offer purchased`.
- Tags that exist but are used by none of these workflows: `one day launch - in invite workflow`, `one day launch - in closedown workflow`, `one day launch - remove existing customers`. `one day launch - existing customer` is only read (If/Else) - nothing sets it in these workflows.
- Event dates are hardcoded in the past (see WF1/WF2) and differ between WF1 and WF2. Custom values `event_date`, `event_day`, `event_name`, `event_type` (used in ODL email subjects/from-names) have NO value in this account. `sales_call_offer_name`, `sales_page_offer_name`, `sales_call_your_full_name` also have no value. `business_sales_offer_name` and `business_sales_your_full_name` are filled.
- Several emails use `{{user.name}}` / `{{user.email}}` / `{{user.first_name}}` as From (WF1, WF2, WF3, WF2b, Sales Funnel, Sales Call). These resolve to the contact's assigned user; contacts coming from forms with no assigned user may get blank sender values - verify.
- Create Opportunity steps everywhere: read_workflow flags that later steps can't update the opportunity (no Find Opportunity). Each of WF2, WF2b, WF2c, WF3 creates a NEW opportunity in the same "One Day Launch" pipeline rather than moving one opportunity along stages -> likely duplicate opportunities per contact (unverified: GHL dedupes by contact id unless duplicates allowed; `allowMultipleOpportunity` is false in all).
- Folders: `list_folders` (workflow) returns 8 folders. Names are duplicated in the account (two "Lead Magnet For Existing Business", two "Product Sales Page For Existing Business").

---

## 1.One Day Launch Invite (a0d9) — draft, folder: [MM Marketing Plans] One Day Launch (134fd9e6)
- Trigger: Contact Tag - Tag Added = `one day launch - start invite workflow` (only filter)
- Does: Removes the start tag. If has tag `one day launch - existing customer` -> branch is empty (contact exits, nothing sent). Otherwise sets event start date, then 7 invite emails timed relative to the event (10 days, ~7 days, 4 days, ~3 days, 1 day, 2h before, 15 min before), ends with a Goal (tag `one day launch - registered` added -> exit).
- References: tags `one day launch - start invite workflow`, `one day launch - existing customer`, `one day launch - registered`; 7 email templates (builder templates 670412b6... to 670412b9...); custom values event_day, event_name; Set Event Start Date = 2024-06-11T11:00-07:00.
- Settings: allowMultiple (re-entry) ON, stopOnResponse off, timezone account.
- Findings:
  - [Broken] [High] Set Event Start Date is hardcoded to 2024-06-11 11:00 -07:00, in the past. All waits are "before event" waits with appointmentCondition "skip", so if published now every wait is already past and the emails are skipped (or at best nothing meaningful is sent) -> set a current event date before publishing; ideally make the date come from one place.
  - [Conflict] [High] WF1's event date (2024-06-11 11:00, a Tuesday) disagrees with WF2's (2024-06-13 10:00, a Thursday). Step names say "Thursday 10am" -> use one correct date in both workflows.
  - [Broken] [Medium] Email subjects/from-names rely on custom values `event_day`, `event_name` which are empty in this account (e.g. "Are we on for {{ custom_values.event_day }}?", "Our {{ custom_values.event_name }} call is LIVE") -> fill the event_* custom values before publishing.
  - [Improvement] [Low] Wait offsets don't match their labels if the event is 10am: "7 Days Before - 1pm" = 6d21h before, "3 Days Before - 8am" = 3d2h before, "Day of Event - 8am" = 2h before, "Day of - 945am" = 15 min before. Recheck against the real event time.
  - [Improvement] [Medium] No trigger/tagging source for `one day launch - start invite workflow` exists in the workflows read; it must be added manually or in bulk. Confirm who adds it and that contacts are not enrolled in WF1 after they have already registered (WF2 removes them from WF1 only when they submit the form).
  - [Improvement] [Low] Existing-customer branch is empty (silent exit). Intentional per design, but they are never told about the event.
  - [Improvement] [Low] Goal is the last step, so contacts who register earlier are only pulled out via WF2's Remove from Workflow, not by this Goal until it is reached; fine but redundant. Tags `in invite workflow` / `remove existing customers` exist and are unused.
- If published: any contact tagged `start invite workflow` gets the tag removed, and (if not existing customer) the 7-email sequence is evaluated against a June 2024 date - emails would not be sent on any sensible schedule.

## 2. One Day Launch Registered Confirmation & Reminders (a818) — draft, folder: [MM Marketing Plans] One Day Launch (134fd9e6)
- Trigger: Form Submitted - Form is `[MM Marketing Plans] One Day Launch - Sign Up Form` (form id Cck1hPSXsGLFdwuEgijZ)
- Does: Creates opportunity (pipeline One Day Launch, stage Registered, open), adds tag `one day launch - registered`, removes contact from WF1, sets event start date, sends registration confirmation, three pre-training emails (3d, 2d, 1d before 9:45am), then at 1 day before 4:30pm if tag `one day launch - upgrade` -> Go To "3 Hours Before"; else sends Upgrade Push email. Then 3-hour reminder, 15-min reminder, 15-min-late email, wait 2 hours, Add to Workflow -> WF3 (Replay & Closedown).
- References: form above; pipeline One Day Launch / stage Registered; tags `one day launch - registered`, `one day launch - upgrade`; WF1 (Remove), WF3 (Add); 8 email templates; custom values event_date, event_day, event_type; Set Event Start Date = 2024-06-13T10:00-07:00.
- Settings: re-entry OFF (allowMultiple false), allow multiple opportunities off, stopOnResponse off, timezone account.
- Findings:
  - [Broken] [High] Event start date hardcoded to 2024-06-13 10:00 -07:00 (past). All "before event" waits use "skip comms if date passed", so reminders would be skipped, but the final "Wait 2 Hours -> Add to Workflow WF3" still runs, pushing every new registrant into the Replay & Closedown sequence within hours (offer-closedown emails, then a "Didn't Buy / lost" opportunity) -> set a valid future event date before publishing and re-check "if date has passed" behaviour.
  - [Conflict] [High] WF1 uses a different event date (2024-06-11 11:00) -> unify.
  - [Broken] [Medium] Custom values `event_date`, `event_day`, `event_type` are empty in this account -> confirmation email subject "[Must Open] {{ custom_values.event_date }} Details Inside!" and from-name render blank text; fill them.
  - [Improvement] [Medium] Re-entry OFF + a single event date: a contact can only register once ever; for repeat launches contacts who registered last time never re-enter unless removed. Consider re-entry ON or clearing history per launch.
  - [Improvement] [Medium] Opportunity is created (not found/updated) and never moved; WF2b and WF2c create separate opportunities (Upgrade, Joined Live) and WF3 creates a lost one -> use Find Opportunity + Update Opportunity so one opportunity moves through stages (read_workflow warns about this).
  - [Improvement] [Low] Upgrade branch: Go To jumps into a node inside the "No" branch ("3 Hours Before"). Verify this Go To works in the builder; an upgrader who bought after 4:30pm the day before still gets the Upgrade Push.
  - [Improvement] [Low] No Stop-on-response or goal; contacts who reply are not treated differently. Fine for broadcast-style emails.
  - [Improvement] [Medium] Existing customers who register are not filtered here (WF1 and WF3 filter them, WF2 does not) - they get the full reminder set; probably intended, confirm.
- If published: form submits create a Registered opportunity, tag, and exit WF1, then reminders are skipped (event in the past) and the contact is dropped into WF3 after ~2h.

## 2b. One Day Launch - Upgrade Confirmation (ab74) — draft, folder: [MM Marketing Plans] One Day Launch (134fd9e6)
- Trigger: two triggers (OR), both Order Form Submission (two_step_form_submission): funnel `[MM Marketing Plans] One Day Launch` (KWhw0AING0rMhmkj2KwI), submission type = 2, and page is `Izj3fnhh4KMfZMGAAzdn` (Upsell Long) / `8Kzplwd2jHR0Nk7R7fI7` (Upsell Short).
- Does: Creates opportunity (One Day Launch / Upgrade / open, name "<name> - Upgrade"), adds tag `one day launch - upgrade`, sends "Your Upgrade Is Inside!" email.
- References: funnel KWhw0AING0rMhmkj2KwI; pipeline One Day Launch stage Upgrade; tag `one day launch - upgrade`; email template 670412ba8b954e703df107b1.
- Settings: re-entry OFF, stopOnResponse off.
- Findings:
  - [Broken] [High] Trigger page filters point to page ids `Izj3fnhh4KMfZMGAAzdn` and `8Kzplwd2jHR0Nk7R7fI7`, but the synced One Day Launch funnel's pages are JmaYXUf5zp9... (Encore Replay), wTMn30jc... (Event Confirmation), f1Dls2kV... (Registration), Jd6mgrcDGP0SSkc6UDuM (Upsell), rQXmAoicxfSmmfSr8Dv7 (Upsell Long). Neither filter id exists -> these triggers can never match; re-select the Upsell and Upsell Long pages.
  - [Broken] [Medium] The Upsell funnel step has `products: []` (no product attached on the step; unverified whether the page's order form carries a product). Confirm the upgrade actually has a product, otherwise there is no real purchase to trigger on.
  - [Improvement] [Medium] Re-entry OFF: a contact can only ever be confirmed for an upgrade once.
  - [Improvement] [Medium] No internal notification of the upgrade sale, and no check that the contact registered (no `one day launch - registered` tag condition).
  - [Improvement] [Low] Creates a second opportunity ("- Upgrade") instead of moving the Registered one.
  - [Improvement] [Low] The offer purchased tag used by WF3's goal (`one day launch - purchased offer`) is not added here, so upgraders still receive the WF3 replay/closedown emails and a "Didn't Buy" lost opportunity (unless the upgrade is meant to be a separate product - confirm).
- If published (after fixing page ids): confirms upgrade and enables WF2 to skip the Upgrade Push email.

## 2c. One Day Launch - Joined Live Link (ad96) — draft, folder: [MM Marketing Plans] One Day Launch (134fd9e6)
- Trigger: Trigger Link Clicked = trigger link `sK8b7tkufTLy7SS3oF0w` ("One Day Launch - Join Live Room")
- Does: Creates opportunity (One Day Launch / "Joined Live (Clicked Link)" / open, name "<name> - Joined Live"). Nothing else.
- References: trigger link sK8b7tkufTLy7SS3oF0w; pipeline One Day Launch stage "Joined Live (Clicked Link)".
- Settings: re-entry OFF.
- Findings:
  - [Broken] [High] The trigger link "One Day Launch - Join Live Room" has redirectTo `#` (as do all the ODL trigger links: Registration Page, Confirmation Page, Replay, Community, VIP Dashboard, VIP Upgrade, Offer Sales Page). Clicking goes nowhere -> set the real Zoom/live-room URL (or a custom value) before the emails that use the link go out.
  - [Improvement] [Medium] Creates a new opportunity per contact rather than moving the existing one; re-entry OFF means only the first click is recorded.
  - [Improvement] [Low] No tag added, so nothing else can react to "joined live" (e.g. WF3 or a live-attendee follow-up).
- If published: link click creates a "Joined Live" opportunity only.

## 3. One Day Launch - Replay & Closedown (b36a) — draft, folder: [MM Marketing Plans] One Day Launch (134fd9e6)
- Trigger: none (0 triggers). Entered only by `Add to Workflow` from WF2 (ghlId 5b02c552 is this workflow). Also removed-from by "Sales Funnel - Main Offer Purchased" (Remove from Workflow -> 5b02c552).
- Does: If has tag `one day launch - existing customer` -> empty branch/exit. Else: wait 3h, Replay 1; Friday 9am Replay 2; Saturday FAQ ("I messed up"); Sunday 12:45pm 48-hour warning; Monday 2pm 24hr warning; Tuesday 10am closedown #1; Tuesday 6pm closedown #2; Tuesday 9pm final email "sorry & thank you"; wait 6h; create opportunity "Didn't Buy" status lost; Goal = tag `one day launch - purchased offer` added.
- References: tag `one day launch - existing customer`, goal tag `one day launch - purchased offer`; pipeline One Day Launch stage "Didn't Buy"; 8 email templates; windows by weekday (Fri/Sun/Mon/Tue).
- Settings: re-entry OFF, stopOnResponse off.
- Findings:
  - [Broken] [High] "Email - Offer Closedown Tuesday #2" has a BLANK subject and uses the same template id (670412c342126a79930173ae) as "Tuesday #1" -> contacts get the same email twice, the second with no subject. Set a subject and create/assign a distinct template.
  - [Broken] [High] Final email "From Team Member" has from_name `Enter Team Member Name` (placeholder) -> replace with a real name/custom value.
  - [Broken] [High] The Goal "Purchased" listens for tag `one day launch - purchased offer`, which none of the 10 workflows read adds. The only mechanism that stops buyers is the "Sales Funnel - Main Offer Purchased" workflow removing contacts from this workflow. Confirm what adds `one day launch - purchased offer` (or change the goal to `sales funnel - offer purchased`); otherwise buyers keep getting closedown emails.
  - [Broken] [High] No trigger: if WF2's "Add to Workflow" is the only entry (confirmed for the 10 workflows read), WF3 never starts unless WF2 is published and reaches its last step. Contacts added manually/bulk are also possible.
  - [Conflict] [Medium] Timing is relative to when the contact is added (event end ~+2h15m) not to an event date: "Thursday 3pm" is only correct if WF2's event date is correct. Registrants who register late or after the event get the whole replay/closedown sequence from the moment they enter. The "closedown Tuesday midnight" text is hardcoded in subjects.
  - [Broken] [Medium] The Goal and the "Didn't Buy / lost" opportunity are at the very end, so the opportunity is created for everyone who finishes, including people who bought an upgrade (WF2b) or joined live.
  - [Improvement] [Medium] Existing-customer exit branch is empty; same hardcoded closedown wording in subjects.
  - [Improvement] [Low] Tag `one day launch - in closedown workflow` exists but is not added here. Windows are weekday-based and rely on the account timezone.
- If published: only runs for contacts pushed in by WF2; sends 8 emails over ~5 days then marks the opportunity lost.

## 2. Sales Call Funnel - Offer Purchased (a336) — draft, folder: [MM Marketing Plans] Sales Call Funnel (c98dbeb8)
- Trigger: Order Form Submission, funnel `[MM Marketing Plans] Sales Call Funnel` (uZg7VA4Utnwrj5e2n7MV), submission type = 2 (no page/product filter)
- Does: Grant membership offer (`dbf0b716-9227-4f0e-97ec-366641f2b14b`), add tag `call funnel - offer purchased`, internal notification (email, all users), create opportunity (pipeline Sales Call Funnel / stage Purchased / won, "<name> - Purchased"), send purchase confirmation email.
- References: funnel uZg7VA..., membership offer dbf0b716..., tag `call funnel - offer purchased`, pipeline "Sales Call Funnel", email template 670412c842126a537f0173b6, custom values sales_call_offer_name, sales_call_your_full_name.
- Settings: re-entry OFF, autoMarkAsRead false.
- Findings:
  - [Broken] [High] Custom values `sales_call_offer_name` (email subject "[INSIDE] Your ... (congrats!!!)") and `sales_call_your_full_name` (From name) are empty in this account -> purchasers get a blank offer name/from name; fill them.
  - [Broken] [Medium] Membership grant uses offer dbf0b716-9227-4f0e-97ec-366641f2b14b - the identical id is used in "Sales Funnel - Main Offer Purchased" and both Business Course copies, i.e. every funnel grants the same course. Likely a template default; confirm the correct offer per funnel (unverified whether the offer exists).
  - [Improvement] [Medium] Re-entry OFF: a second purchase by the same contact never runs this workflow (no second confirmation/notification).
  - [Improvement] [Low] All funnel steps in this funnel show `products: []`; no product filter, so any order form submission with type 2 in the funnel fires it.
  - [Improvement] [Low] No `Remove from Workflow` step to stop appointment/nurture workflows after purchase (the Sales Call Appointment Confirmation workflow was not read).
- If published: any order-form submission in the Sales Call funnel grants the course offer, tags, notifies all users, and sends a confirmation email with blank offer/sender names.

## Business Course Sales Funnel - Main Offer Purchased (bb92, copy 1) — draft, folder: [MM Marketing Plans] Product Sales Page For Existing Business (56f2945c)
- Trigger: Order Form Submission, funnel `[MM Marketing Plans] Product Sales Page For Existing Business` COuErQFLAO2U5aJVSr9N (domain attached, edited 2026-06-15), submission type = 2 (no page/product filter)
- Does: Grant membership offer dbf0b716..., Grant Group Access (group 66fc55a64a506ca752fe490b), add tag `business course funnel - offer purchased`, internal notification (all users), Remove from Workflow -> c0dfd98b (copy 1 of "1.Business Lead Magnet - Confirmation + Follow Up", folder 3e8bcd53), create opportunity (Business Course Sales pipeline JpTVMbHP8jI3BzwzaPpY / stage 8d6a941a / won), send confirmation email.
- References: funnel COuE...; membership offer dbf0b716; group 66fc55a6...; tag `business course funnel - offer purchased`; pipeline JpTVMbHP8jI3BzwzaPpY; email template 671a7583c735b22fa8bab79c; custom values business_sales_offer_name, business_sales_your_full_name (both filled).
- Settings: re-entry OFF, autoMarkAsRead false.
- Findings:
  - [Broken] [High] Step names still read "Course Grant offer -UPDATE THIS!", "Grant Group Access [Edit This!]", "Remove from Workflow - UPDATE THIS!" - template placeholders never finished; offer id dbf0b716 is shared with other funnels -> set the real offer/group.
  - [Duplicate/Conflict] [High] Duplicate of the copy 2 workflow (see below); both would fire for the same funnel if their triggers pointed at the same funnel. They currently point at two different funnels (this one at the live-looking funnel COuE...).
  - [Broken] [Medium] Sender email on the confirmation template comes from a different location's builder (template location R6sVpNW6lXZ0VQT8p0uz) - verify the template exists in this account and renders.
  - [Improvement] [Medium] Remove from Workflow only stops the Business Lead Magnet workflow copy 1; it does not remove from the call/appointment workflows.
  - [Improvement] [Low] Re-entry OFF; no stop for second purchases.
- If published: purchases via funnel COuE... grant the course + group, tag, notify, remove from the lead magnet nurture, create a won opportunity, send confirmation.

## Business Course Sales Funnel - Main Offer Purchased (e75e, copy 2) — draft, folder: [MM Marketing Plans] Product Sales Page For Existing Business (832f4101)
- Trigger: Order Form Submission, funnel `[MM Marketing Plans] Product Sales Page For Existing Business` 39ryYZDnkvAe1HtCaRsB (created 2026-05-18, no domain), submission type = 2
- Does: Same 7 steps as copy 1, but Remove from Workflow -> 23391c1c (copy 2 of "1.Business Lead Magnet - Confirmation + Follow Up", folder ce175884) and opportunity in pipeline bVkNtEwKM1YVZf1GUyQv / stage b03fec26 ("Business Course Sales"), resolved by read_workflow as pipeline "Business Course Sales".
- References: funnel 39ry...; membership offer dbf0b716 (checked same); the rest same names as copy 1 (not individually checked: group id, email template).
- Settings: re-entry OFF.
- Findings:
  - [Duplicate/Conflict] [High] Copy 1 vs copy 2 differences found: (a) trigger funnel COuE... vs 39ry... (two separate funnel copies with the same name); (b) Remove from Workflow target c0dfd98b vs 23391c1c (each lead magnet copy); (c) pipeline JpTVM... vs bVkNt... (two pipelines both named "Business Course Sales"); otherwise step names/order/tag/notification/email subject are identical. Keep one set and delete the other (the pair with the funnel that has the domain/recent edits, COuE..., looks like the live one); never publish both.
  - [Broken] [High] "UPDATE THIS!"/"Edit This!" placeholders on grant offer, group access and remove-from-workflow (see copy 1); shared offer id dbf0b716.
  - [Improvement] [Low] Same as copy 1.
- If published: same as copy 1 but for the second funnel copy.

## Sales Funnel - Main Offer Purchased (afa0) — draft, folder: [MM Marketing Plans] Sales Page Funnel (90f6038e)
- Trigger: Order Form Submission, funnel `[MM Marketing Plans] Sales Page Funnel` (WT20THVoofQFAlTkqYwb), submission type = 2
- Does: Grant membership offer dbf0b716..., add tag `sales funnel - offer purchased`, internal notification (all users), Remove from Workflow -> 5b02c552 (this is WF3 "3. One Day Launch - Replay & Closedown"), create opportunity (pipeline "Sales Funnel - Main Offer" / Purchased / won), send confirmation email (template 670412c303306950ec9f300b).
- References: funnel WT20...; offer dbf0b716; tag `sales funnel - offer purchased`; pipeline "Sales Funnel - Main Offer"; custom value sales_page_offer_name (empty).
- Settings: re-entry OFF, autoMarkAsRead false.
- Findings:
  - [Broken] [High] Custom value `sales_page_offer_name` is empty -> confirmation subject "[INSIDE] Your  (congrats!!!)".
  - [Conflict] [Medium] Remove from Workflow here points at ODL workflow 3 (Replay & Closedown), which is also the workflow whose Goal waits for a different tag `one day launch - purchased offer`. This works as the ODL stop only if funnel "Sales Page Funnel" is the One Day Launch offer funnel; the step is still named "UPDATE THIS!".
  - [Broken] [Medium] Step named "Remove from Workflow - UPDATE THIS!" and shared offer id dbf0b716.
  - [Improvement] [Low] Tag `sales funnel - offer purchased` is also added by the published "[MM Marketing Plans] Paid Community - Purchased" workflow (reference), so the tag does not identify this funnel uniquely.
- If published: a Sales Page Funnel order grants the shared course offer, tags, notifies, removes the contact from ODL workflow 3, creates a won opportunity and sends the confirmation.

## Recipe - Fast 5 Lite (d748) — draft, folder: none (no folder)
- Trigger: Facebook Lead Form Submitted - no filter (conditions empty: fires for every Facebook lead form on any connected page)
- Does: Sends "Thanks for claiming our offer" email + SMS asking if the contact has experienced the service; waits for a reply or 2 minutes; If replied: intent schedule-yes -> "Booking Link SMS"; otherwise -> "Survey Link SMS"; If no reply: Call Connect (rings assigned user/whisper), voicemail drop, wait 1 day, "Any questions" SMS.
- References: no tags, forms, calendars, templates by id; email body is inline text; Voicemail attachment `file_example_MP3_700KB.mp3` (Google storage upload, placeholder name).
- Settings: re-entry OFF, stopOnResponse off, timezone account, no time window.
- Findings:
  - [Broken] [High] Booking Link SMS says "Here's the link to book this service" but contains no link; Survey Link SMS says "complete this quick questionnaire:" with no link -> add a calendar/booking link and survey link.
  - [Broken] [High] Voicemail drop is a sample file (`file_example_MP3_700KB.mp3`) -> record/upload the real voicemail.
  - [Broken] [Medium] No Facebook page/form filter on the trigger -> every lead form fires it (and "claiming our offer" copy is generic) -> filter to the real form.
  - [Improvement] [Medium] Messages reference "this service"/"the promotion you claimed" (recipe wording) and the SMS sign-off uses `{{location.name}}` -> tailor copy to Zero Waste Strategies' offer.
  - [Improvement] [Medium] Call Connect rings the assigned user or the company phone (whisper "new lead..."); no assigned user/company number check, and SMS requires A2P/10DLC approval.
  - [Improvement] [Low] Positive/Negative If/Else None branches are empty dead ends (intent not detected). No tag/opportunity/internal notification added for either reply path; Call/voicemail path ends after one SMS.
- If published: every Facebook lead gets an immediate email+SMS and, depending on reply, link-less SMS follow-ups or a call + voicemail attempt.

---

## Trigger index

| Workflow | Trigger type | Exact filter value | Tags added/removed | Messages sent | Add/remove-from-workflow steps |
|---|---|---|---|---|---|
| 1.One Day Launch Invite (a0d9) | Contact Tag - Tag Added | `one day launch - start invite workflow` | Removes `one day launch - start invite workflow`; Goal on tag `one day launch - registered` | 7 emails (Announcement, Invite 2-7); none for existing customers | none |
| 2. One Day Launch Registered Confirmation & Reminders (a818) | Form Submitted | Form is `[MM Marketing Plans] One Day Launch - Sign Up Form` (Cck1hPSXsGLFdwuEgijZ) | Adds `one day launch - registered`; reads `one day launch - upgrade` | 8 emails (Reg Confirmation, Pre-Training 1-3, Upgrade Push, 3 Hour, 15 min, 15 min LATE) | Remove from Workflow: WF1 (3883598b); Add to Workflow: WF3 (5b02c552) |
| 2b. One Day Launch - Upgrade Confirmation (ab74) | Order Form Submission x2 | funnel KWhw0AING0rMhmkj2KwI (One Day Launch), submission type 2, page Izj3fnhh4KMfZMGAAzdn OR 8Kzplwd2jHR0Nk7R7fI7 (page ids not found in synced funnel) | Adds `one day launch - upgrade` | 1 email (Upgrade Confirmation) | none |
| 2c. One Day Launch - Joined Live Link (ad96) | Trigger Link Clicked | link sK8b7tkufTLy7SS3oF0w (One Day Launch - Join Live Room, redirect `#`) | none | none | none |
| 3. One Day Launch - Replay & Closedown (b36a) | none (0 triggers) | n/a - entered via Add to Workflow from WF2 | Reads `one day launch - existing customer`; Goal on `one day launch - purchased offer` | 8 emails (Replay 1-2, Sat FAQ, Sun, Mon, Tue #1, Tue #2 (blank subject), Final) | none (removed by Sales Funnel workflow) |
| 2. Sales Call Funnel - Offer Purchased (a336) | Order Form Submission | funnel uZg7VA4Utnwrj5e2n7MV (Sales Call Funnel), submission type 2 | Adds `call funnel - offer purchased` | Internal notification (email, all users); 1 email (Offer Purchase Confirmation) | none |
| Business Course Sales Funnel - Main Offer Purchased copy 1 (bb92) | Order Form Submission | funnel COuErQFLAO2U5aJVSr9N, submission type 2 | Adds `business course funnel - offer purchased` | Internal notification (all users); 1 email | Remove from Workflow: c0dfd98b (Business Lead Magnet copy 1) |
| Business Course Sales Funnel - Main Offer Purchased copy 2 (e75e) | Order Form Submission | funnel 39ryYZDnkvAe1HtCaRsB, submission type 2 | Adds `business course funnel - offer purchased` | Internal notification (all users); 1 email | Remove from Workflow: 23391c1c (Business Lead Magnet copy 2) |
| Sales Funnel - Main Offer Purchased (afa0) | Order Form Submission | funnel WT20THVoofQFAlTkqYwb (Sales Page Funnel), submission type 2 | Adds `sales funnel - offer purchased` | Internal notification (all users); 1 email | Remove from Workflow: 5b02c552 (ODL WF3 Replay & Closedown) |
| Recipe - Fast 5 Lite (d748) | Facebook Lead Form Submitted | no filter | none | email, SMS, SMS (booking/survey, no links), call + voicemail, follow-up SMS | none |
| (reference, not audited) [MM Marketing Plans] Paid Community - Purchased (c826, published) | Order Form Submission | funnel 6UbgXOysm9otG7mUVh1A, submission type 2 | Adds `sales funnel - offer purchased` | Internal notification; 1 email | Remove from Workflow (keep id 413df565, target unresolved) |

Conflict notes for the index: (1) `sales funnel - offer purchased` tag is added by both "Sales Funnel - Main Offer Purchased" and the published Paid Community workflow. (2) Both Business Course copies add the same tag and both send the same email, differing only in trigger funnel, remove target and pipeline; do not publish both. (3) ODL WF3 is entered only by WF2 and left only via WF3's own end or the Sales Funnel remove step; its goal tag is not added anywhere here. (4) The same membership offer id dbf0b716-9227-4f0e-97ec-366641f2b14b is granted by Sales Call, Sales Funnel and both Business Course workflows.
