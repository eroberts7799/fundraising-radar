# The Boston hot list: the hottest startups in greater Boston, any industry

You are running LOCALLY on Ethan's Mac with full network access, headless. Do ALL the work yourself in
this one session: no subagents, no background tasks. The moment you end your turn the process exits,
so write `hotlist.json` in the current directory before you stop.

## What Ethan wants
Ethan is moving home to Boston and looking for a job (partnerships, program management, product,
chief of staff, bizops, or a founding generalist seat; not sales). Separately from his health and
defense radar, he wants to "track the hottest startups in boston regardless of industry". This list
is that: the 25 startups in the Boston metro with the most momentum right now, in any sector.

## What counts
- A startup: privately held, venture-backed or bootstrapped-and-growing, founded in roughly the last
  10 years, pre-seed through late stage. Not public, not acquired, not a subsidiary.
- Boston metro: headquartered in Boston, Cambridge, Somerville or the inner suburbs (Waltham,
  Watertown, Newton, Burlington, Lexington, Woburn, Needham, Quincy and the like). A company
  headquartered elsewhere with only a Boston office does not count.
- Any industry: AI and software, robotics and hard tech, climate and energy, fintech, biotech,
  consumer, health, defense. Do not favor health or defense here. He already tracks those.

## What "hot" means: momentum in the last 12 months, weighed together
1. Funding: a large or fast round, a big step-up, or top-tier investors, in the last 12 months.
2. Hiring: an active job board that is growing, especially non-engineering roles.
3. Traction: named customers, revenue figures, product launches, contracts.
4. Attention: sustained press, lists (Forbes AI 50, CNBC Disruptor, BostInno, Built In Boston's
   best-places and startups-to-watch lists, YC top companies), founder pedigree.
A single huge round with nothing since ranks below steady evidence on several of these.

## How to find them (open the pages; do not rely on memory)
Search and read current sources: BostInno and Boston Business Journal funding coverage, Built In
Boston (startups to watch, recently funded), The Boston Globe tech coverage, TechCrunch and
Crunchbase News (search Boston, Cambridge, Somerville), Axios Pro Rata and Fortune Term Sheet deal
lists, PitchBook News, The Engine / MIT spinout news, Greentown Labs and MassRobotics members,
Y Combinator's directory filtered to Boston, and the portfolio news pages of Boston venture firms
(General Catalyst, Flybridge, Underscore, Pillar, .406, Glasswing, Accomplice, Bessemer's Boston
team). Cast wide first (collect 50 or more candidates), then verify and rank.

## Verify every entry
For each company you keep: open a dated source for the most recent round or news and confirm the
headquarters is in the Boston metro. If you cannot confirm either, drop it. Never include a figure
you did not read on a page this session. If their own careers page or job board loads, note whether
they are hiring and give its URL.

## Output: write hotlist.json (overwrite), exactly this shape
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
