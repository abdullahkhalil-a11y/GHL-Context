# Open questions — Royal Review

_Answer inline, then fix the matching `(?)` lines in the files and delete the question._

1. What's the agency owner's name (our client), for the contacts tables?
   - **Answer:** **Confirmed 9 Dec** ("this is Brent", VA-4035). Puppers owner is Stephen. Earlier note: very likely **Brent Winterton** (agency/HomeFlow owner). He recorded the 26 Nov EasyWP Loom, in which he says he made the temporary site for a client whose site was shut down suddenly; that's Puppers. Confirm.
2. Do The Poop Fairies and Puppers Scoop Squad each have their own Royal Review sub-account? If so, what are their location IDs?
   - **Answer:** Partly (SmartyPM task metadata, 8 Dec): Puppers Scoop Squad = locationId `5dC6NKkVPbTetErtl5Q2`; HomeFlow Suite = `wU0QPFEzdTl7CpndxylS`; agency code 50091775077288. Poop Fairies' sub-account still unknown (her new task will show it).
3. Which sub-account actually holds "HomeFlow: New Website/Webhook Lead Created": HomeFlow Assistant (Development), where it was found on 25 Nov, or HomeFlow Suite, where the 30 Nov test contact showed up? Should HomeFlow Assistant (Development) get its own folder?
   - **Answer:** Partly: our 30 Nov chat message to the client says the Lead Sender feeds the HomeFlow Suite "New Webhook Lead Created" workflow and the contact was created in HomeFlow Suite. Still verify in GHL.
4. What exact payload keys does that workflow expect for name and email?
   - **Answer:** 
5. Which GHL contact fields store number of dogs and clean-up frequency? Is there any pipeline, stage or calendar after the "new lead (via homeflow)" tag?
   - **Answer:** 
6. What are the exact names of the online-quote custom fields (line items, total cost, "Send Web Quote", price per number of dogs)?
   - **Answer:** 
7. When someone signs up through a Sweep & Go form, do the S&G snapshot workflows push them into the scooper's GHL sub-account?
   - **Answer:** 
8. Who owns the support@homeflowsuite.com inbox, and can you read it (for example, the forwarded S&G email)?
   - **Answer:** HomeFlow (Brent) owns it; it's shared by everyone working on HomeFlow clients. Login given 9 Dec in VA-3857, stored in CREDENTIALS.md. Use it for S&G plugin downloads and licence emails; ignore mail we didn't request.
9. Who is Brent, mentioned by the Puppers owner?
   - **Answer:** Brent Winterton = the agency owner (see Q1). In VA-4035 the person posting as "Client" is the **Puppers owner**: their family photos, their dog Gristle, their S&G email, and "Brent asked that I add support@...". Brent passed them the task number on 3 Dec.
10. Is <name>-265b37.ingress-<region>.ewp.live a real naming pattern for EasyWP demos, or just how these two came out?
   - **Answer:** 
11. Did you send the client the playbook PDF, kit zip and message? Did HomeFlow-Website-Kit.zip actually save to Downloads?
   - **Answer:** Yes for the client message: playbook PDF + HomeFlow-Website-Kit.zip were posted in VA-3857 on 8 Dec 9:08 PM. (Downloads copy not checked.)
12. Were the GHL test contact "Webhook Test" and the PF demo's test form entries deleted?
   - **Answer:** 
13. Are the VA-3857 hours logged in SmartyPM?
   - **Answer:** Yes, sessions are logged. VA-3857 shows 10h 21m total vs Est. 5 h (delivery estimate 5.5-12 h, shown as Paused). VA-4035: est. 9 h (8.5-15 h); ~2.5 h logged by 8 Dec.
14. When and where did the client say not to buy anything for the website forms?
   - **Answer:** Not found in the chat. The client never said it; on 27 Nov Abdullah said "no need to purchase anything right now", and on 30 Nov the client said they'd buy their own Fluent Forms Pro. Treat "don't buy" as our choice, not a client rule.
15. Has the client sent the new task number for The Poop Fairies' full build?
   - **Answer:** 
16. On the PF demo, where should the Lead Sender webhook point now: the HomeFlow workflow (the test setup) or her own sub-account?
   - **Answer:** 
17. Has The Poop Fairies picked the original Home or Version 2? Have her original photos arrived? Is her real domain known?
   - **Answer:** 
18. Puppers: what's their Sweep & Go register page URL? Was our developer email added to Puppers' own S&G account? Which site does the S&G "update plugins" email name?
   - **Answer:** Partly: the Puppers owner added support@homeflowsuite.com as Staff (Developer) in **their own** S&G account on 8 Dec, so the Puppers location can now be connected. The S&G "update plugins" email went to the Puppers owner, so it most likely refers to plugins on the live puppersscoopsquad.com (Brent's site; we have no login). Register URL still unknown. **9 Dec:** Brent says only update the new demo site; the old live site is going away and likely doesn't use the plugin. The forwarded email is now readable in the support@ inbox.
19. Puppers: which other towns get city pages, and was the 4 Dec reply (photos, Southport, towns, tag) sent?
   - **Answer:** The 4 Dec reply WAS sent (VA-4035, 10:04 PM: photos, Southport, town list question, Google tag). Towns named 9 Dec: Southport, Boiling Spring Lakes, Leland, Oak Island.
20. Puppers domain: does the client buy it through GHL, as the task transcript says, or elsewhere and then connect it to EasyWP?
   - **Answer:** 
