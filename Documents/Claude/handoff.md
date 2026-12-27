# Handoff — 2026-12-27 05:47 ET
**HOLD: no code fixes, no move of M1 to M10, no template work, until Sean has chosen the direction (D010, Q012).**
Was doing: W011, the comparison of this library with LoadRawDataToMATLAB and TimeClean; revised with both receipts, read only: `Documents/Documentation_DataCleanClassLibrary_BranchComparison.md` (summary, three directions, direction A in six steps with tests, table of sensors, table of functions).
State of the code on this branch: the demo runs on a fresh copy, on example data; 35 of 53 test scripts pass (7 failures need LargeData, 11 are bugs B002 to B005); the batch menu works on made-up files but gives no cleaned file until B002 is repaired.
Files touched (uncommitted): none after the last commit on branch `claude/2026-12-27-kit-add` (see git log)
Running now: nothing
Next step: when Sean has answered Q012, then Q013, plan step 1 of the direction (one meaning of `ROS_Time`); for direction A the steps are in the comparison file. Decided already: heights use Altitude plus GeoSep (D011).
Open questions: Q012 first, then Q013; Q008 and Q011 on hold
Waiting on the user: Q012 and Q013 (asked by the Kit); in this repo's chat, the go-ahead to correct the outdated lines of `CLAUDE.md`, and the Templates folder on the list in `CLAUDE.local.md`
Gotchas found this session: `ROS_Time` has two meanings on main itself, and some loaders leave it in nanoseconds. LoadRawDataToMATLAB stops on most sensors since v2025_11_24. The hashes of its first commit match no version here. Author names in git may be students' names: only Sean and X. Cao are written into files. MATLAB's run() changes the current folder: call scripts by name from the repo root.
Commit message ready: none
Context not carried over: Claude's scripts are in `Project_DataCleanClassLibrary\scratch\` (claudeRun_match.m, then claudeRun_compare3.m with compare3_text.md, rebuild the comparison file and overwrite hand edits in it; claudeRun_match7.m: the first-commit hashes; claudeRun_afterFixes.m: demo and all tests; claudeRun_menu.m: the batch menu)
