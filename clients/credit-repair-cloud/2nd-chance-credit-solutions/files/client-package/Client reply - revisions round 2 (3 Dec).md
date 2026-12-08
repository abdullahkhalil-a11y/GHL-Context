# VA-3844: Reply to the client's review (3 Dec 2026)

## Part A – Draft message to the client

> Hi there,
>
> Thank you for the detailed review and for testing so thoroughly. Here's what I've changed and where each item stands. The AI is still switched **off** for real leads and will stay that way until you've tested and given final approval.
>
> **Updated in the AI (ready for you to test in the test chat now)**
>
> 1. **Salesmanship and stages.** The AI now works through the stages you listed: discover the customer's goal, build trust, build value tied to that goal, handle concerns, recognize buying signals, then enroll or set a follow-up. It's told to use what the customer already said, and every reply must end with a question or a clear next step.
> 2. **Objections.** It now handles these itself, building value first, without defaulting to a consultation: too expensive, another company is cheaper, "I can dispute it myself", a bad experience with another company, "is this legit?", "I need to think about it", and "you're new with no reviews". For "dispute it myself", it respects their right, explains what professional help adds, and no longer ends by asking if they'd rather do it themselves. For "think about it", it first asks if there's a concern it can clear up, then offers a low-pressure follow-up.
> 3. **Consultations.** These are now offered only if the customer asks to talk to someone, or still has doubts after the AI has addressed the concern. A request for a person is handed to you immediately.
> 4. **Repetition.** The full pricing is given once and then only referred to briefly. "Inaccurate, incomplete or unverifiable" is used at most once per conversation, when it's relevant.
> 5. **Founder story.** The AI now uses your automotive sales background, especially with customers who were denied car financing, along with our mission and our experienced dispute specialists. For "you're new / no reviews", it's honest that we're a new company and explains how we earn trust through transparency. It only uses the approved facts in the knowledge base: no testimonials, years, numbers or credentials. If there's more you'd like it to say about your background, send it over and I'll add it word for word.
> 6. **Billing terms.** The AI is now explicitly forbidden from saying "upfront", "deposit" or "first payment". It always uses: $200 one-time First Work Fee, $100 Monthly Service Fee, required Credit Hero Score monitoring billed separately at $1 for initial access and $27.99/month after 7 days, and $127.99 total ongoing monthly cost. It makes no assumptions about when anything is charged. I also removed the one knowledge-base answer that used the word "upfront".
> 7. **Cancellation and refunds.** Any question about cancelling, cancellation rights, refunds or cancelling monitoring now goes straight to you, with no invented terms, no delay and no attempt to change their mind. When your legally reviewed policies are final, send them to me and I'll add them to the knowledge base.
> 8. **Follow-up time.** When a customer gives a day and a time (e.g. "Friday at 5 PM"), the AI now confirms both. If they give only a day, it asks what time works best.
> 9. **Payday / "think about it".** In the original package, these two scenarios stayed polite and low-pressure, but the reply in the chat did not offer a check-back. The automatic follow-up action still checked back on its own. The instructions now require the AI to offer and confirm a check-back in its reply. Please include these two in your test chat. I'll also confirm them during the live SMS test.
>
> **How it works live (the test chat can't show these)**
>
> 10. **Human handoff.** In the test chat, the AI keeps replying after a handoff, which is the limit you noticed. In live SMS, a handoff assigns the conversation to you, creates a task on the contact, adds the "human handover" tag (which sends you an alert), and puts the AI to sleep for that contact. We'll demonstrate all of this in the live SMS test, including that the campaign stays paused and you can take over without the AI interfering. When your sales consultant is hired, we can route handoffs and consultation notifications to them instead.
> 11. **Scheduled follow-ups.** The AI's follow-up feature schedules the check-back for the time the customer asked for. We'll confirm the exact timing in the live SMS test.
> 12. **Campaign emails.** At the moment, replies to campaign emails can't reach the system yet, because the email domain's mail (MX) records still need to be added. Once they're added, an email reply stops the 14-day campaign for that contact and appears in Conversations, and you get an alert to reply personally. The AI handles SMS. If you'd prefer, the AI can also reply to emails; just let me know.
> 13. **72-hour campaign resume.** The pause when the AI takes over is in place. The 72-hour resume from the next unsent message, with the follow-up-requested, consultation, handoff, enrollment, client and opt-out exclusions, is still being completed with our automation team. I'll confirm it and show it to you in the live test before asking for approval. I won't mark it as done until you've seen it work.
> 14. **End-to-end checks.** Before launch we'll walk through every item on your list with a test contact: campaign pause and resume, requested follow-ups not clashing with the campaign, exclusions for consultations, handoffs, enrollments and opt-outs, email replies, enrollment in Credit Repair Cloud stopping sales messages and starting onboarding, onboarding reminders stopping when onboarding is complete, existing clients not treated as prospects, and STOP/DND being respected.
>
> **Controlled SMS test.** I'll set the AI to reply by text only to your own phone number, so no real leads are affected. Can you send me a couple of times that work for you?
>
> **Sales consultant.** Noted. We'll set up their notifications, assignments and handoffs separately once they're hired.
>
> Thank you!

---

## Part B – For Abdullah: decide or chase before sending

**1. Handoff settings (found in Sales Bot v2, not changed).** These conflict with the client's "AI stops, human takes over" requirement:
- *Human Handover → Reactivate bot after* is **8 hours**: the AI starts replying again 8 h after a handoff. **Recommend:** turn reactivation off (the AI stays asleep until someone turns it back on), or set it to match the campaign resume rule.
- *Sleep when I send a manual message* is ON, but it reactivates after **1 hour**. If Neil replies by hand, the AI can jump back in an hour later. **Recommend** a longer time, e.g. 72 hours.
- *Max messages per conversation* = **15**. A longer sales chat could get cut off. **Recommend** raising it to 30–40.
- The handover alert ("Human Help Alert") and the other alerts are still **Draft**, so Neil gets no alert until go-live (or until they're published for the live test).

**2. Hamza (needed before the client's end-to-end demo):** the 72h resume (not built), a trigger or entry into the 14-Day sequence (none yet), skipping `followup_requested`, keeping the campaign paused after a handoff, and the Day 0 double text with Lead Intake.

**3. Email replies:** add MX records for reply.2ndchancecs.com (mxa.mailgun.org / mxb.mailgun.org), via whoever manages the domain DNS. Also confirm whether the AI or a person should handle email replies (the draft says a person, with the AI as an option).

**4. Live SMS test plan:** two bots can't both answer the same SMS channel. Options: give v2 the SMS channel limited to the tag `ai-test` on the client's contact, and make sure the old General Support Bot excludes that tag. The relevant alert and pause workflows also need publishing for that contact. This changes a live channel, so it needs your OK and a time with the client.

**5. From the client:** final cancellation, refund, billing and monitoring-cancellation policy text, plus any extra founder-story facts they want used (e.g. years in auto sales). Nothing was invented.

**6. Not retested (your call):** the new prompt and knowledge base are saved but weren't run through the test panel. The client asked us to "share the updated responses and confirm the results" for payday and think-about-it. The draft asks them to test these and promises confirmation in the live test. If you'd rather send real replies first, a quick test of those 2 scenarios takes about 5 minutes.

**7. Client PDF is now out of date** (the prompt and some answers changed). I can update the package doc and PDF if you want to send the new version.
