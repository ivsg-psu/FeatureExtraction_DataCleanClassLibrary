# Handoff — 2026-12-27 04:42 ET
Was doing: the first round of work after set-up (W002, W003, W001, W006, W008, W005); done as far as Sean's answers allow, tested with MATLAB R2025b.
State: the demo runs to its end on a fresh copy, on example data. 35 of 53 test scripts pass (24 of 52 before). Of the 18 that fail, 7 need LargeData and 11 are bugs B002 to B005.
Files touched (uncommitted): none after the last commit on branch `claude/2026-12-27-kit-add` (see git log)
Running now: nothing
Next step: B004, `Functions/fcn_DataClean_fillMissingsInGPSUnits.m:247` (two time lists of different lengths); it needs no answer from Sean.
Open questions: Q008 (the switched-off time checks); the choice from the list M1 to M10 (W001). The Kit's session asks both.
Waiting on the user: the same two
Gotchas found this session: MATLAB's run() changes the current folder, and the tests build paths from it: call scripts by name from the repo root. The test runner runs each %% section of a test apart, so every section sets its own inputs. `CLAUDE.md` still says the demo cannot finish, that cleanTime overwrites data, and that the README is about another repo: out of date, Sean's go-ahead asked.
Commit message ready: none
Context not carried over: the test scripts Claude wrote are in `Project_DataCleanClassLibrary\scratch\` (claudeRun_afterFixes.m runs everything, about 1 minute)
