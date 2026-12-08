# GHL context packs

One folder per sub-account (or custom app) holding everything an agent needs to work on it without losing context: what's in the account, how it connects, what the client asked for, and what's done.

## Setup (once)
```bash
git init && git add . && git commit -m "context packs"
# push to a PRIVATE GitHub repo so any machine/agent can pull it
chmod +x scripts/new-client.sh
```

## New project
1. `scripts/new-client.sh "Agency Name" "Client Name" <locationId>`
2. Open Claude Code in this repo (or Claude with KHL connected) and paste `prompts/new-project.md` with the client brief attached.
3. Review the plan, then build.

## Move an old project in
1. `scripts/new-client.sh "Agency Name" "Client Name" <locationId>`
2. Paste `prompts/onboard-existing.md`, attaching old chats, Slack threads and notes.
3. Answer the `(?)` questions it gives you at the end. Commit.

## Every day
Use `prompts/session.md`. The agent reads the pack, does the work, and updates the pack. Commit after each session (`git commit -am "<client>: <what>"`).

## Structure
```
_template/          copied for each new sub-account
_template_agency/   AGENCY.md for each new agency
clients/INDEX.md    every agency + sub-account
clients/<agency>/AGENCY.md          shared rules for that agency
clients/<agency>/OPEN-QUESTIONS.md  unanswered (?) items
clients/<agency>/CREDENTIALS.md     logins/keys: LOCAL ONLY, git-ignored, never pushed
clients/<agency>/<subaccount>/
  AGENTS.md         read-first rules + quick facts   (CLAUDE.md points here)
  map.md            how everything connects
  status.md         done / doing / to do / blocked
  requests.md       client asks, dated, with source
  decisions.md      naming rules + why things are built this way
  log.md            one entry per session
  inventory/        GENERATED from the account — never hand-edit
prompts/            copy-paste prompts
scripts/            new-client.sh
```

## Custom apps
Put the same files in the app's own repo root (`AGENTS.md`, `map.md`, `status.md`, `requests.md`, `decisions.md`, `log.md`), plus `architecture.md`. Link the app repo from the sub-account's `map.md` and vice versa.
