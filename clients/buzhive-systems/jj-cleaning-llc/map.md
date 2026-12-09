# System map — JJ Cleaning LLC

_Last reviewed: 2026-12-09 (live KHL sync of location qhQNvBCiKqzD8ZYd9HdR)_

## Phone numbers
| Number | What it is |
|---|---|
| 404-447-7749 | JJ's established main number (Paulo's T-Mobile line). Customers keep calling this. **Not ported.** Carrier forwarding sends calls to Maya |
| 678-944-7271 | LC number in the sub-account. Maya (Voice AI) answers here, 24/7 |
| 478-500-3090 | Transfer line bought 10 Oct. Assigned to Paulo, delivery = LC mobile app only, 20 s ring, Call Connect/whisper off, voicemail greeting recorded. Customers never call it, nothing forwards to it. No A2P needed (calls only) |

## Flow: inbound call (as configured on 9 Dec)
```
Customer calls 404-447-7749
  → carrier forwarding → 678-944-7271 → Maya answers (Voice AI "Maya – JJ Inbound")
      collects name, callback number, email, address, home/business, type of cleaning, beds/baths, urgency
      never quotes prices
      outcome A: books an estimate visit on JJ Estimate Visit → W05 (customer SMS+email, Paulo SMS+email, task)
      outcome B: texts the request form
      outcome C / caller wants Paulo: takes a message ("Paulo is with a client right now... he'll call you back")
  → Maya does NOT transfer calls. Prompt says "Never transfer a call"; no transfer action is configured
    (agent last changed 29 Nov). The 478-500-3090 transfer line is currently unused by Maya.
  → call ends → W17 Post-Call Router (after 1 min), routed on Call Reason:
      Existing customer concern / Reschedule or cancel / Billing / tag jj-customer → W04 (SMS+email Paulo, task, customer SMS)
      New cleaning / Pricing → W02 (opportunity, SMS Andre; SMS+email Paulo unless a visit was booked, then W05 covers it)
      Other → SMS + email to Paulo, customer SMS
Paulo's internal texts go to +1 404-447-7749 (texts, not calls, so no loop). Emails go to Paulo's user.
```
Mark said "great news on the forwarding" by 8 Dec, but the real-number end-to-end test hasn't been confirmed. Whether 404 rings Paulo first and then Maya (conditional) or goes straight to Maya is (?).

## Scheduling
- Maya does **not** book crews. She takes requests; Paulo/Andre pick the crew.
- Only calendar left: **JJ Estimate Visit**. ("JJ Cleaning Request" and "Test" deleted 2 Dec.)
- 7 crews really run in Google Calendar. Plan: crew GHL users with Calendars-only access whose calendars Andre connects to Google himself (steps doc below).
- Crew users (created 2 Dec): Crew Joseph, Milena, Regina, Shirley, Roberto. Login `jjcleaningscheduling+<name>@gmail.com`, role User, Calendars only, assigned data only, not on any calendar yet. Activation invites in the jjcleaningscheduling@gmail.com inbox. 2 crew names still missing.

## Invoicing / payments
- Invoices are created and sent **manually**. No /pay page.
- **W13**: invoice reminders. "How to pay" custom-value link removed from 4 texts (residential 1-3, commercial overdue) on 2 Dec. Paulo's alert reads "A task was added for Andre to collect payment."
- **W23**: residential unpaid reminders. Trigger: tag `unpaid` added. 3 texts, 3 days apart, 9am-7pm Mon-Sat; each checks the tag is still there and no payment reported. After the 3rd: Paulo gets text + email + task.
- **W24**: clears the payment tag and logs a note. Removing `unpaid` stops reminders.
- W14: Billing – Invoice Paid (invoice paid trigger). W18/W19: payment reported via the Payment Report form, then verification.
- W13 and W23 can both run for the same residential customer if a GHL invoice is sent AND the `unpaid` tag is added. Use one or the other.
- Stripe: Paulo worried about fees (2.9% + $0.30). Not connected (?).
- Commercial invoices: waiting on a contact email/phone for each of the 25 properties sent to Mark on 20 Nov.

## Key tags
| Tag | Meaning | Added by | Used by |
|---|---|---|---|
| `unpaid` | Residential invoice unpaid | Paulo or Andre, by hand | W23 / W24 |

## Integrations & outside systems
- LeadConnector mobile app on Paulo's phone (transfers).
- Google Calendar (crew schedules), jjcleaningscheduling@gmail.com.
- Stripe: not connected (?).
- Customers: 533 contacts in the account, tag `import-nov-2026` exists, so the customer import appears to have run in Nov (confirm with Abdullah).

## Docs (claude.ai artifacts)
- Close-out plan + PASS/FAIL go-live checklist: https://claude.ai/artifact/Exz6QmRqfH7rGW5aGwHuyg
- Steps for Andre (crew calendars): https://claude.ai/artifact/R6ibPT8wsFkAHuqLR8dqFG
- Calendar recommendation: https://claude.ai/artifact/KuPT81kPhBuNp1BN7sA2Zc
- Audit log: https://claude.ai/artifact/YSEypEo5dfPaf2c4Arooyq
- System + test plan: https://claude.ai/artifact/1kXdTvxuQJgAgt6LEJrUd7
- Sent to Mark earlier: "JJ Cleaning How the System Works.pdf", Loom https://www.loom.com/share/50b84b1a08aa405785f8d8a62b8794d6, Paulo's LC app guide PDF (12 Nov).

## Gotchas
- **Business Phone field:** if 404-447-7749 is in the account's Business Phone, Maya's transfer also rings 404, which forwards back to Maya, so she answers her own transfer ("rings once, then voicemail"). Removed 12 Nov. Keep it out.
- Viktor's 16 Nov note said 404 would ring Paulo's cell first. At that time it went straight to Maya.
- "My Agent 859" is gone (9 Dec sync). Still present leftovers: A2P compliance funnel, "B-018.1. DFU Interest" trigger link, "New Employee 1790885126493" conversation agent (auto-pilot, no channel), old "JJ Cleaning" conversation agent (off). Not removed, needs approval.
- Text agents: "Maya – New Leads" and "Maya – Clients" are on auto-pilot; client text requests go to W21.
