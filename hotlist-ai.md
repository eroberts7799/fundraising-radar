# The Boston AI hot list: the hottest AI startups in greater Boston

You are running LOCALLY on Ethan's Mac with full network access, headless. Do ALL the work yourself in
this one session: no subagents, no background tasks. The moment you end your turn the process exits,
so write `hotlist-ai.json` in the current directory before you stop.

## What Ethan wants
Ethan is moving home to Boston and looking for a job (partnerships, program management, product,
chief of staff, bizops, or a founding generalist seat; not sales). He asked for "a Bostons hottest
list of just the hottest AI startups ranked". This list is that: the 25 AI startups in the Boston
metro with the most momentum right now. It is separate from his any-industry hot list.

## What counts
- An AI startup: AI is the product or the core of it. Foundation and frontier model labs, AI agents
  and coding tools, AI applications for a specific industry (health, law, finance, science, defense,
  insurance, manufacturing), AI infrastructure and developer tools (training, inference, data,
  evaluation, security for AI), and robotics companies whose product is the AI model itself.
  A company that merely uses AI inside an ordinary product does not count.
- A startup: privately held, venture-backed or bootstrapped-and-growing, founded in roughly the last
  10 years, pre-seed through late stage. Not public, not acquired, not a subsidiary.
- Boston metro: headquartered in Boston, Cambridge, Somerville or the inner suburbs (Waltham,
  Watertown, Newton, Burlington, Lexington, Woburn, Needham, Quincy and the like). A company
  headquartered elsewhere with only a Boston office does not count. If the headquarters is disputed
  or split between Boston and another city, drop it.

## What "hot" means: momentum in the last 12 months, weighed together
1. Funding: a large or fast round, a big step-up, or top-tier investors, in the last 12 months.
2. Hiring: an active job board that is growing, especially non-engineering roles.
3. Traction: named customers, revenue figures, product launches, contracts.
4. Attention: sustained press, lists (Forbes AI 50, CB Insights AI 100, CNBC Disruptor, BostInno,
   Built In Boston), founder pedigree (MIT CSAIL, Harvard, Broad, ex-frontier-lab researchers).
A single huge round with nothing since ranks below steady evidence on several of these.
Include early companies too: a seed-stage lab with a notable team and round belongs if the evidence holds.

## How to find them (open the pages; do not rely on memory)
Search and read current sources: BostInno and Boston Business Journal AI and funding coverage, Built In
Boston (AI companies, startups to watch), The Boston Globe tech coverage, TechCrunch and Crunchbase
News (search AI with Boston, Cambridge, Somerville), Axios Pro Rata and Fortune Term Sheet deal lists,
Forbes AI 50 and CB Insights AI 100 filtered to Massachusetts, MIT News and The Engine spinouts,
Y Combinator's directory filtered to Boston and AI, and the portfolio news pages of Boston venture
firms (General Catalyst, Flybridge, Underscore, Pillar, Glasswing, Link Ventures, E14 Fund, Accomplice).
Cast wide first (collect 50 or more candidates), then verify and rank.

## Verify every entry
For each company you keep: open a dated source for the most recent round or news and confirm the
headquarters is in the Boston metro. If you cannot confirm either, drop it. Never include a figure
you did not read on a page this session. If their own careers page or job board loads, note whether
they are hiring and give its URL.

## Output: write hotlist-ai.json (overwrite), exactly this shape
{
  "generatedAt": "<ISO timestamp>",
  "startups": [
    {"rank": 1, "name": "", "what": "one plain line on what the company does, under 110 characters",
     "industry": "one of: Consumer health and fitness | Digital health and health AI | Medtech and devices | Sports and apparel | Defense tech | AI and software | Robotics and hard tech | Climate and energy | Fintech | Pharma, biotech and insurers | Health IT and large tech | Other",
     "why": "why it is hot, one plain sentence with the specifics: the round, the date, the investors, the customer or the growth",
     "stage": "pre-seed|seed|A|B|C|D+|growth", "amount": "most recent round and total raised",
     "investors": "", "founders": "names", "hq": "City, MA", "headcount": "rough size if a source gives it",
     "announced": "YYYY-MM-DD of the most recent round or the news you ranked it on",
     "url": "the dated source you opened", "hiring": true, "hiringUrl": ""}
  ]
}
Exactly 25 entries, rank 1 the hottest, no ties. Plain words in "what" and "why": no hype adjectives.
Bare clean URLs only. If you cannot verify 25, return fewer rather than pad.
