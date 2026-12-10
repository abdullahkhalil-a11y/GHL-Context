# VA-3672 Electrify My Home: custom dashboard brief

**Task:** VA-3672, Electrify My Home (EMH), Build (Phase 1 fields/workflows done, custom dashboard now the main open item)
**Prepared:** Dec 9, 2026

## In plain words

- **The business:** EMH is a Bay Area home electrification contractor (heat pumps, mini-splits, panels, EV chargers). Customers are homeowners. Alex (owner) and Larry run it.
- **Systems:**
  - **GoHighLevel (INSIDE GHL).** They log in at login.electrifymyhome.com, which is GHL with their agency's branding. Sub-account "Electrify My Home". Lead Stage Pipeline holds every lead.
  - **Service Fusion (OUTSIDE GHL).** Their field-service software: estimates (quotes), jobs, invoices, payments. In GHL terms it holds the "deal paperwork and money". Today only estimates reach GHL, through a Make.com scenario (`SF_GHL_Estimates`) that runs every 15 minutes and moves the opportunity stage. It matches on the estimate number in the opportunity *name*, not the SF Estimate # field.
  - **Make.com (OUTSIDE GHL).** A tool that passes data between two other tools, like Zapier.
  - **QuickBooks Online, Nextiva (phone system), ad platforms (OUTSIDE GHL).** Not connected yet. They are later phases (2 to 6), not this ticket.
  - **Power BI (OUTSIDE GHL).** Microsoft's reporting tool. They already have one report built in it, and their outcome definitions come from it.
  - **Microsoft Teams (OUTSIDE GHL).** Their chat. They want new-lead alerts in a "new leads" group chat.
- **What exists now (built by Mazhar):** about 25 custom fields, 9 workflows (all published Dec 8), required-field rules, and a native GHL dashboard (the "Tier A" widgets). There is also a Google Doc that maps each widget to its filter and date field (Dec 8).
- **Journey of one lead:** created (form, call, event) → Short VA Booked / Long VA Scheduled → Consultation Complete → Quote Sent → Estimate Signed (won), or Lost, or Archived/Cold. Then install, invoice and payment happen in Service Fusion.

## What the client actually wants

They want **one custom-designed reporting app inside their GHL sidebar**, with tabs for each department and live GHL data. It should not be native GHL widgets, and it should not be native widgets mixed with custom pages. Alex said this was "99% of the reason we chose to work with you".

- **The example HTML is only an example.** Alex built it with Claude from a static Nov 9 data pull and has to re-prompt it to refresh it. He wants **our** recommendation on UX layout and on missing metrics, not a copy of his file. He says this in the Dec 1 reply and in a comment on page 3 of the scope PDF.
- **Show/hide tabs by staff role** ("eventually"). This is for hiding financial and management tabs from some staff.
- **Every number explains itself:** the formula, the source field and the date basis, as a footnote or hover.
- **Numbers must reconcile** across cards and charts, with one outcome definition everywhere.
- Alex himself suggested building it with AI from his example and spending our hours on what he really needs from us: integrations and clean data fields.

**Done when:** an "EMH Reporting" item in the EMH sub-account sidebar opens a custom tabbed dashboard showing live GHL data. Every card has a definition footnote. The figures match each other and spot-check against GHL. Financial tabs are hidden for staff who are not allowed to see them.

## Diagram

```
((Service Fusion)) ==Make, 15 min==> [GHL opportunities + custom fields]   (exists)
                                              |
                                              v
                              (( Sync service, GHL API v2 ))      (to build)
                                              |
                                              v
                ((Database: leads, stages, timestamps, goals, daily snapshots))   (to build)
                                              |
                                              v
                        ((Dashboard web app: tabs, filters, footnotes))   (to build)
                                              |
                                              v
          [GHL sidebar item "EMH Reporting" (Custom Menu Link or Marketplace Custom Page)]
                                              |
                                              v
                    < user's role allowed this tab? >  → show or hide tab  (Q1)

Legend: [ ] inside GHL   (( )) outside GHL   < > condition
```

## Recommended approach

### 1. Data: a small sync service, not live API calls from the browser

- **Source:** GHL API v2, using a **Private Integration token** scoped to the EMH location. This is a read-only API key that you create in the sub-account settings. Pull opportunities (Lead Stage Pipeline), contacts, users, pipelines and stages, custom field definitions, and calendar appointments for the Long VA calendars folder.
- **Schedule:** every 15 minutes, which matches the Make cadence, plus a nightly full resync. Store everything in **Postgres** (Supabase is easiest: free tier, hosted, and it has auth built in).
- **Compute metrics in one place** (SQL views), never per widget. This is what fixes the reconciliation complaints ("Lost says 0, funnel says 5"):
  - Outcome comes from the **stage**: Won = Estimate Signed, Lost = Lost, Dead/Cold = Archived + Cold Leads, Open = everything else.
  - Pacific time for all date boundaries.
  - Records with Historical Import = true use Original Created Date, otherwise the GHL created date. This is the "corrected created date" Alex asked about, and it handles the Oct 30 import.
- **Goals table and daily snapshots** live in the same database. These are spec step 4: the goals are editable by Alex and Larry only, and the snapshots keep backlog and receivables history. Native GHL can't do either.
- **Later phases plug into the same database:** the Service Fusion job and payment sync, QuickBooks, Nextiva and marketing spend. The dashboard doesn't change, it only gets more data.
- **Why not call the GHL API from the browser:** the token would be exposed to every user, it would hit rate limits, and it would be slow with 2,000+ opportunities.

### 2. Front end: a Next.js app on Vercel

- Rebuild the UI properly rather than hosting Alex's HTML. His file holds a static JSON snapshot of real customer data (owners and ZIP codes) and can't refresh itself.
- Keep the tab structure he likes (Overview / Daily report, Funnel, Sources, Sales, Calls & CSR, Geography, Speed to lead, Data health, Coming next). Apply his feedback:
  - Put the KPI cards in one compact row and round dollars to whole numbers.
  - Use time on the x-axis for weekly and monthly charts.
  - Make the top-level funnel 4 bars (All leads, Won, Lost, Dead/Cold) and show open stages in a separate chart.
  - Use simple bars for owners, with "Unassigned" instead of N/A.
  - Give every card a footnote with formula, field and date basis, plus a hover (i) icon.
  - Make one global date filter that every widget actually respects.
  - Move the audit table to the Data health tab.
  - Label each metric with a Live / Proxy / Build badge, as in his example and spec.
- Use a charting library (Recharts or ECharts). ECharts also covers the ZIP map and the day×hour heatmap.

### 3. Embedding in GHL, and role-based tabs

There are two options. **Start with A and move to B when the role-based tabs are needed.**

**A. Custom Menu Link (iframe).** Agency settings → Custom Menu Links → Embedded Page (iFrame), shown only on the EMH sub-account sidebar. It's quick and needs no app review.
  - Its visibility setting is only All / User / Admin. A cheap way to split access is two links: "EMH Reporting" for everyone and "EMH Management" for Admin-only users.
  - The URL can carry `{{user.email}}` and `{{location.id}}`. However, HighLevel warns that URL values are visible, and anyone can edit them. **Do not use `{{user.email}}` in the URL as security for financial tabs.** Anyone who copies the link could see the data, so the app needs its own protection (a login, or option B).
  - Verified: [HighLevel help: Custom Menu Links](https://help.gohighlevel.com/support/solutions/articles/48001185767).

**B. Private Marketplace app with a Custom Page (recommended end state).** Register an app in the HighLevel developer marketplace. It can stay private and be installed only on the EMH sub-account, and it adds a sidebar page.
  - When the page loads, it asks GHL for the signed-in user with `postMessage('REQUEST_USER_DATA')`. GHL returns an encrypted payload. Our backend decrypts it with the app's Shared Secret, which gives userId, email, role and type.
  - A tab-permissions table (role or user → allowed tabs, editable by Alex) then decides which tabs render, and the API refuses data for hidden tabs.
  - This is real security, it needs no second login, and the same app can hold the GHL API connection (OAuth) instead of a Private Integration token.
  - Verified: [Marketplace docs: User Context](https://marketplace.gohighlevel.com/docs/other/user-context-marketplace-apps), [Custom Pages](https://marketplace.gohighlevel.com/docs/marketplace-modules/CustomPages).

### 4. Software list (the thing Mazhar promised the client)

| Piece | Choice | Cost (approx., not verified) |
|---|---|---|
| Front end hosting | Vercel | Free to about $20/mo |
| Database + scheduled sync | Supabase (Postgres + cron/edge functions) | Free to about $25/mo |
| GHL data access | Private Integration token now, Marketplace app OAuth later | Included in GHL |
| Embedding | Custom Menu Link now, Marketplace Custom Page for roles | Included in GHL |
| Code | Next.js + ECharts, built with AI assistance from Alex's example | Our hours |

Accounts should be **owned by EMH** (or the agency), with us invited, so the client isn't locked to one developer.

**Power BI question** (comment on scope PDF p.3, "do everything in Power BI?"): recommend **no** for the in-GHL dashboard. Power BI can't read the GHL user to hide tabs. Sharing a report securely to staff needs Power BI licences or paid Embedded capacity, and "publish to web" makes the report public, which is unacceptable for financial data. Power BI can stay as Alex's back-office tool reading the same Postgres database. *(Licensing details not verified; confirm if he pushes for it.)*

### 5. Suggested build order

1. **Sync + database + metric views** for what is Live today (leads, booked, consults, quotes, won, lost, owner, source). Reconcile against GHL by hand.
2. **Overview, Funnel, Sources and Sales tabs** with footnotes and a global filter, embedded through Custom Menu Link. This is the **first look** Alex keeps asking for ("ETA?").
3. **Goals table and daily snapshot.** Add the Data health tab.
4. **Marketplace app + role-based tabs.**
5. Later phases feed new tabs: SF jobs and payments, Nextiva, marketing spend.

## Outstanding client feedback (not yet answered or confirmed done)

From the **HL Pro Tools Phase 1 Feedback.docx** (Dec 6). Most of these disappear once the custom app exists, but the data items still need answers:

1. **Direction answer.** He asked us to "tell us which direction the plan takes". The Dec 8 call agreed on custom. Send it to him in writing (reply draft below).
2. **Empty widgets:** In-Home Consultation shows 0 and Open Quoted Pipeline shows "No data found". The Dec 8 filter doc explains the filters, but nobody has said why they are empty or fixed them.
3. **Corrected created date:** he wants a "true created on" field for imports, plus a workflow that copies the native created date for new records. Original Created Date + Historical Import exist. Confirm that the copy workflow for new records exists.
4. **Mismatches:** Lost 0 vs funnel 5, Dead/Cold 5 vs ~21, Jobs Sold 15 vs funnel Won 5, Pipeline by Stage 105 vs Open Leads 97. Explain each one (the cause is likely mixed date bases or the status field vs the stage).
5. **Conversion rate definitions.** He wants three: won ÷ all leads, won ÷ sales-qualified leads, and **won ÷ leads that received a quote** (his most important). Also explain or remove "Opportunity Job Avg".
6. **Funnel stage dollar values look identical.** Verify.
7. **Remove test records.**
8. **The date filter is ignored** by Weekly New Leads and Monthly Cohort.
9. **48 unassigned open leads.** He asked for our recommendation. The Teams new-lead alert (Nov 19) was the plan, so confirm whether it's built.
10. **Phase 1 build gaps:** make Quote Sent At date-time, make Historical Import a checkbox, convert Original Created Date to a real date field, and fix empty Booked At / Quote Sent At on current opportunities. Confirm the workflows are live and **say what can be backfilled**.

From **scope PDF comments** (the copy Alex annotated):

11. If an opportunity jumps straight to Estimate Signed, fill the earlier date fields too (Booked At, Quote Sent At).
12. "Quote sent" often happens multiple times, and a deal can have multiple signed dates. Decide first-vs-last stamping and tell him.
13. Lost is usually set in Service Fusion. He'd like GHL → SF back-sync of Lost. That is a Phase 2 / integration item; note it and don't build it now.
14. The comment "For 'lost' we may need to come up with an alternative because…" is cut off. Ask him to finish it.

From the **ticket thread**:

15. **SF Estimate # auto-fill** (Dec 1). Mazhar said it needs Make and is out of scope. GHL workflows have a Text Formatter / Update Field action that *might* extract the number from the opportunity name natively. Check this before saying no again (not verified).
16. **WF-4** (Nov 25): migrate the contact fields "In Home Consultation Date" / "Long VA Date" to the opportunity and use those. Confirm this is done.
17. **WF-2:** keep the existing "Estimate Approval Date" workflow and field. He confirmed this, so verify that no duplicate field exists.
18. **Email notifications** for task messages aren't reaching him (Dec 1). That's a SmartyPM issue, so flag it internally.

## Check in the account first

- Field types for Quote Sent At, Historical Import and Original Created Date (Settings → Custom Fields).
- Workflow history for Booked At / Quote Sent At stamping (Automation → Workflows → Execution Logs).
- The contents of the Long VA calendars folder (Calendars).
- Which users are Admin vs User in the EMH sub-account (Settings → Team). This determines whether the All/User/Admin split is enough for now.
- Whether the agency plan allows creating a private Marketplace app (needs agency developer account access).

## Blockers

- **Scope and hours.** The approved scope promised "embed the client's mockup via Custom Menu Link" (Tier B), estimated at 5.5 to 11 h for all of Phase 1. A live-data custom app with a sync, a database and role-based tabs is a much bigger build. The Projects team needs to re-estimate it or open it as a new task **before** promising an ETA.
- The **agency admin** has to create the Custom Menu Link (sub-account users can't).
- A **Private Integration token / Marketplace app** needs agency or admin access to the EMH sub-account.
- **Hosting accounts** (Vercel/Supabase) need an owner and a billing decision.

## Assuming

- Read-only access to GHL. The dashboard never writes back.
- 15-minute data freshness is acceptable (it matches the Make sync).
- Phase 1 metric set only for the first look. SF jobs/payments, Nextiva and QuickBooks tabs show "Coming next".

## Ask the client (max 3)

1. Role-based tabs: is **Admin vs regular user** enough for the first version (A), or do you need per-person control (B)? Default A.
2. Who should own the hosting accounts: EMH (A) or our agency (B)? Default A.
3. Finish the cut-off scope comment: "For 'lost' we may need to come up with an alternative because…"

## Noticed, not doing

- Alex's example HTML contains real lead data (owner names, ZIP codes). Don't host it publicly as-is.
