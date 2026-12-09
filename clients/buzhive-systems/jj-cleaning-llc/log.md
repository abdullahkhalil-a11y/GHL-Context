# Work log — JJ Cleaning LLC

_Newest at the top. One entry per work session._

## 2026-12-09 · Claude · billing fixes (approved by Abdullah)
- **Changed in account:** W14 first step "Remove Tag (payment-overdue, unpaid)" (added `unpaid`). JJ - Payment Report Form: "Invoice Number (optional)", not required. W18 "Customer SMS: report received" now says "...payment report for {{contact.reported_payment_amount}}..." instead of the invoice number. All via KHL push_patch, read back OK; undo with rollback_push.

## 2026-12-09 · Claude · calendars/payments/invoicing review
- **Did:** Read JJ Estimate Visit calendar, W05/W06/W11/W13/W14/W18/W19/W23/W24, Payment Report form, Pay custom values. Findings added to status.md To do.
- **Changed in account:** nothing.

## 2026-12-09 · Claude · first sync + config check (R-006)
- **Did:** First KHL sync (location qhQNvBCiKqzD8ZYd9HdR), wrote `inventory/`. Ran KHL basic audit: 96/100, 0 critical. Read Maya's config and W02/W04/W05/W13/W17/W21/W23/W24. Checked W17's branch values match Maya's Call Reason / Call Outcome values (OR conditions, all match). Every path sends Paulo a text and an email, so the ring-out test should show both.
- **Found:** Maya no longer transfers calls (prompt "Never transfer a call", no transfer action; agent edited 29 Nov). map.md said she transfers to 478-500-3090; map fixed. Leftover agents/funnel/trigger link listed in map Gotchas. 533 contacts + `import-nov-2026` tag suggest the import is done.
- **Changed in account:** nothing.
- **Left open:** transfer decision (Abdullah), test call time / crew names / commercial contacts (Mark).

## 2026-12-09 · Abdullah · client exchange (R-006)
- **Did:** Mark asked what "let one call ring out to Maya" meant. Abdullah explained Maya is the AI phone assistant on the business line, and asked for a test call from another phone, letting it ring out to Maya, then to send the time so he can confirm Paulo got the text and email. Mark: "got it, thanks". Abdullah: "Sounds good, thanks Mark!"
- **Changed in account:** nothing.
- **Left open:** test call time, last 2 crew names, contacts for the 25 commercial properties (all with Mark).

## 2026-12-08 · Claude · move-in
- **Did:** Created this context pack from the Claude project (intake transcript, SmartyPM chat to 16 Nov, project notes, Dec 2 session). Drafted a clarification to Mark about the ring-out test call.
- **Changed in account:** nothing.
- **Left open:** see status.md.

## 2026-12-02 · Claude (via Abdullah's Chrome, Sonnet agents)
- **Did:** Confirmed W23/W24 published and correct. Wrote close-out plan, Andre's steps, updated calendar recommendation.
- **Changed in account:** W13 4 texts lost the "How to pay" link; Paulo alert text fixed; deleted "JJ Cleaning Request" and "Test" calendars; created 5 crew users (Milena recreated after an email typo).
- **Left open:** last 2 crew names; Mark's reply.

## 2026-11-16 · Abdullah
- **Did:** Fixed Paulo's LC app transfer: press-a-key off, voicemail greeting recorded, tested one-tap. Checked Viktor's routing changes.

## 2026-11-12 · Abdullah
- **Did:** Removed 404-447-7749 from Business Phone (Maya was answering her own transfers). Sent Paulo's LC app guide.

## 2026-08-25 · Abdullah
- **Did:** Delivered the audit report.
