# Top-of-funnel inventory: Zero Waste Strategies (INTERNAL)

Read-only, from KHL synced copies (last sync 10 Dec 2026). MM names appear here only to mark them EXCLUDED. Do not copy into client deliverables.

## Pipelines (11 in account, no pipeline folders exist, so MM origin cannot be confirmed by folder)
All 11 have stage sets identical to Mastermind's pre-made funnel pipelines and many are duplicated in pairs. None is clearly "hers" by name or stages. Treat as template-origin (unverified). The user says she built several herself; we cannot tell which from synced data (no created-by info checked).

| Pipeline | Stages | Stage names |
|---|---|---|
| Business Course Sales (x2) | 3 | Lead, Abandoned Cart, Purchased |
| Business Sales Call Funnel (x2) | 7 | Lead, Booked Appointment, Sales Call, Didn't Show, Follow Up After Call, Didn't Buy, Purchased |
| Sales Call Funnel | 7 | same as above |
| Free Community (x2) | 2 | New Member, Upgraded to Paid Community |
| Paid Community (x2) | 2 | New Lead, Paid Member |
| One Day Launch | 6 | Registered, Upgrade, Joined Live (Clicked Link), Main Offer - Abandoned Cart, Didn't Buy, Main Offer Purchased |
| Sales Funnel - Main Offer | 3 | Lead, Abandoned Cart, Purchased |

Overlap: 5 pipelines all start with "Lead"/"New Lead" for the same person; 3 have the same 7-stage call structure. None has a "nurture/engaged" stage.

## Forms (12)
Non-MM-named: Newsletter Optin (4 fields, email required, shows message, no autoresponder, no opportunity setting; triggers live workflow "Newsletter Email"), Registration (2 fields, no submit action), Course Creator Registration - Test Opt In (3 fields), Free Community Opt-in Form (x2), test, Form 8 / Form 9 (empty).
EXCLUDED (MM): [MM] Business Lead Magnet - Sign Up Form (x2), [MM] Lead Magnet - Sign Up Form (id LZdBXKB6BjH0ydWSEWRU, 2 fields first name + email, button reads "Click Here To Download Your {{custom_values.lead_magnet_title}} In Seconds", opportunitySettings null), [MM] One Day Launch - Sign Up Form.
No form has opportunity creation configured (checked the two lead forms: opportunitySettings null).

## Surveys: none.

## Funnels / websites
Non-MM-named funnels: **Lead Magnet** (custom domain set; step 1 "Signup" /resource-guide, step 2 "Confirmation" /confirmation-4505), **Newsletter Optin** (1 page, /newsletter), **Sales Pages** (2 pages, /main-order-page-2815). Websites: Website Homepage - Option 1/2/3.
EXCLUDED (MM): 14 funnels named "[MM Marketing Plans] ..." (Free Community, Lead Magnet 1/2/3, Lead Magnet for Existing Business, One Day Launch, Paid Community, Product Sales Page, Sales Call Funnel, Sales Page Funnel).

## Calendars (3, all named "Free Consultation Call", 30 min)
- ...1d5e (event type) ACTIVE: the only active booking calendar. Non-MM name. Good "next step" target.
- ...1a88 and ...1bb5 (round robin) inactive, 0 team members.
Appointment-triggered workflows that exist (Sales Call / Business Call confirmations) are all draft and live in MM folders (excluded).

## Email templates (72)
Non-MM, unfoldered (9): Newsletter Welcome, Monthly Zero Waste Business Newsletter 2/26, Monthly ... Newsletter (clone)-Template, Monthly ... resend-unopened-Template, Group Greeting New Template, Default - Abandoned Cart, Default - Invoice received, Default - Order Fulfillment Template, Default - Order Template.
EXCLUDED (MM): 63, all in "[MM Marketing Plans] ..." folders (Lead Magnet, Business Lead Magnet, One Day Launch, Sales Call, Paid/Free Community, Offer Purchased). Note they include a ready-made lead magnet follow-up set (immediate, next day, +3, +7, +10, +12 days) but those are excluded from client work.
No drip-style template written by her exists.

## Workflows touching the funnel (29 total)
- Non-MM, live: **Newsletter Email** fires on form Newsletter Optin (9tqQyW2DKcD1a4KTtf8A); 1 email step; allowMultiple true; no tag, no opportunity, no wait.
- Non-MM, draft: Recipe - Email Drip Sequence (31 steps, 7 emails, trigger Form Submitted with no form chosen, placeholder content), Recipe - Fast 5 Lite, 5 empty New Workflow drafts.
- EXCLUDED but important context: published MM-folder workflow "1.Lead Magnet - Resource Guide Sign Up Confirmation Only" fires on the [MM] Lead Magnet - Sign Up Form (LZdBX...): adds tag "lead magnet - optin", internal notification "{{contact.name}} opted in to download your {{custom_values.lead_magnet_type}}", sends one confirmation/download email. No follow-up, no opportunity. Also published: 3.Lead Magnet - Checklist confirmation. Draft MM follow-up workflows exist (excluded).

## Likely lead-gen form / page / lead magnet
- **Page:** funnel "Lead Magnet", step "Signup" at /lead-magnet/resource-guide on her custom domain (confidence: high that this is the "lead generation page"; it is the only non-MM-named opt-in with a "resource guide / download" purpose).
- **Form:** most likely the form embedded on that page is the "[MM] Lead Magnet - Sign Up Form" (LZdBXKB6BjH0ydWSEWRU) because the live "Resource Guide" workflow triggers on it and the form button says "Download Your ..." (confidence: medium; I did not open the page's element list to confirm the embedded form id). Fallback candidate: Newsletter Optin form (confidence: low as the download, high as an existing non-MM live opt-in).
- **Lead magnet:** a "Resource Guide" (name from workflow/URL; actual file/title lives in custom values lead_magnet_title / lead_magnet_type, not read). Confidence: medium. Confirm with Stacy what the download is and whether the file is attached or linked.
- Non-MM workflow firing on it: none. The only workflow firing on it is an excluded MM-folder one. The non-MM live workflow (Newsletter Email) fires on Newsletter Optin only.

## Gaps verified
1. Lead page/form has only a one-email confirmation workflow (sits in an MM folder), no drip, no stop condition.
2. No opportunity created by either lead form or the live workflows.
3. Pipelines: 11, with duplicates and 5 overlapping "Lead" first stages; none designed for top-of-funnel nurture to course enrollment.
4. Only one active booking calendar; no workflow is published on booking (all appointment workflows draft, MM folders).
5. Drip shell "Recipe - Email Drip Sequence" has no form selected and placeholder content; reusable as shell only after trigger set and content written.
6. No non-MM email templates for a lead magnet follow-up.
