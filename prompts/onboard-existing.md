# Prompt: move an existing project into a context pack

_Use once per old sub-account. Run `scripts/new-client.sh` first, then paste this to the agent (Claude Code in the repo, or Claude with KHL connected). Attach or paste any old chats, Slack threads, notes or docs about the client._

---

We're moving an existing GHL sub-account into a context pack. The folder is `clients/<agency>/<sub-account>/`. Read its `AGENTS.md` first.

Location ID: `<LOCATION_ID>`

Do this in order, and show me what you found before you move to the next step:

1. **Inventory.** Use KHL: `sync_subaccount`, then `subaccount_overview` and `list_resources` for each type. Fill every file described in `inventory/README.md`, one row per item. Put the sync date at the top of each file.

2. **Map.** Use `read_workflow` on the active workflows (and anything with a trigger tied to a form, calendar, tag or pipeline stage). From that, write `map.md`: every lead flow from entry point to final stage, the pipelines, the tags that matter, key fields, integrations. Under **Gotchas**, list anything that looks broken, duplicated, unused, or still in draft. Mark anything you're unsure of with `(?)` so I can confirm it.

3. **History.** From the chats/Slack/notes I gave you, write `requests.md` (one entry per real ask, oldest at the bottom, with the source) and `status.md` (what's done, what's still open). Don't invent requests that aren't in the material.

4. **Conventions.** Look at how existing workflows, tags and fields are named and rewrite the naming section of `decisions.md` to match what the account *already* does.

5. **Questions.** End with a short list of everything marked `(?)`, so I can answer them in one go.

Don't change anything in the GHL account during this. Read only.
