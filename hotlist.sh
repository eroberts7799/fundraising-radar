#!/bin/bash
# The Boston hot lists. `./hotlist.sh` ranks the 25 hottest startups in greater Boston, any industry;
# `./hotlist.sh ai` ranks the 25 hottest AI startups. Runs claude headless, validates the JSON and posts
# it to the dashboard. Weekly from run.sh (Mondays), or by hand.
set -uo pipefail
cd "$(dirname "$0")"
export PATH="$HOME/.local/bin:/opt/homebrew/bin:/usr/local/bin:/usr/bin:/bin"
set -a; . ./.hub.env; set +a
if [ "${1:-}" = "ai" ]; then F=hotlist-ai; Q="?list=ai"; else F=hotlist; Q=""; fi
export F
rm -f $F.json
$(command -v caffeinate >/dev/null && echo "caffeinate -i") claude -p "$(cat $F.md)" \
  --allowedTools "WebSearch,WebFetch,Bash(curl:*),Write,Read" \
  --disallowedTools "Agent,Task,Workflow,ScheduleWakeup" \
  --max-turns 150 > logs/$F.log 2>&1 || { echo "hot list: claude -p failed, see logs/$F.log" >&2; exit 1; }
python3 - <<'PY' || { echo "hot list: $F.json missing or malformed" >&2; exit 1; }
import json
import os
d = json.load(open(os.environ["F"] + ".json"))
s = d["startups"]
assert isinstance(s, list) and len(s) >= 10, "too few entries"
assert all(x.get("name") and x.get("url") and x.get("why") for x in s), "an entry lacks a name, source or reason"
print(f"hot list: {len(s)} startups")
PY
curl -fsS --max-time 60 -X POST -H "Authorization: Bearer $HUB_TOKEN" -H "content-type: application/json" \
  --data-binary @$F.json "$HUB_URL/api/outreach/hotlist$Q" && echo
