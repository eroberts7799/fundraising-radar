# Fundraising Radar

A nightly agent that finds Boston-area startups that just raised money, and the open roles around them.

## How it runs

1. **03:30, agent.** `run.sh` starts Claude Code headless with the brief in `discover.md`. It reads the funding press, accelerator and investor portfolio pages, and SEC filings when the news is thin. It has to open each announcement or posting and confirm it before it can include it, then writes `verified-jobs.json`.
2. **Plain Python check.** The rest of `run.sh` validates the agent's output and drops any job or startup without a headquarters or verified office in the Boston metro. It does not trust the agent's own location tags for anything outside the list.
3. **Merge.** What survives merges into a running radar file that keeps the date each startup was first seen and my own status notes, which the agent can never overwrite.
4. **Email.** A second agent in the cloud reads the pushed file and sends the morning email, flagging anything announced in the last two weeks.

`hotlist.sh` runs weekly with `hotlist.md` and `hotlist-ai.md` to rank the 25 Boston startups with the most momentum, overall and in AI.

## What is not here

This is a code-only copy. The data files (jobs, startups, contacts), the logs and the list of specific companies I track are left out. `run.sh` expects a `.hub.env` with the dashboard URL and token, which is also not included.
