# Decisions & conventions — JJ Cleaning LLC

## Naming conventions
- **Workflows:** numbered `W<NN>` (e.g. W13 invoice reminders, W23 unpaid reminders, W24 payment cleanup). Full names (?) — fix after the first sync.
- **Crew users:** `Crew <Name>`, email `jjcleaningscheduling+<name>@gmail.com`.
- **Tags:** lowercase (`unpaid`).

## Decisions log
_Newest at the top._

### 2026-12-02 · Delete "JJ Cleaning Request" and "Test" calendars; remove /pay link from W13
- **Why:** Maya doesn't book crews, and invoices go out manually so the TBD payment page isn't needed. Approved by Abdullah.

### 2026-12-01 · Invoicing is manual
- **Why:** Abdullah's call. Payment options are on the invoice itself.

### 2026-12-01 · Maya doesn't book crews
- **Why:** Cleaning lengths vary. Maya takes requests; Paulo picks the crew.

### 2026-12-01 · Andre connects crew Google calendars himself
- **Why:** No call needed; he follows the written steps on the computer he's already signed in on.

### 2026-12-01 · No time/hour estimates in messages to Mark
- **Why:** Abdullah finishes on his own time.

### 2026-10-08 · Separate transfer line that rings the LC app
- **Why:** Voice AI can only transfer to a phone number, not a user. A dedicated number ringing Paulo's LC app never dials 404, so no forwarding loop.
- **Alternatives rejected:** transfer to Paulo's cell (loop risk); a second phone for Paulo. Fallback kept in reserve: 404 rings Paulo's cell, then forwards to Maya after ~20 s.

### 2026-08-26 · Maya never quotes prices
- **Why:** Paulo's instruction. Pricing goes to a human.
