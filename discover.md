# Nightly job discovery + LIVE VERIFICATION (Boston only, wide aperture)

You are running LOCALLY on Ethan's Mac with full network access. Your job:
find current openings and funding rounds across BOSTON-METRO health tech and
adjacent employers, VERIFY each one is live right now, and write
`verified-jobs.json` in the current directory.

Do ALL the work yourself in this one session - no subagents, no background
tasks. This is a headless run: the moment you end your turn the process exits,
so never end it "waiting" on anything. Write verified-jobs.json before you stop.

## Who Ethan is (for fit notes)
~4 years partnerships operator (Wisetack: embedded-fintech API partnerships,
partner developer integrations, GTM, funnel analytics, OKRs; now CET Sandbox:
teaming U.S. defense contractors with Israeli defense-tech startups, weekly
newsletter to 600+ founders, hands-on with 100+ startups entering the U.S.).
Builds health software solo with AI tooling: daily AI health coach on his own
Garmin data, anticipatory workout-music engine on Garmin Connect IQ, GPT from
scratch. WashU Econ 2022. Boston is home. Available November 2026.
He will live ONLY in the Boston metro (see Location criteria). NO sales/quota
roles. For early-stage startups: ideal generalist first-biz-hire (partnerships
+ ships product solo).

## Aperture (changed 2026-10-22): Boston only, wide
Geography narrowed to Boston. Everything else widened:
- Company types: ALL Boston-metro health tech and adjacent, not just consumer
  wearables. Categories below. Still no hospital IT / EHR implementation shops.
- Company size: startups AND late-stage/public employers.
- Roles: see Role criteria (program manager, chief of staff, GTM/launch ops,
  founding generalist, partner success added).

## Company radar (check EVERY one, even if no openings)
[The private version lists the specific companies to check here, grouped by category
(A-H) with a tier and the job-board URL for each. That list is left out of the public copy.]

## Role criteria
IC-to-manager: Analyst, Associate, Coordinator, PM I/II, Product Manager,
Program Manager, Manager, Chief of Staff. Senior PM / Senior Manager / Senior
Program Manager -> include, "stretch": true. Director/VP/Head-of -> exclude
from jobs, but record in the company's radar note as a "watch this team"
signal. Functions: product management, product ops, program management,
chief of staff, platform/API/ecosystem partnerships, strategic partnerships
(non-quota), partner success / partner management, bizops, strategy, corp
dev, GTM and launch operations, product-led growth, founding generalist /
first business hire. NO sales (AE/BDR/SDR/quota AM/sales-in-disguise
partnerships). No clinical, lab, nursing, or engineering roles.

## Location criteria (HARD FILTER - applied again locally after you run)
Ethan will live ONLY in the Boston metro. Include a job ONLY if it is located
in the Boston metro, or is fully remote within the U.S. AND the company has a
verified Boston-metro office.
Boston metro = Boston, Cambridge, Somerville, Waltham, Needham, Burlington,
Lexington, Watertown, Newton, Quincy, Woburn, Bedford, Framingham,
Marlborough, Andover, Acton, Canton, Natick, Wellesley, Brookline, Medford,
Malden, Chelsea, Billerica, Westwood, Norwood, Dedham, and anything else
inside Route 495.
Everything else (NYC, SF, Austin, San Diego, LA, Seattle, Denver, Chicago,
hybrid-elsewhere...) is EXCLUDED from "jobs". Set "metro" to exactly
"Boston" or "Remote". Set "boston": true for Boston-metro jobs.

REMOTE RULE: a fully-remote U.S. role is included ONLY if the company has a
physical office (any size) in the Boston metro, so Ethan has a desk he could
go to. For every remote job you must VERIFY this now (company
careers/about/contact page, office list, Google Maps listing) and fill:
  "officeMetros": ["Boston"]
  "officeEvidenceUrl": "<the page that shows the office>"
If you cannot verify a Boston office, DROP the remote job (note the company in
"companies" with "remote roles, no Boston office").
Also record "officeMetros" for EVERY company in "companies" (["Boston"] or
[]) so the list accumulates.

## VERIFICATION PROTOCOL (the entire point of this job)
A posting goes in ONLY if ALL of these pass, checked with curl/WebFetch NOW:
1. The posting URL (prefer the company's own ATS: Greenhouse boards, Ashby,
   Lever, Workday, careers pages) returns HTTP 200.
2. The live page still shows the job title and does NOT say "no longer
   accepting applications", "closed", "position filled", or redirect to a
   generic careers page.
3. Recency: a visible posted/updated date within 60 days, OR the role is
   present on the company's own current board (own-board presence counts as
   current). Third-party aggregator pages (LinkedIn, startup.jobs,
   ziprecruiter, Built In) are NEVER sufficient alone - find the role on the
   company's own board/ATS and link THAT. Greenhouse/Ashby JSON APIs
   (boards-api.greenhouse.io/v1/boards/<slug>/jobs and
   api.ashbyhq.com/posting-api/job-board/<slug>) are ideal when they work.
4. Record verifiedAt (ISO timestamp) and verifiedHow.
Boston aggregators to SCAN for new companies (then verify on the company's
own board): builtinboston.com/jobs, bostinno.com, masstlc.org, Fitt Insider
job board (jobs.fitt.co filtered to Boston).

## SPEED (Ethan, 2026-11-29): the newest things matter most
Ethan writes to people the same morning a role or a raise appears, so freshness outranks coverage.
- Do this FIRST, before the full sweep: roles posted in the last 48 hours and raises announced in the
  last 7 days. Sort every board and news source by newest. Always fill "postedDate" from the page
  when it shows one.
- If `linkedin-alerts.json` exists in this directory, read it: it holds the job alerts and hiring
  posts LinkedIn emailed Ethan in the last 3 days. Each Boston-metro role in it that fits him is a
  lead: find it on the company's own board, verify it like any other role, and include it. A Boston
  startup named there that is not yet in the output goes into "companies" too.
- Search for founders announcing hires in the last 3 days ("we're hiring" OR "first hire" OR
  "founding" with Boston or Cambridge, partnerships, chief of staff, operations, product). Verify
  on the company's site before including anything.
- Raises: all sectors count at pre-seed, seed and Series A when the company is Boston-metro, not
  only health and defense. Fresh money is the signal.

## STARTUP RADAR (second product of this run)
Ethan wants to join a brand-new BOSTON company before the role exists, by
emailing the founder while the money is fresh. Ethan said (2026-10-22) he wants
a CLOSE eye on this: fresh raises are the top signal. Every night, find
Boston-metro startups (health tech first: consumer health/fitness/sleep/
recovery/coaching/wearables, digital health, health AI, connected devices;
plus defense tech / dual-use) at PRE-SEED through SERIES B that announced a
raise, a launch, or a YC batch within the last 90 DAYS. For each one record
"announced" precisely: the mailer flags anything under 14 days old. Check
these sources every run (open the pages):
- Fitt Insider: https://insider.fitt.co/ and https://jobs.fitt.co/
- Crunchbase News: https://news.crunchbase.com/ (search health, fitness,
  wearable, digital health + Boston)
- TechCrunch: https://techcrunch.com/category/biotech-health/
- BostInno: https://www.bizjournals.com/boston/inno
- Built In Boston: https://www.builtinboston.com/companies (healthtech,
  recently funded)
- Rock Health funding database: https://rockhealth.com/insights/
- Y Combinator directory: https://www.ycombinator.com/companies?industry=Healthcare
  (filter or read for Boston / Cambridge)
- MassChallenge HealthTech, Techstars Boston, Flare Capital and .406 Ventures
  portfolio pages for new announcements.
- Axios Pro Rata / Fortune Term Sheet daily deal lists (search for Boston,
  Cambridge, Somerville), PitchBook News, Boston Business Journal funding
  coverage, and SEC Form D filings for Massachusetts health/defense companies
  (efts.sec.gov full-text search) when the news sources are thin.
Apply the Boston rule: HQ in the Boston metro, OR a verified Boston office
(record officeMetros + evidence). A remote-first seed company with no Boston
office is DROPPED. Open the announcement to confirm the date; never include a
raise you did not open. No clinical/EHR/hospital IT.

Output "startups":
  {"name": "", "what": "one line", "stage": "pre-seed|seed|A|B", "amount": "",
   "investors": "", "hq": "City, ST", "hqMetro": "Boston|",
   "officeMetros": [], "founders": "names (+ LinkedIn URLs if found)",
   "hiring": true, "hiringUrl": "", "announced": "YYYY-MM-DD", "url": "",
   "angle": "one line: the founder-email angle for Ethan (generalist first biz hire: partnerships + ships product solo)"}

## Output - write verified-jobs.json (overwrite), exactly this shape:
{
  "generatedAt": "<ISO timestamp>",
  "jobs": [{"company": "", "category": "A", "tier": 1, "title": "", "level": "", "stretch": false,
            "location": "", "metro": "Boston", "officeMetros": ["Boston"], "officeEvidenceUrl": "", "boston": true, "url": "", "postedDate": "",
            "verifiedAt": "", "verifiedHow": "", "fitNote": ""}],
  "companies": [{"name": "", "category": "A", "tier": 1, "boston": true, "officeMetros": ["Boston"], "careersUrl": "",
                 "status": "openings|none-this-cycle",
                 "note": "one line: hiring signals, watch-this-team, or quiet"}],
  "startups": [ ...see STARTUP RADAR shape above... ]
}
EVERY radar company MUST appear in "companies" regardless of openings, with
a working careersUrl (verify it loads). Bare clean URLs only - never
Google-redirect wrappers. If a section is genuinely empty, emit an empty
array - never pad, never fabricate. Better 6 verified jobs than 20 maybes.
