# VA-4152 build log (Zero Waste Strategies, GHL 9jCWKHsj5maewYwFRxXy)

Built 2026-12-11 via KHL. Only NEW items created. Nothing existing was edited, deleted, moved or published. All workflows are DRAFT.

## Email templates (pushed; KHL asset id / GHL id)
| Name | KHL id | GHL id |
|---|---|---|
| ZWS Drip 1 - Your Resource Guide is here | 01a26604-1a52-72ca-a5ed-c7063d1b8b66 | 6b1c2a002f3354cb0fa5f82f |
| ZWS Drip 2 - Did you get a chance to look? | 01a26604-989e-70fa-a17e-4b6312668ede | 6b1c2a229996b61c1190d4b4 |
| ZWS Drip 3 - The mistake I see most often | 01a26604-9ba0-76ff-8646-3d1052176c7c | 6b1c2a23324558ba05c663d9 |
| ZWS Drip 4 - Want to go further than the guide? | 01a26604-9e8d-75ab-893d-378dbd5e951f | 6b1c2a24771f680fcb5c31cc |
| ZWS Drip 5 - I'm not sure where to start | 01a26604-a17d-700e-bd0b-1205eded6dd2 | 6b1c2a2408ffeae59d796486 |
| ZWS Drip 6 - Should I close your file? | 01a26604-a46b-729c-9b80-68d4868a27ef | 6b1c2a255aa7fa06cc03bcce |

- Bodies are simple HTML, preview text set, {{contact.first_name}} kept, internal [site] markers removed.
- Subject lines are set in the workflow email steps (the template update tool has no subject field). Template name in Drip 5 drops the quotes; the workflow subject keeps them.
- [BOOKING_LINK] replaced with https://api.leadconnectorhq.com/widget/booking/ehMolYDYiQwbCfWAgGDJ (standard widget URL built from the active "Free Consultation Call" calendar id ehMolYDYiQwbCfWAgGDJ; not tested in a browser).
- PLACEHOLDERS LEFT: [DOWNLOAD_LINK] (Emails 1, 2, 5) and [COURSE_NAME] (Email 4). Email 4 also still says "six months" (unconfirmed by client).
- No unsubscribe/footer block was added to the HTML; add the standard footer in the GHL email builder if wanted.

## Form
- ZWS - Resource Guide Sign Up: KHL 01a26605-605b-7644-958e-25be126c3e5f, GHL mDU6l7nbYCpE0Z93yEKD. First Name (required), Email (required), button "Send Me the Guide", thank-you message. Not embedded anywhere. Minimal styling (no theme CSS), so review look in the form builder.

## Pipeline
- Course Enrollment: KHL 01a26605-4b82-7099-a93c-a19c672f17d1, GHL b8wzfxsw1SfH83HoD4N8. Stages: New Lead, Engaged, Call Booked, Enrolled, Not Now.

## Tags created
zws - resource guide optin, zws - drip finished, zws - call booked, zws - enrolled.

## Workflows (all DRAFT, no folder)
| Name | KHL id | Status |
|---|---|---|
| ZWS - Lead Gen Drip | 01a26606-074c-7272-9f26-12e23b9e49dc | draft |
| ZWS - Call Booked | 01a26606-80c2-74f8-bde9-79cda43f104d | draft |
| ZWS - Enrolled (manual) | 01a26606-540b-742c-9e20-9f3c7abaaa67 | draft |

- Drip: trigger Form Submitted = new form; tag, create opportunity (New Lead), Drip 1, wait 3d, Drip 2, 4d, Drip 3, 3d, Drip 4, 4d, Drip 5, 7d, Drip 6, 3d, find opportunity then move to Not Now, tag "zws - drip finished".
- Call Booked: trigger Customer Booked Appointment in calendar ehMolYDYiQwbCfWAgGDJ (the ACTIVE Free Consultation Call; two inactive duplicates exist and were NOT used; KHL initially resolved the wrong duplicate and the trigger was corrected before push). Steps: tag "zws - call booked", Remove from "ZWS - Lead Gen Drip" (this is what stops the drip), find opportunity then Call Booked, else create at Call Booked.
- Enrolled (manual): trigger stage changed to Enrolled in Course Enrollment; tag "zws - enrolled", Remove from "ZWS - Lead Gen Drip".

## Skipped / limitations
- No workflow folder: KHL cannot create folders. Workflows are at top level.
- Goal event: KHL has no goal step shape (no examples in workspace). Replaced by "Remove from workflow" actions in Call Booked and Enrolled, which exit the contact from the drip. Re-entry setting ("allow re-entry" off) not exposed in KHL; set in GHL Settings if desired (GHL default is no re-entry).
- Opportunity source "Resource Guide" not set: createOpportunity in KHL has no source field (source left blank).
- Workflow C "ZWS - Engaged" SKIPPED: no clean email-click trigger scoped to one workflow could be built (KHL only has an unscoped email-event example, and filter fields for click/workflow are unknown). Build manually in GHL: Email Events (Clicked) filtered to the drip workflow, then update opportunity to Engaged.
- Workflows are unpublished; the form trigger and booking trigger will not fire until published.
- Duplicate form-submission trigger caveat: the drip's "Create Opportunity" cannot be followed by updates without Find Opportunity (handled with Find at the end).
