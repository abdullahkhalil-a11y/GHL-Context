# Open questions — Marketing with April

_Answer inline, then fix the matching `(?)` lines in the files and delete the question._

1. Can GHL API v2 apply a snapshot to an **existing** sub-account? (Decides the Category step.)
   - **Answer:** Yes. `PUT /locations/:id { snapshot }` worked in the 8 Dec end-to-end test on sub-account "Test".
2. Snapshot IDs for the 10 categories in AGENCY.md, and should any "green check" snapshots be added?
   - **Answer:** Done 7 Dec: 52 categories by ID in `src/lib/categories.ts`.
3. DEMO sub-account location ID?
   - **Answer:** 
4. Logo purchase page URL ("Don't have a logo? Get one here")?
   - **Answer:** 
5. Welcome video URL (April records it)?
   - **Answer:** 
6. Do April's existing forms "MWA Client Onboarding" / "Client Onboarding Form" overlap with the Customizer? Retire them?
   - **Answer:** 
7. Who takes onboarding calls (currently all go to April)?
   - **Answer:** 
8. Upsell summary email: send via GHL Conversations API from her sub-account, or tag → workflow built by Saleh?
   - **Answer:** Tag `customizer-submitted` → Saleh's workflow (he still has to confirm it sends).
9. Does the app install popup offer an "all future sub-accounts" option?
   - **Answer:** 
10. Does April use SaaS plans? If so, the app and the How-To link must be added to each plan.
   - **Answer:** 
