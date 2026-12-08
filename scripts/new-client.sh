#!/usr/bin/env bash
# Create a new context pack from the template.
# Usage: scripts/new-client.sh "<agency>" "<sub-account name>" [location_id]
set -euo pipefail

if [ $# -lt 2 ]; then
  echo 'Usage: scripts/new-client.sh "<agency>" "<sub-account name>" [location_id]'
  exit 1
fi

AGENCY="$1"
SUB="$2"
LOC="${3:-TBD}"
DATE="$(date +%Y-%m-%d)"

slug() { echo "$1" | tr '[:upper:]' '[:lower:]' | sed -E 's/[^a-z0-9]+/-/g; s/^-|-$//g'; }

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
DEST="$ROOT/clients/$(slug "$AGENCY")/$(slug "$SUB")"

if [ -e "$DEST" ]; then
  echo "Already exists: $DEST"
  exit 1
fi

AGDIR="$ROOT/clients/$(slug "$AGENCY")"
if [ ! -f "$AGDIR/AGENCY.md" ]; then
  mkdir -p "$AGDIR"
  sed "s|{{AGENCY}}|$AGENCY|g" "$ROOT/_template_agency/AGENCY.md" > "$AGDIR/AGENCY.md"
  echo "Created $AGDIR/AGENCY.md (new agency)"
fi
INDEX="$ROOT/clients/INDEX.md"
if [ ! -f "$INDEX" ]; then
  printf '# Client index\n\n| Agency | Sub-account | Location ID | Folder | Status | Last worked |\n|---|---|---|---|---|---|\n' > "$INDEX"
fi
echo "| $AGENCY | $SUB | $LOC | clients/$(slug "$AGENCY")/$(slug "$SUB")/ | New | $DATE |" >> "$INDEX"

mkdir -p "$DEST"
cp -R "$ROOT/_template/." "$DEST/"

# Fill placeholders (works on macOS and Linux)
find "$DEST" -type f -name '*.md' | while read -r f; do
  sed -i.bak \
    -e "s|{{AGENCY}}|$AGENCY|g" \
    -e "s|{{CLIENT_NAME}}|$SUB|g" \
    -e "s|{{SUBACCOUNT_NAME}}|$SUB|g" \
    -e "s|{{LOCATION_ID}}|$LOC|g" \
    -e "s|{{DATE}}|$DATE|g" "$f"
  rm -f "$f.bak"
done

# So Claude Code picks up the rules too
echo "See AGENTS.md in this folder (and ../AGENCY.md) — read them before doing anything." > "$DEST/CLAUDE.md"

echo "Created $DEST"
echo "Next: open prompts/ and use new-project.md or onboard-existing.md"
