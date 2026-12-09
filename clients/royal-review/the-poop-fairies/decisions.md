# The Poop Fairies: decisions

## Naming conventions used
- "Home – Version 2" for the comparison page; private test page slug `sg-form-test`.
- S&G location slug in plugin URLs: `the-poop-fairies-llc-ftf8c`.

### 2026-12-01 · Put the S&G form on a private test page first — Why: no business was connected; the public demo would show an error. — Alternatives rejected: the live home page.
### 2026-12-03 · S&G zip form on a separate "Home – Version 2" — Why: client asked; she compares both. — Alternatives rejected: replacing the original home page.
### 2026-12-03 · Map pin on her Google listing on Home/Service Areas/Quote/Contact; city pages keep city maps — Why: her feedback about the red Clovis outline. — Alternatives rejected: county/city outline.
### 2026-12-09 · Make page 508 (V2) the front page instead of copying it into the old Home — Why: keeps the working S&G form and page id; old Home kept private and /home/ redirected so old links still work. — Alternatives rejected: deleting the old Home; rebuilding V2 into page 101.
### 2026-12-09 · DNS: ALIAS @ → ingress-florina.easywp.com, with two A records (63.250.43.136/.137) as the fallback — Why: matches EasyWP's screenshot; A records cover registrars without ALIAS. Only the @ record changes so her Google Workspace/Mailgun email keeps working. — Alternatives rejected: moving her nameservers (would risk email).
### 2026-12-03 · Style S&G pages with CSS only — Why: don't touch S&G settings or submit forms. — Alternatives rejected: changing plugin templates/settings.
