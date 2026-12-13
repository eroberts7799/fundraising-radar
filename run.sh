#!/bin/bash
# Nightly (03:30, after the Claude session-limit reset at 03:00) local job discovery + verification. Runs claude headless with real
# network access, validates the output, marks which postings are NEW (never
# seen by this pipeline before), and pushes for the cloud mailer to read.
set -euo pipefail
cd "$(dirname "$0")"
export PATH="$HOME/.local/bin:/opt/homebrew/bin:/usr/local/bin:/usr/bin:/bin"

# What LinkedIn emailed Ethan lately (job alerts, hiring posts), for discover.md to read. Never fatal.
rm -f linkedin-alerts.json
if [ -f .hub.env ]; then
  ( set -a; . ./.hub.env; set +a
    curl -fsS --max-time 60 -X POST -H "Authorization: Bearer $HUB_TOKEN" "$HUB_URL/api/outreach/sync" >/dev/null
    curl -fsS --max-time 30 -H "Authorization: Bearer $HUB_TOKEN" "$HUB_URL/api/outreach/sync?days=3" -o linkedin-alerts.json ) \
    || echo "linkedin alerts pull skipped" >&2
fi

# caffeinate: 09-14/15 runs lost their API stream when the Mac idle-slept mid-run.
# --disallowedTools: 09-13/14/15 the model spawned background subagents, ended its
# turn "waiting" on them, and claude -p exited 0 without writing verified-jobs.json.
$(command -v caffeinate >/dev/null && echo "caffeinate -i") claude -p "$(cat discover.md)" \
  --allowedTools "WebSearch,WebFetch,Bash(curl:*),Write,Read" \
  --disallowedTools "Agent,Task,Workflow,ScheduleWakeup" \
  --max-turns 180 > logs/last-run.log 2>&1 || {
    echo "claude -p failed; keeping previous verified-jobs.json" >&2
    exit 1
  }

# ---- job-hub dashboard (https://job-hub-sigma.vercel.app, repo ~/job-hub) ----
# The dashboard owns people + touches since 2026-11-15. Pull them into people.json first so
# followUpsDue below (and the morning mail) reflects edits made there. Never fatal: on any
# failure the previous people.json is kept.
if [ -f .hub.env ]; then
  set -a; . ./.hub.env; set +a
  if curl -fsS --max-time 30 -H "Authorization: Bearer $HUB_TOKEN" "$HUB_URL/api/people" -o people.json.tmp \
     && python3 -c "import json,sys; d=json.load(open('people.json.tmp')); assert isinstance(d.get('people'), list) and d['people']"; then
    mv people.json.tmp people.json
  else
    rm -f people.json.tmp
    echo "job-hub: people pull failed; keeping previous people.json" >&2
  fi
fi

# Validate, then stamp firstSeenAt per job and newSinceLastRun at the top level.
python3 - <<'PY'
import json, datetime
d = json.load(open("verified-jobs.json"))
assert all(k in d for k in ("generatedAt", "jobs", "companies")), "missing keys"
d.setdefault("startups", d.pop("funding", []))
gen = d["generatedAt"][:10]
today = datetime.date.today().isoformat()
assert gen == today, f"stale generatedAt {gen}"
assert len(d["companies"]) >= 15, "company radar suspiciously small"  # tier-1 set alone is ~12

import re
ALLOWED = [
    # Boston only since 2026-10-22 (was six metros). Remote kept only with a verified Boston office.
    ("Boston",      r"boston|cambridge,? ma|somerville|waltham|needham|burlington,? ma|lexington,? ma|watertown|newton,? ma|quincy|woburn|bedford,? ma|framingham|marlborough|andover|acton|canton,? ma|natick|wellesley|brookline|medford|malden|chelsea,? ma|billerica|westwood|norwood|dedham|massachusetts|\bma\b"),
    ("Remote",      r"\bremote\b"),
]
NAMES = [n for n, _ in ALLOWED]
def metro_for(job):
    if job.get("metro") in NAMES:          # trust the model's tag when it is one of ours
        return job["metro"]
    loc = (job.get("location") or "").lower()
    for name, rx in ALLOWED:
        if re.search(rx, loc):
            return name
    return None
kept, dropped = [], []
for j in d["jobs"]:
    m = metro_for(j)
    if m is None:
        dropped.append(f'{j["company"]} - {j["title"]} ({j.get("location")})')
        continue
    if m == "Remote":
        offices = [o for o in (j.get("officeMetros") or []) if o in NAMES and o != "Remote"]
        if not offices:
            dropped.append(f'{j["company"]} - {j["title"]} (remote, no verified office in a target metro)')
            continue
        j["officeMetros"] = offices
    j["metro"] = m
    j["boston"] = (m == "Boston")
    kept.append(j)
d["jobs"] = kept
d["droppedOutsideTargetMetros"] = len(dropped)
for x in dropped: print("  DROPPED (outside target metros):", x)

try:
    seen = json.load(open("seen-jobs.json"))
except FileNotFoundError:
    seen = {}
now = datetime.datetime.now().astimezone().isoformat(timespec="seconds")
new = []
for j in d["jobs"]:
    u = j["url"].split("?")[0].rstrip("/")
    if u not in seen:
        seen[u] = {"firstSeenAt": now, "company": j["company"], "title": j["title"]}
        new.append(u)
    j["firstSeenAt"] = seen[u]["firstSeenAt"]
    j["isNew"] = u in new
d["lastRunAt"] = now
d["newSinceLastRun"] = new

# ---- startup radar: persistent, accumulating, user-editable status ----
try:
    radar = json.load(open("startup-radar.json"))
except FileNotFoundError:
    radar = {}
new_startups = []
for st in d.get("startups", []):
    key = re.sub(r"[^a-z0-9]+", "-", (st.get("name") or "").lower()).strip("-")
    if not key:
        continue
    hq_ok = st.get("hqMetro") in NAMES and st.get("hqMetro") != "Remote"
    off = [o for o in (st.get("officeMetros") or []) if o in NAMES and o != "Remote"]
    if not (hq_ok or off):
        print("  DROPPED startup (no target-metro HQ/office):", st.get("name"), st.get("hq"))
        continue
    prev = radar.get(key, {})
    entry = {**prev, **st}
    entry["firstSeenAt"] = prev.get("firstSeenAt", now)
    entry["lastSeenAt"] = now
    entry["status"] = prev.get("status", "")          # Ethan edits this by hand; never overwritten
    if key not in radar:
        new_startups.append(st.get("name"))
    radar[key] = entry
d["startupRadar"] = sorted(radar.values(), key=lambda e: e.get("firstSeenAt", ""), reverse=True)
# ---- follow-up cadence: who Ethan owes a touch today (people.json, 10-day clock) ----
import sys as _sys; _sys.path.insert(0, ".")
try:
    import people as _people
    d["followUpsDue"] = _people.due_list(_people.load())
    d["cadenceDays"] = _people.load().get("cadenceDays", 10)
except Exception as e:
    print("  people.json cadence skipped:", e)
    d["followUpsDue"] = []
for f in d["followUpsDue"]: print("  FOLLOW-UP DUE:", f["name"], "-", f["company"], "since", f["dueSince"])

d["newStartups"] = new_startups
for n in new_startups: print("  NEW STARTUP:", n)
json.dump(radar, open("startup-radar.json", "w"), indent=1, ensure_ascii=False, sort_keys=True)
json.dump(d, open("verified-jobs.json", "w"), indent=1, ensure_ascii=False)
json.dump(seen, open("seen-jobs.json", "w"), indent=1, sort_keys=True)
print(f"OK: {len(d['jobs'])} jobs ({len(new)} new), {len(d['companies'])} companies, {len(d['startupRadar'])} startups on radar ({len(new_startups)} new)")
for u in new: print("  NEW:", seen[u]["company"], "-", seen[u]["title"])
PY

# Push tonight's feed into the dashboard. It writes only feed fields there; Ethan's statuses,
# notes and touches are never overwritten. Never fatal: the mailer does not depend on it.
if [ -n "${HUB_URL:-}" ]; then
  curl -fsS --max-time 60 -X POST -H "Authorization: Bearer $HUB_TOKEN" -H "content-type: application/json" \
    --data-binary @verified-jobs.json "$HUB_URL/api/ingest" && echo \
    || echo "job-hub: ingest failed; dashboard will show a stale feed" >&2
fi

# The Boston hot list (hottest startups, any industry) is refreshed once a week, on Mondays. Never fatal.
if [ "$(date +%u)" = "1" ]; then ./hotlist.sh || echo "hot list refresh failed; the dashboard keeps last week's list" >&2; fi
if [ "$(date +%u)" = "1" ]; then ./hotlist.sh ai || echo "AI hot list refresh failed; the dashboard keeps last week's list" >&2; fi

git add verified-jobs.json seen-jobs.json startup-radar.json people.json
git commit -m "verified jobs $(date +%Y-%m-%d)" || echo "no changes"
# 12-02..04: one commit pushed from another clone on 12-01 made every nightly push fail
# (non-fast-forward) and the mailer went stale. This Mac's run is the source of truth for
# these data files, so on a rejected push absorb the remote history, keep ours, and retry.
git push origin main || {
  echo "push rejected; merging origin/main (keeping local data) and retrying" >&2
  git fetch origin main
  git merge -s ours --no-edit origin/main
  git push origin main
}
