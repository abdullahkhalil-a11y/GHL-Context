# System map — JJ Cleaning LLC

_Last reviewed: 2026-12-08 (from the SmartyPM chat and the Dec 2 session, not from a live sync)_

## Phone numbers
| Number | What it is |
|---|---|
| 404-447-7749 | JJ's established main number (Paulo's T-Mobile line). Customers keep calling this. **Not ported.** Carrier forwarding sends calls to Maya |
| 678-944-7271 | LC number in the sub-account. Maya (Voice AI) answers here, 24/7 |
| 478-500-3090 | Transfer line bought 10 Oct. Assigned to Paulo, delivery = LC mobile app only, 20 s ring, Call Connect/whisper off, voicemail greeting recorded. Customers never call it, nothing forwards to it. No A2P needed (calls only) |

## Flow: inbound call
```
Customer calls 404-447-7749
  → carrier forwarding → 678-944-7271 → Maya answers
      collects name, callback number, address/ZIP, service type, preferred visit time
      never quotes prices
  → needs a person (pricing, existing customer issue)?
      → Maya transfers to 478-500-3090 → rings Paulo's LeadConnector app (one tap answer)
      → no answer → voicemail greeting
  → otherwise: estimate visit request / quote form texted with consent
  → Paulo gets text + email with caller details within a couple of minutes
Outside hours: no live transfer; details captured, team notified next morning.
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
- W14: payment workflow from the earlier build (?).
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
- "My Agent 859" and the A2P compliance funnel were flagged as unneeded leftovers in the audit; removal status (?).
