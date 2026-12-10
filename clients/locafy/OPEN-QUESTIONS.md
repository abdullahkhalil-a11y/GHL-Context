# Open questions — Locafy

_Answer inline, then fix the matching `(?)` lines in the files and delete the question._

1. Has Abdullah sent the 4 Dec client update (redirect URIs, Ads OAuth client, logo, staff) and has Locafy replied?
   - **Answer:** Partly. By 8 Dec Locafy had registered `/api/google/callback` on both OAuth clients (only that path), so the code now routes Ads through it. Logo and staff list (?).
2. Have the Google Ads OAuth client ID/secret (second Cloud project) been received and put in `.env.local` + Vercel?
   - **Answer:** 
3. Has someone at Locafy done the one-time **Connect Google** and **Connect Google Ads** sign-ins with reporting@locafy.com, and mapped sub-accounts to assets in `/admin`?
   - **Answer:** 
4. Is the Google Ads developer token at **Basic** (production) access, or test-only?
   - **Answer:** 
5. Have `supabase/apply-20261205-all.sql` and `supabase/apply-20261208-staff.sql` been run on the Supabase project, and has the Marketplace app been **reinstalled** with the new scopes (`users.readonly`, `oauth.*`)?
   - **Answer:** 
6. Is the HighLevel **Custom Page** ("Reports") configured in the Marketplace app and pointing at the Vercel URL? Tested inside a sub-account?
   - **Answer:** 
7. Are all `.env.local` values set on **Vercel** (Supabase secret, TOKEN_ENCRYPTION_KEY, OAUTH_STATE_SECRET, CRON_SECRET, GHL_*, GOOGLE_*, GOOGLE_ADS_*) with redirect URIs pointing at the Vercel URL?
   - **Answer:** 
8. Custom SMTP sender (e.g. Resend) for Supabase Auth emails: who sets it up, and on which sending domain?
   - **Answer:** 
9. Who owns GitHub / Vercel / Supabase long-term: transfer to Locafy, or stay with us? (Asked 17 Nov, no answer recorded.)
   - **Answer:** 
10. Full client spec: the copy ends mid-section 5.3 ("Password reco…"). Has the full version been received?
    - **Answer:** 
11. Mobile apps (PWA + Capacitor iOS/Android) are in Scope v1. Still wanted, and in which launch phase?
    - **Answer:** 
12. "Lead" definition for the headline number: new contact or new opportunity? (Built: both shown separately.)
    - **Answer:** 
13. Hours: original estimate 10–18 h was for the much smaller AI Studio idea. Has the gap been raised with Umer?
    - **Answer:** 
14. DNS: who adds the `dashboard.locafy.com` record, and when?
    - **Answer:** 
