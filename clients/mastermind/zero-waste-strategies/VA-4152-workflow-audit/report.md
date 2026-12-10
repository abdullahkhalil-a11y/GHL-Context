# Workflow Audit: Zero Waste Strategies

**Date:** 10 Dec 2026 (Updated 11 Dec 2026 after our call.)

## Summary

We reviewed 8 workflows. Only 1 is live (Newsletter Email) and it is working, with small improvements suggested. The other 7 are drafts (switched off): 5 are empty, and the 2 "Recipe" starter workflows are unfinished and should not be turned on as they are. The main risks are that the email drip would fire on every form in the account and send placeholder text, and the Facebook follow-up has no links in its texts and a sample voicemail. We found 15 items: 5 High, 4 Medium, 6 Low. After our call we also looked at your top of funnel (LinkedIn post to lead page to emails to course enrollment). The pieces exist but are not connected; see "Top-of-funnel: what's missing and what we recommend" below.

## Scope

We reviewed 8 workflows. 21 workflows located in folders labeled MM / Mastermind (or named MM) were excluded per your instructions.

- **Published** means the workflow is live and running for real contacts.
- **Draft** means it is switched off and does nothing until published.

## Findings

### High

1. **Recipe - Email Drip Sequence** (Duplicate or Conflict): No form is chosen on the trigger, so it would run for every form submitted in the account. *Why it matters:* it would overlap the live Newsletter Email workflow and other live form workflows. *Action:* choose the one form it is for before publishing.
2. **Recipe - Email Drip Sequence** (Broken): All 7 emails still have default body text and placeholder subjects ("SUBJECT GOES HERE"). *Why it matters:* contacts would receive empty, unprofessional emails. *Action:* write the real emails, or delete the workflow.
3. **Recipe - Fast 5 Lite** (Broken): The booking text and the questionnaire text both promise a link but include none. *Why it matters:* leads are pointed to nothing. *Action:* add your booking and questionnaire links.
4. **Recipe - Fast 5 Lite** (Broken): The voicemail drop is a sample audio file. *Why it matters:* leads would hear a meaningless recording. *Action:* upload your real voicemail.
5. **Recipe - Fast 5 Lite** (Broken): The Facebook trigger has no form or page chosen. *Why it matters:* any Facebook lead would get this email, text and call. *Action:* limit it to the one form it is meant for.

### Medium

6. **Newsletter Email** (Improvement): No tag is added when someone subscribes. *Why it matters:* subscribers are hard to segment for the monthly send. *Action:* add a "newsletter" tag.
7. **Recipe - Email Drip Sequence** (Inactive): Draft, switched off, placeholder content only. *Action:* finish it or delete it.
8. **Recipe - Fast 5 Lite** (Inactive): Draft, switched off, unedited starter. *Action:* finish it or delete it.
9. **Recipe - Fast 5 Lite** (Improvement): Wording is generic ("this service", "the promotion you claimed"). *Action:* rewrite for your actual offer.

### Low

10. **Newsletter Email** (Improvement): Repeat sign-ups get the welcome email again. *Action:* turn off re-entry if unwanted.
11. **Newsletter Email** (Improvement): We could not see the welcome email's content from our side. *Action:* open it, send yourself a test, and check content, links and sender address.
12. **Recipe - Email Drip Sequence** (Improvement): Branching relies on email opens, which are unreliable, and has empty fallback paths. *Action:* consider click-based branching.
13. **Recipe - Fast 5 Lite** (Improvement): No-reply path ends after one text, and no tag, opportunity or team alert is added. *Action:* add these when the content is final.
14. **Five empty "New Workflow" drafts** (Inactive): No trigger, no steps. *Action:* delete them.
15. **Newsletter Email, Recipe - Email Drip Sequence, Recipe - Fast 5 Lite** (Improvement): None are in a folder. *Action:* move them into a named folder.

## Top-of-funnel: what's missing and what we recommend

**The journey you described**
1. Someone sees your LinkedIn post.
2. They click through to your Lead Magnet page and fill in the form.
3. An email arrives immediately with the download.
4. A short series of emails follows over several weeks.
5. The emails stop as soon as they book a call or enroll, and they are sent to the right next place.
6. One pipeline shows where every person is on the way to enrolling.

**What is missing today (checked in your account)**
- Your Lead Magnet page exists (/resource-guide), but no workflow of your own sends a follow-up series after the form. The only email workflow you built that is live belongs to the Newsletter form.
- Neither lead form creates a pipeline opportunity, so nobody appears in a pipeline when they sign up.
- Nothing stops emails when someone books. Your only active calendar is "Free Consultation Call", and no live workflow reacts to a booking.
- You have 11 pipelines, several duplicated, and 5 of them start with a "Lead" stage. None tracks the nurture period before a call.
- The "Recipe - Email Drip Sequence" draft has no form chosen and placeholder text.

**What we recommend building (all proposed)**
- **One pipeline, "Course Enrollment":** New Lead, Engaged, Call Booked, Enrolled, Not Now.
  - Form filled: New Lead. Clicks a link in an email: Engaged. Books the Free Consultation Call: Call Booked. Purchases: Enrolled. Finishes the series with no action, or replies "not now": Not Now.
- **One lead-gen workflow**, started by the lead form: add tag, create the opportunity, then 6 emails: immediately (with the download), +3 days, +7 days, then +10, +14 and +21 days (the last three are suggestions). A stop rule ends it when the contact books a call or enrolls, and the contact moves to the right stage.
- **Existing pipelines:** keep one if it is still in use, archive the duplicates and the rest once you confirm.
- The "Recipe - Email Drip Sequence" draft can be reused as the drip shell once we set its form and write the emails, instead of starting from scratch.

**What we will deliver next**
1. Six draft email templates for you to edit (Marketing > Emails > Templates).
2. The new pipeline.
3. The drip workflow, left switched off until you approve it.
4. Short video walkthroughs of the key workflows.

## Workflow-by-workflow

| Workflow | Status | Trigger | Verdict |
|---|---|---|---|
| Newsletter Email | Published (live) | Newsletter Optin form submitted | Working; add tag, check email content |
| Recipe - Email Drip Sequence | Draft (off) | Any form submitted (no form chosen) | Not ready; do not publish |
| Recipe - Fast 5 Lite | Draft (off) | Any Facebook lead form (none chosen) | Not ready; do not publish |
| New Workflow : 1742418509643 | Draft (off) | None | Empty; delete |
| New Workflow : 1754590614724 | Draft (off) | None | Empty; delete |
| New Workflow : 1754598058488 | Draft (off) | None | Empty; delete |
| New Workflow : 1754598278915 | Draft (off) | None | Empty; delete |
| New Workflow : 1778183197670 | Draft (off) | None | Empty; delete |

## Recommended next steps

1. Keep both Recipe workflows switched off until they are finished.
2. Open the Newsletter welcome email, send yourself a test, and add a "newsletter" tag step.
3. Decide whether you need the email drip and the Facebook follow-up. Delete either one if not.
4. If keeping them, set the specific form or Facebook form, write real content, add the missing links and upload a real voicemail.
5. Delete the five empty drafts and move the remaining workflows into a folder.
6. Confirm the download on your Lead Magnet page and approve the proposed pipeline stages and 6-email timing, so we can build the drip, pipeline and templates.
