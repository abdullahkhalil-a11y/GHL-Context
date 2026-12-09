# Workflows
_Synced: 2026-12-09 14:40 UTC from location qhQNvBCiKqzD8ZYd9HdR (KHL subaccount 01a12d6d-7f04-72ab-a236-d63cb0654107)_

| Name | Status | Trigger(s) | Main actions | ID |
|---|---|---|---|---|
| JJ \| W 01 \| Lead – Cleaning Request Form | published | Form submitted | New lead intake from the request form | 01a12d6f-3546-77b8-b7a1-b3bb2da8d3b9 |
| JJ \| W 02 \| Lead – AI Intake | published | none (added by W17) | Tags residential/commercial, finds/creates opportunity, AI hot-lead check, SMS+email Paulo, SMS Andre, tasks | 01a12d6f-5510-71a3-b98a-95a65c1a190a |
| JJ \| W 04 \| Existing Customer - Inbound Concern | published | none (added by W17) | Reschedule/cancel or concern: SMS+email Paulo, task, customer SMS | 01a12d6f-517a-71be-b47e-5dc7db399b43 |
| JJ  \| W 05 \| Estimate – Visit Requested | published | Customer booked appt (JJ Estimate Visit) | Stage Visit Requested, customer SMS+email, SMS+email Paulo, task | 01a12d6f-2947-70b7-9d51-7f178d77ccb9 |
| JJ \| W 06 \| Estimate – Visit Confirmed + Reminders | published | Appointment status | Confirmation + reminders | 01a12d6f-578e-7549-8ceb-54540e388f67 |
| JJ \| W 07 \| Estimate – Visit Cancelled | published | Appointment status | Cancel handling | 01a12d6f-45e3-722e-b922-79f11db4307e |
| JJ \| W 08 \| Missed CallText-Back | published | Call status | Missed-call text back | 01a12d6f-4350-7529-b60d-3f0c0bd8c639 |
| JJ \| W 09 \| Leads – Stale Lead Alert | published | Opportunity decay x3 | Stale lead alert | 01a12d6f-2e38-770b-ac22-c4db0f13ec5f |
| JJ \| W 10 \|Quote Sent – Follow-Up | published | Stage changed | Quote follow-up | 01a12d6f-4b12-72d1-a053-146de03e5c9b |
| JJ \| W 11 \| Won – Add to Crew Schedule | published | Stage changed | Won → schedule | 01a12d6f-5a05-718f-9b6c-a9c540b2d514 |
| JJ \| W 12 \| Opportunity Lost | published | Opportunity status | Lost handling | 01a12d6f-5c96-744e-9236-301deb3726cc |
| JJ \| W 13 \| Billing – Payment Reminders | published | Invoice sent | Commercial: 1 overdue reminder + alert; residential: 3 SMS+emails, then SMS Andre+Paulo + task. Stops if payment-reported-pending | 01a12d6f-4ed6-738f-98b5-ccb28fb9765a |
| JJ \| W 14 \| Billing – Invoice Paid | published | Invoice paid | Removes payment-overdue + unpaid + payment-reported-pending; residential → send review request tag | 01a12d6f-2bcf-7301-8990-ae4b15ef047d |
| JJ \| W 15 \| Review Request | published | Tag added: job completed / send review request | Review request, 2 follow-up emails (skips negative feedback) | 01a12d6f-3d56-771b-aa3f-8bbb730a5f81 |
| JJ \| W 16 \| Negative Feedback Submitted | published | Form submitted | Negative feedback alert | 01a12d6f-3ab0-769f-9472-e37cea6fd05a |
| JJ \| W 17 \| Voice AI – Post-Call Router | published | none (Maya call-end workflow) | Wait 1 min, tag jj-voiceai, route by Call Reason → W04 / W02 / else SMS+email Paulo + customer SMS | 01a12d6f-5f18-748a-a2c2-21fdb585ae3c |
| JJ \| W 18 \| Billing – Payment Reported (verify) | published | Form submitted (Payment Report) | Verify reported payment | 01a1f94c-17be-7188-9662-372d4d8d408d |
| JJ \| W 19 \| Billing – Payment Verification Overdue | published | Tag added | Verification overdue alert | 01a1f94c-1bd2-7635-b84a-dd4d4c519f14 |
| JJ \| W 20 \| Client Announcement – Meet Maya (SMS) | **draft** | Tag added | Announce Maya to clients | 01a1f94c-1e34-71bd-b9de-6b0c93766f7e |
| JJ \| W 21 \| Client Text Request → Paulo (Maya SMS) | published | none (Maya – Clients text agent) | Note, tag client-request, SMS Paulo, task | 01a1f94c-2071-71b8-968b-948e38a660c9 |
| JJ \| W 22 \| Reply 0 → Opt-out (DND) | published | Customer reply | Opt-out on "0" | 01a1f94c-2276-743b-ac74-626cdf79a0e6 |
| JJ \| W 23 \| Billing – Residential Unpaid Reminders | published | Tag added: unpaid | 3 SMS 3 days apart (checks unpaid + not payment-reported-pending), then SMS+email Paulo + task | 01a22978-5635-7542-88af-803dce6db39d |
| JJ \| W 24 \| Billing – Marked Paid | published | Tag removed: unpaid | Remove payment-reported-pending, add note | 01a22978-6265-7661-bc1f-dedb8ea0bd43 |
