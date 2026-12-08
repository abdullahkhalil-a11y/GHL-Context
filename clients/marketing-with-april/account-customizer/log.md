# Work log — Account Customizer & How-To Guide

_Newest at the top. One entry per work session. 3–6 lines max._

## 2026-12-08 · Abdullah + Claude · end-to-end test
- **Did:** Abdullah created test sub-account "Test" (`RnHDyNb8rxURrNn8Zu6c`) and ran the full wizard. Fixed the country 422, auto https:// for links, E.164 phone, readable errors (f4057f6). Checked: contact + tags + summary, Drive doc, materials load, category lock, Business Profile. All passed.
- **Changed in account:** new sub-account "Test"; a category snapshot loaded into it.
- **Left open:** Saleh's `customizer-submitted` workflow email, install on All sub-accounts + How-To link to All, sidebar script, April's content, Drive switch, final QA.

## 2026-12-08 · Claude · R-004
- **Did:** Embedded the MWA - Onboarding Calendar widget on the wizard's final screen; default calendar URL in `src/lib/config.ts` now points to it. Merged and pushed to main (4402762).
- **Changed in account:** nothing.
- **Left open:** DEMO test with Saleh; check `NEXT_PUBLIC_ONBOARDING_CALL_URL` isn't set to the old link in Vercel.

## 2026-12-08 · Claude · sync
- **Did:** Updated the pack from the repo (`git log` main) and the Claude project: R-003 done, 52 categories, R-004 logged, new calendar URL.
- **Changed in account:** nothing.
- **Left open:** R-004 build, DEMO test with Saleh.

## 2026-12-07 · Abdullah + Claude · R-003
- **Did:** Built and merged to main: wizard + category snapshot load + help signals; Saleh's form tweaks; 52 categories with searchable combobox; sidebar order snippet.

## 2026-12-08 · Claude · setup
- **Did:** Created this context pack from the Claude project (VA-3969 handoff, transcript, project notes).
- **Changed in account:** nothing.
- **Left open:** DEMO location ID, inventory sync, everything in status.md "To do".

## 2026-12-04 · Abdullah · R-001
- **Did:** Demoed to April + Saleh on DEMO; approved. Collected R-003 feedback.

## 2026-12-03 · Abdullah + Claude · R-002
- **Did:** Drive connected (test folder) and verified; agency contact sync built and verified; added contacts scopes, app reinstalled on DEMO + Marketing with April.

## 2026-12-02 · Abdullah + Claude · R-001
- **Did:** Marketplace app, Supabase, Vercel deploy, custom page + SSO, sidebar pin JS, How-To menu link (DEMO), GCP test project.
