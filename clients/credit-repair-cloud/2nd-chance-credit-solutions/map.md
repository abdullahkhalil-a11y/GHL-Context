# System map — 2nd Chance Credit Solutions

_Last reviewed: 2026-12-08, from build notes (not from a fresh inventory sync). `(?)` = unconfirmed._

## Outside systems (plain words)
- **Credit Repair Cloud (CRC):** the client's credit-repair software. Clients sign up there (signup site 2ndchancecs.getcredithelpnow.com), sign the agreement, upload documents in the client portal (secureclientaccess.com). CRC's integration creates/updates the GHL contact and sets two fields: **Lead Status** (Lead / Audit / Client / Cold) and **Needs Onboarding** (Yes / No).
- **CRC hosting/DNS:** CRC hosts 2ndchancecs.com (cPanel on s35.mycreditrepairsite.com). Registrar is eNom, reached through CRC's WHMCS client area. Since 8 Dec the NS are ns1/ns2.mycreditrepairsite.com, so cPanel's zone is now the live one.
- **Mailgun:** GHL's email sender behind reply.2ndchancecs.com (6 records: SPF TXT, DKIM `mailo._domainkey.reply`, CNAME `email.reply` → mailgun.org, MX mxa/mxb.mailgun.org, DMARC `_dmarc.reply`).

## Lead flows
### Prospect (today, live)
```
CRC creates contact (Lead Status = Lead)
  → "Lead Status Update" (LIVE): Lead → "New Lead - 30-Day Email Nurturing"
  → General Support Bot (LIVE, Auto-Pilot, SMS) qualifies + pushes self-service signup; Auto Follow-up 24h
Lead Status = Client → tag client, Leads Pipeline "Client", removed from nurture
  → old Client Onboarding + Client Onboarding - SMS (LIVE) daily ~7 days while Needs Onboarding ≠ No
```
### Prospect (new design, all DRAFT)
```
Meta / referral lead → Lead Intake (sets Lead Source, Lead Status = Lead)
  → 14-Day Campaign – Start for New Leads → Hamza's 14-Day Unified Prospect Nurture (bookmark field 14day_last_sent_step)
  → Sales Bot v2 (Mode Off) handles chat
     any SMS reply → AI Takeover – Pause Campaign (tag campaign_paused) → 14-Day Resume – 72h Check
        after 72h: skip if followup_requested / consultation_booked / human handover / client / DND / finished, else re-add (resumes next unsent step)
     "Follow-up requested" action → Requested Follow-up – Flag (tag followup_requested)
     hand-over → Human Help Alert (email + in-app to Neil, removes from campaigns)
  → Day 7 email sent → Prospect – Personal Call Task (Day 7): task + email to Neil
Referral: Add Referral form → Referral Consultation calendar → Consultation Booked (stage, tag consultation_booked, pauses campaign); no-show → Consultation No-Show Follow-up
Email reply → Email Reply Alert (removes from 14-Day; adds no tag)
Lead Status = Client → New Signup Alert; Enrollment – Stop Prospect Campaign
  → Onboarding Reminders SMS v2 (day 2) / Email v2 (day 5, portal link) → day 7 task for Neil
Needs Onboarding = No → Onboarding Complete (stops reminders)
```

## Pipelines
| Pipeline | Stages (in order) | Moves |
|---|---|---|
| Leads Pipeline | Lead, Consultation Booked, Cold Lead, Audit, Client | Lead Status Update; Consultation Booked wf |
| Client Onboarding | includes "Onboarding Re-Enroll" (other stages ?) | onboarding workflows |

## Key tags
| Tag | Meaning | Added by |
|---|---|---|
| client | Signed client | Lead Status Update |
| human handover | Bot handed to a person | bot hand-over actions |
| followup_requested | Lead asked to be contacted later | Requested Follow-up – Flag |
| campaign_paused / campaign_resume_skipped | 14-day campaign paused / not resumed | AI Takeover – Pause / 72h Check |
| consultation_booked | Referral consultation booked | Consultation Booked |

## Key fields / values
| Field | Purpose | Set by |
|---|---|---|
| Lead Status | Lead / Audit / Client / Cold | CRC integration |
| Needs Onboarding | Yes / No | CRC integration |
| Lead Source (contact.lead_source), Referred By | Meta / Referral | Lead Intake, Add Referral form |
| 14day_last_sent_step | Campaign bookmark | Hamza's 14-Day sequence |
| custom value self_service_sign_up_flow | https://2ndchancecs.getcredithelpnow.com/ | — |

## AI agents
- **General Support Bot** — Conversation AI, SMS, Auto-Pilot (LIVE).
- **Sales Bot v2** — agent id lLu31qOtqGeq1eFDbyK6, Mode Off. Prompt = setup pack Part 2 (`files/knowledge/claude/VA-3844 AI Sales Bot v2 - setup pack.md`). KB "2nd Chance Sales KB" (23 FAQs + Company & Pricing). Pricing: $200 First Work Fee, $100/month, Credit Hero Score $1 then $27.99/month.

## Gotchas
- Two bots can't share the same SMS deploy rule; plan the swap.
- Hamza's 14-Day sequence has no trigger and no auto-resume of its own: "pause" = remove from workflow; re-adding resumes via the bookmark router.
- "SMS Sequence – Sign Up" is superseded; never publish.
- Onboarding calendar slug starts with "bookwithusplumbing"; Referral Consultation slug shows "not valid".
- A2P custom value says "Business Management Consultant" (doesn't match credit repair). Noticed, not ours.
- GHL "No Data" on the domain verify page is a loading glitch: open via card ⋯ > Verify domain and wait ~20s.
- Inbound email to the reply subdomain creates contacts, and CRC-style automations can tag them `client` (happened 8 Dec).

## Calendars & booking links (checked 2026-12-09 via KHL synced copy of 8 Dec 21:51 UTC)
| Calendar | GHL ID | Booking URL | For |
|---|---|---|---|
| Referral Consultation (slug referral-consultation-KFCrl) | PIGmN6YuFW1GtREqEAXl | https://go.getcredithelpnow.com/widget/booking/PIGmN6YuFW1GtREqEAXl | Prospects: optional free consultation with Neil. Belongs in the 14-day campaign |
| Schedule Onboarding Call (slug starts "bookwithusplumbing…") | VDOtSQAsfKCFFMHRABtp | .../widget/booking/VDOtSQAsfKCFFMHRABtp (same domain assumed) | Signed clients only; redirects to secureclientaccess.com |
- Hamza's 14-Day emails Day 0 + Day 7 use `{{custom_values.prospect_booking_link}}`; its value is still the placeholder `[Booking URL]`. SMS touches and Day 3/11 emails have no booking link.
