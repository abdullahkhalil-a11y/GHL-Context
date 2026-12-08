# VA-3844: what to do next (2 Dec 2026)

Client package (doc): https://claude.ai/artifact/JMkFHbpEzaxvgDzPyfggyQ
PDF copy: /mnt/project-files/client-package/2nd Chance AI Sales Assistant - Review & Testing Package.pdf
Setup pack (updated to match): /mnt/project-files/knowledge/claude/VA-3844 AI Sales Bot v2 - setup pack.md

## 1. In GHL — DONE by Claude on 2 Dec 2026
- Sales Bot v2: Mode Off (checked before each Save). Live prompt now = doc Part 1 / setup pack Part 2 (added FOLLOW-UPS + self-declared client exception).
- KB "2nd Chance Sales KB": pricing rich text verified; FAQ "I'm already a client" added (20 FAQs).
- 30 scenarios run in the test panel: 28 pass. Known soft spot: "I get paid Friday" / "Let me think about it" replies say no pressure but don't offer to check back, even after a prompt fix. The Auto Followup actions still check back on their own. Doc rows 15/16 and sample 4 now match real behaviour.
- Client login: Neil Mustafa is Account Admin, so the test panel is accessible.
- General Support Bot left on Auto-Pilot (your decision).

## 2. Send the package

- The client is outside your Claude org, so send the **PDF** (or Share → Export → Word if they want to type in the table). Attach it to the task thread.
- Optional real-text test later: deploy v2 on SMS with "Has tags = ai-test" only on the client's own contact. Note: two bots can't share the same SMS channel rule, so plan this with the old bot's deploy settings before offering a date.

## 3. Draft message to the client

> Hi there,
>
> The updated AI is ready for your review. Attached is one package with everything:
>
> 1. **Complete AI instructions**, word for word
> 2. **Knowledge base**: company details, the confirmed pricing, and approved answers to common questions and objections
> 3. **Sample conversations** covering pricing, objections, follow-ups, consultation requests, enrollment and hand-off to you
> 4. **Step-by-step testing instructions** with a 30-scenario checklist (sales objections, follow-ups, consultation requests and enrollment)
>
> You can test it yourself anytime in Marketing Hub under AI Agents → Conversation AI → Sales Bot v2, using the test chat on the right side of the screen. Test messages never reach real contacts. Please don't change settings or click Save while testing; just send me your notes and I'll make the updates.
>
> The pricing matches what you confirmed: $200 one-time First Work Fee, $100 Monthly Service Fee, and Credit Hero Score at $1 initial access then $27.99/month after 7 days ($127.99 total monthly), billed separately and required throughout the service. The AI doesn't commit to when your fees are charged.
>
> The AI stays switched off until you've finished testing and approved it. Once you're happy with the test chat, I can also turn it on for your phone number only so you can try it by real text before it goes live for everyone.
>
> Thanks!
