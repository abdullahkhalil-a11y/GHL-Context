Hi Alex,

Thanks again for the call. Here's where we landed and what happens next.

**Direction: fully custom, all in one place.** We'll build your reporting as one custom dashboard app that opens from your Electrify My Home sidebar ("EMH Reporting"). Every department will be a tab on the same screen. We won't mix native widgets with custom pages. The native widgets stay in the account as a backup, but they won't be where you work.

**How it works:**
- Your CRM data (leads, stages, timestamps, owners, sources, appointments) syncs into a secure reporting database every 15 minutes. That matches how often your Service Fusion estimate sync runs today.
- Every number is calculated once, in one place, using the outcome rules from your spec: Won = Estimate Signed, Lost = Lost, Dead/Cold = Archived + Cold Leads, Pacific time. Cards and charts can't disagree with each other.
- Every card and chart gets a short footnote and a hover icon with the formula, the field it uses and the date basis.
- Your goals and daily snapshots (backlog, receivables) live in the same database. Later, Service Fusion jobs and payments, Nextiva and marketing spend plug into it without rebuilding the dashboard.

**Software:** a web app hosted on Vercel, with the reporting database on Supabase. Both are low-cost (roughly $0 to $45 a month combined at your size). We recommend the accounts are in Electrify My Home's name, with our team invited.

**Your example:** we'll use it as a starting point for structure, then apply your feedback and our UX recommendations. That means one compact KPI row, whole-dollar rounding, time-based charts, the 4-bar funnel (All Leads, Won, Lost, Dead or Cold) with open stages shown separately, owner bar charts with "Unassigned", and the audit table on its own Data Health tab.

**Power BI:** we don't recommend running the in-app dashboard on Power BI. It can't tell which of your staff is viewing, so it can't hide tabs. Sharing it securely also requires extra licences. Power BI can still connect to the same reporting database if you want to keep using it in the back office.

**Hiding tabs by role:** the first version will show management and financial tabs only to admin users. After that, we can set up per-person control that you manage yourself.

Three quick questions:
1. For hiding tabs, is "admin vs. regular user" enough for the first version (A), or do you need per-person control from day one (B)? If A, no need to reply.
2. Should the hosting accounts be in Electrify My Home's name (A) or ours (B)? If A, no need to reply.
3. One of your comments on the scope PDF was cut off: "For 'lost' we may need to come up with an alternative because…". Could you finish that thought?

We're also working through the data items in your Phase 1 feedback document. These include the empty widgets, the mismatched counts, the field-type fixes for Quote Sent At, Historical Import and Original Created Date, and what can be backfilled. We'll send a separate update on those.

[ETA for first look: add once the team confirms the estimate]

Thanks,
[Name]
