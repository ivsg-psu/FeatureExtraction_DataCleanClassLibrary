# Handoff — 2026-12-27 04:48 ET
Was doing: W013, the batch menu: repaired and tested on made-up files; it gives no cleaned file until B002 is repaired. W012 (moving M1 to M9 into the demo) is not started, because Sean's unmerged branch of 2026-01-27 removes or moves most of the functions it needs (Q009). The switched-off time checks are left as they are (Q008).
State: the demo runs on a fresh copy, on example data; 35 of 53 test scripts pass (7 of the 18 failures need LargeData, 11 are bugs B002 to B005).
Files touched (uncommitted): none after the last commit on branch `claude/2026-12-27-kit-add` (see git log)
Running now: nothing
Next step: when Q009 is answered: A or C, compare the two branches and list what carries over; B, move M1 to M9 into the demo (faults of M3 and M9 are settled, see Item notes W001).
Open questions: Q009 first (which branch is the base), then Q008 (switched-off time checks), Q010 (heights), Q011 (two menu choices). The Kit's session asks them.
Waiting on the user: Q008 to Q011
Gotchas found this session: look at all branches (`git branch -a -vv`, `git log --all`) before working on `main`: the set-up missed Sean's branch. MATLAB's run() changes the current folder: call scripts by name from the repo root. The test runner runs each %% section of a test apart. `CLAUDE.md` still describes faults that are fixed; Sean's go-ahead to correct it is asked.
Commit message ready: none
Context not carried over: Claude's test scripts are in `Project_DataCleanClassLibrary\scratch\` (claudeRun_afterFixes.m runs everything, about 1 minute)
