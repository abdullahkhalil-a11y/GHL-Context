# VA-3844: Reply to the client's round 3 message (4 Dec 2026, short version)

## Draft message to the client

> Hi there,
>
> Thank you for the agreement package and your notes. Everything stays in Draft and switched off for real leads until you give final approval.
>
> **Included in this project**
>
> 1. **Cancellation policy and 90-Day Progress Guarantee:** once your lawyer has approved the final wording, please send it over and we'll add it to the AI's knowledge base as written. The AI will explain it as a refund condition, never as a promise of results. Until then, the AI keeps sending cancellation and refund questions to you.
> 2. **Human handoff outside working hours:** we'll adjust the AI so it doesn't promise an immediate reply. It will acknowledge the request, let them know someone will follow up, and offer the consultation link so they can pick a time.
> 3. **Enrollment:** when someone is ready, the AI sends the enrollment link directly, without steering them to a consultation. When someone declines or asks for space, it closes politely instead of pushing.
> 4. **Founder story:** no changes, as you confirmed.
> 5. **DNS records:** the records go on the subdomain reply.2ndchancecs.com only and don't affect your website. We're confirming the exact values with the email provider and will send you the complete list (type, name, value and purpose) shortly.
> 6. **Live walkthrough:** we'll test the items on your list that are part of this project: handoffs and notifications, requested follow-up times, payday and "think about it" follow-ups, campaign pause and resume, exclusions, email replies pausing the campaign, enrollment stopping sales messages and starting onboarding, onboarding reminders stopping, existing clients, STOP/DND, and cancellation requests being escalated. Book a time here: https://lclink.co/widget/bookings/projects-team-strategy-call
>
> **Not included in this project.** Please open a new task for these so they can be scoped properly:
>
> - AI replies by email, with shared SMS and email context
> - Setup for your new sales consultant (assignments, notifications, availability)
> - State eligibility screening and Credit Repair Cloud document and disclosure requirements
> - Payment reminder and declined-payment automations
>
> One more thing we noticed: your main domain doesn't appear to have email receiving set up, so messages to info@2ndchancecs.com may not be delivered. Since your agreement tells customers to cancel by emailing that address, please check with your email provider that it's working.
>
> Thank you!

---

## For Abdullah: in or out of scope (based on the VA-3844 scope / pre-work)

| Client item | In/Out | Why |
|---|---|---|
| 1. Guarantee and cancellation in the AI | **In** (after her lawyer approves) | Scope says the AI uses "approved content". The text is drafted, not applied: `KB draft - guarantee and cancellation (not applied).md` |
| 2. AI email replies | **Out** | Scope is an AI chat agent with SMS signup help. Shared email/SMS context is new work. You weren't sure it's possible. |
| 3. DNS records | **In** (we give the records; she adds them) | Needed for email replies to pause the campaign, which is in scope. We still need the DKIM value from CRC/GHL support (GHL doesn't show it). |
| 4. After-hours handoff wording | **In** | Scope includes a "human fallback". |
| 4. Sales consultant setup | **Out** | New staff and assignments weren't in scope, and she said "separately". |
| 5. Buying signals and polite declines | **In** | Prompt tuning |
| 6. Founder story | **In** | No change needed |
| 7. Walkthrough items | **In** | Scope ends with a live review |
| 7. State eligibility screening, CRC documents and disclosures | **Out** | Scope: "Creation of new CRC legal documents is not assumed." These live in Credit Repair Cloud. |
| 8. Billing automations | **Out** | Not in scope; her merchant account isn't approved yet |

Items 1, 2 and 3 in the "included" list mean prompt and knowledge-base changes later. Nothing has been changed yet, as you asked.
