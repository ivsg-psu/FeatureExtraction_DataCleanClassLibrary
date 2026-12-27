# Handoff — 2026-12-27 05:07 ET
**HOLD: no code fixes, no move of M1 to M10, no template work, until Sean has compared this repo with the others (D010).**
Was doing: W011, the comparison of `main` with Sean's branch of 2026-01-27; written, read only: `Documents/Documentation_DataCleanClassLibrary_BranchComparison.md`.
State of the code on this branch: the demo runs on a fresh copy, on example data; 35 of 53 test scripts pass (7 failures need LargeData, 11 are bugs B002 to B005); the batch menu works on made-up files but gives no cleaned file until B002 is repaired.
Files touched (uncommitted): none after the last commit on branch `claude/2026-12-27-kit-add` (see git log)
Running now: nothing
Next step (W011): when the Kit says that the function lists of LoadRawDataToMATLAB and TimeClean are both in this repo's requests mailbox, complete the comparison file, read only:
- one column per repo in place of "Other repos" (name there, file, last change, active or not, called or not);
- at the end: 1. functions in only one repo; 2. functions under two names, matched by name and by what they do, each marked sure or guess; 3. functions in several repos, with the date of the last change in each; 4. X. Cao's functions that are only on `main`: does another repo have them; 5. a short proposal for the direction, lettered, with its weakest point, for the Kit to put to Sean;
- the same name can hide different code: say so for the pairs that matter, and list what must be compared line by line. The other repo's session sends its version by a request; its folder is not read from here.
After that Sean chooses the base, and M1 to M10 are asked again. Decided already, for after the hold: heights use Altitude plus GeoSep (D011).
Open questions: Q008, Q009, Q011, all on hold
Waiting on the user: the comparison of the repos; in this repo's chat, the go-ahead to correct the outdated lines of `CLAUDE.md`, and the Templates folder on the list in `CLAUDE.local.md`
Gotchas found this session: look at all branches (`git branch -a -vv`, `git log --all`) before working on `main`. MATLAB's run() changes the current folder: call scripts by name from the repo root. The test runner runs each %% section of a test apart. `CLAUDE.md` still describes faults that are fixed.
Commit message ready: none
Context not carried over: Claude's test scripts are in `Project_DataCleanClassLibrary\scratch\` (claudeRun_afterFixes.m: demo and all tests; claudeRun_menu.m: the batch menu; claudeRun_compare.m: rebuilds the comparison, and overwrites entries typed into it by hand)
