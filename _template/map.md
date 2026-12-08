# System map — {{SUBACCOUNT_NAME}}

_The mental map: how the parts connect. Keep it short and current. Last reviewed: {{DATE}}_

## Lead flows
_One block per way a lead enters the system._

### Flow: _e.g. Facebook lead ad_
```
FB Lead Form "Free Consult"
  → Workflow "01 | New Lead | FB"   (adds tag: src-fb, lead-new)
  → Opportunity: Pipeline "Sales" → stage "New Lead"
  → SMS + email nurture (Workflow "02 | Nurture | 7 day")
  → Calendar "Consultation" booked → Workflow "03 | Appt Booked"
       → stage "Booked", removes from nurture
```

## Pipelines
| Pipeline | Stages (in order) | What moves a contact between stages |
|---|---|---|
| | | |

## Key tags
| Tag | Meaning | Added by | Used by |
|---|---|---|---|
| | | | |

## Key custom fields / values
| Field | Purpose | Set by |
|---|---|---|
| | | |

## Integrations & outside systems
_Zapier, webhooks, Stripe, custom app endpoints, A2P/phone numbers, email domain._

## Custom app (if any)
_Repo link, what it does, which GHL data it reads/writes, how it authenticates._

## Gotchas
_Things that will bite the next person. e.g. "Workflow 05 is a duplicate kept for old contacts — don't edit."_
