# Client requests — Account Customizer & How-To Guide

_Newest at the top._

## R-004 · 2026-12-08 · Onboarding calendar widget on the final screen
- **Source:** Saleh, Slack DM to Abdullah, 8 Dec 2026 7:01 PM
- **Asked:** "We need to use/show MWA - Onboarding Calendar on the final screen" of the Customizer.
- **Link:** https://link.marketingwithapril.com/widget/bookings/book-an-onboarding-call-c72144c3-6f64-4d3c-93e7-fabb0ca271b2-d4d774cc-ea7e-48bd-ae7f-33ef9885d906
- **Notes:** this is a different calendar URL from the one in the 4 Dec handoff; use this one.
- **Status:** in progress

## R-003 · 2026-12-04 · Feedback from the demo call
- **Source:** call with April + Saleh, 4 Dec 2026 (notes in `../sources/VA-3969-handoff-2026-12-04.md` §5–6)
- **Asked:** wizard flow, Category/snapshot step with lock, book-onboarding-call step, required fields, "I need help" checkboxes + upsell email, new fields (vision, why, marketing setup, goals, interests, awards upload), every answer as a custom value, welcome video, logo purchase link.
- **Notes:** keep "Virtual Marketing Machine" branding; snapshot load is permanent and April accepts that.
- **Status:** done, merged to main 7 Dec (DEMO test with Saleh pending)

## R-002 · 2026-12-03 · Onboarding also lands in April's own sub-account
- **Source:** Saleh voice note, 3 Dec ("survey form inside agency sub-account")
- **Asked:** each Customizer submission also creates/updates a record in "Marketing with April" so April can track clients. Drive copy is for SOPs.
- **Status:** done (contact upsert + tag + 6 fields)

## R-002a · 2026-12-02 · PM feedback on first build
- **Source:** Saleh, SmartyPM
- **Asked:** no emojis; Customizer at the top of the sidebar; "more engaging" (covered by R-003).
- **Status:** done

## R-001 · 2026-11-29 · Build the onboarding form + Drive sync
- **Source:** SmartyPM VA-3969 interview (`../sources/VA-3969-transcript.md`), plus Agent CRM reference screenshots
- **Asked:** multi-step onboarding form in each client sub-account (build on DEMO first). Answers auto-fill the sub-account (business details, brand board, logo as sub-account + business-profile logo); needed fields get created. Everything also saved to April's Google Drive, one folder per client named exactly like the sub-account; folder exists → update, else create. Existing folders must map to existing sub-accounts.
- **Notes:** QA is compulsory, live test with Saleh covering all scenarios. Done before 20 Dec; launch in 2027.
- **Status:** core built and approved on DEMO; R-003 changes pending
