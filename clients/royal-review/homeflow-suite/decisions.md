# HomeFlow Suite: decisions

## Naming conventions used
- Plugin: "HomeFlow Lead Sender" (settings page "HomeFlow Leads"); theme "HomeFlow Base", zips `homeflow-theme-<version>.zip`; kit `HomeFlow-Website-Kit.zip`.
- GHL workflow and tag names are the client's existing ones (see map.md); we don't rename them.
- Payload keys match the existing workflow: `cell_phone_number`, `number_of_dogs`, `clean_up_frequency`, `postal_code`.

### 2026-11-24 · Build on WordPress, not Royal Review's site builder — Why: client asked after approving scope v1; WordPress keeps sites SEO/AEO-friendly and lets AI cut build time. — Alternatives rejected: GHL funnel/site builder (scope v1).
### 2026-11-26 · Host on EasyWP, one site per client — Why: client's existing method ("easy, fast, cheap"). — Alternatives rejected: GHL WordPress hosting ($10/site/mo, could clone between sub-accounts) kept as an alternative only.
### 2026-11-26 · One HomeFlow base block theme + AI writes brand settings and page content — Why: AI-from-scratch zips gave inconsistent results; content baked into a theme can't be edited, isn't managed by SEO plugins and is wiped on re-upload. — Alternatives rejected: a fresh ChatGPT theme per client; Elementor/Angie/ZipWP/10Web builders.
### 2026-11-26 · Fluent Forms for the quote form — Why: client prefers it. — Alternatives rejected: other form builders; GHL form via LeadConnector (considered).
### 2026-11-27 · Rank Math (free) for SEO — Why: free local SEO and FAQ schema; client confirmed "Let's go with rank math" after asking about Yoast. — Alternatives rejected: Yoast (basic schema; Local SEO add-on paid).
### 2026-11-30 · Our own "HomeFlow Lead Sender" plugin sends leads — Why: Fluent Forms free has no webhooks, client won't buy form plugins, and WP Webhooks broke on EasyWP (`:81` port). — Alternatives rejected: Fluent Forms Pro webhooks, WP Webhooks.
### 2026-11-30 · Match the existing workflow's field names instead of editing the workflow — Why: every HomeFlow client works with no GHL changes. — Alternatives rejected: changing "HomeFlow: New Website/Webhook Lead Created".
### 2026-11-30 · Three form options: basic form (non-S&G), standard S&G plugin, Scooping R Us custom form — Why: recommended custom form for S&G clients and basic form for the rest; later the S&G plugin zip form proved it can sit on the page. — Alternatives rejected: building a new multi-step form (6–12+ h).
### 2026-12-08 · Playbook is client-facing — Why: client will share it with referral partners. — Alternatives rejected: internal draft with logins/notes (https://claude.ai/artifact/84yjyEwJbANn75Uy8q4fVs stays internal).
### 2026-12-08 · Build the kit from the live PF demo (theme 1.1.8 export) — Why: v1.1.8 existed only on that site; Downloads held 1.1.0. — Alternatives rejected: shipping 1.1.0. Note: export carries PF's pink/green, README says to restyle.
### 2026-12-09 · Ask the agency owner, not end clients, about backend access and settings — Why: he creates each EasyWP server and gives us admin; clients get limited access and are usually non-technical. — Alternatives rejected: asking scooper clients directly (as we did in VA-4035).
### 2026-12-09 · Get S&G plugin zips and licence keys from the support@homeflowsuite.com mailbox — Why: the owner gave us the shared inbox for exactly this. — Alternatives rejected: asking each client to forward emails.
