# Decisions: DataCleanClassLibrary
<!-- Kit v0.9. Append-only: add entries at the bottom; never edit an old one. To change a decision, add a new entry that says "supersedes D###". Decisions in the words of the person who made them. -->

## Entry format

```
## D### · YYYY-MM-DD HH:MM ET · <who decided>
<What was decided.>  ← <Q-ID or S-ID it answers, if any>
Why: <reason>
Affects: <W-IDs, files, skills>
```

---

## D001 · 2026-12-27 · Sean Brennan (sbrennan@psu.edu)
Set up this repo from Claude_BrennanStarterKit with profiles core, matlab.
Why: uniform behavior across projects.
Affects: CLAUDE.md, .claude/, Documents/Claude/.

## D002 · 2026-12-27 · Sean Brennan (passed on by the Kit's session; not in Sean's own words)
No private files in this repo (Never open: none). Project code DCLN, icon 🧼. MATLAB R2025b on this computer.
Why: answers to the Kit's set-up questions.
Affects: CLAUDE.md, CLAUDE.local.md.

*D003 to D007: Sean Brennan's answers in the Kit's chat, 2026-12-27, 4:22 to 4:26 AM, passed on to this repo by the Kit's session at 4:27 AM.*

## D003 · 2026-12-27 04:26 ET · Sean Brennan (passed on by the Kit's session)
The goals are correct results shown by tests, and a new user can install and run the repo from the README.  ← Q002
Affects: Goals in work_queue.md.

## D004 · 2026-12-27 04:26 ET · Sean Brennan (passed on by the Kit's session)
"A, but items in B are probably in need of import into A. The resulting answer will be a likely form of C - fixing both." So `script_demo_DataClean.m` is the main script. What `script_mainDataClean_mappingVan.m` does beyond it is listed and sent to the Kit before anything is moved.  ← Q003
Affects: W001.

## D005 · 2026-12-27 04:26 ET · Sean Brennan (passed on by the Kit's session)
This library stops needing TransformClassLibrary: its one test uses `fcn_DataClean_fillGPSENUFields`, and the demo's LiDAR step is handed to TransformClassLibrary by a request. TransformClassLibrary is released first.  ← Q004 (A)
Affects: W001, W003.

## D006 · 2026-12-27 04:26 ET · Sean Brennan (passed on by the Kit's session)
The two data files over 20 MB stay, as approved exceptions.  ← Q005 (A)
Affects: W007, style_exceptions.md.

## D007 · 2026-12-27 04:26 ET · the Kit's defaults, told to Sean Brennan
IMU units are inferred from the example data and marked as estimated (E). No other repo is read for now.  ← Q001, Q006
Affects: W009.

## D008 · 2026-12-27 ET, about 4:30 AM · Sean Brennan (clicked in this repo's chat)
"A: Yes, download them": the 8 libraries the demo installs, once, from github.com/ivsg-psu into the git-ignored `Utilities/`.  ← Q007
Why: the tests cannot run without them.
Affects: W001, W006.

## D009 · 2026-12-27 ET, about 4:29 AM · Sean Brennan (passed on by the Kit's session, Kit Q383 A and Q384 A)
M1 to M5 come into `script_demo_DataClean.m` as steps that run on a fresh copy; M6 to M9 as sections that run only when `LargeData/` is there and say when they are skipped. The batch menu (M10) is still used, stays in `script_mainDataClean_mappingVan.m` and is repaired there, tested on made-up files only.  ← the list M1 to M10
Note: decided before the branch of 2026-01-27 was found (Q009).
Affects: W012, W013.

## D010 · 2026-12-27 04:58 ET · Sean Brennan (passed on by the Kit's session, Kit Q389)
"Let's hold on code fixes until we have the other repos available as well, as a comparison between them all is going to be necessary."  ← Q009
By the Kit's message: D009 is on hold and will be asked again after the comparison; Q008 and Q011 wait too; what is done stays on Claude's branch.
Affects: all W-items.

## D011 · 2026-12-27 ET, about 4:58 AM · Sean Brennan (passed on by the Kit's session, Kit Q390 A)
Heights use Altitude plus GeoSep, as in TransformClassLibrary; applied only after the hold (D010).  ← Q010 (A)
Affects: W014.
