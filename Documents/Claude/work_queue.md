# Work queue: DataCleanClassLibrary   (updated 2026-12-27)
Next IDs: Q007 · S001 · W009 · D003 · T001 · B001 · L001 · R001
<!-- Kit v0.9. The kit's startup hook shows Claude this file from the top down to the Item notes, Finished or Done section, each line cut at about 260 characters: keep the important parts near the top, and every card shown (the start-up text ends with "cut for length" when it is not; long sections go below Item notes). The priorities are cards: skill session-handoff and its cards.md (template, fields, rules; Kit W084). Claude updates the ID ledger in the same edit that assigns an ID. -->

## Goals
*Two to five goals: what will be true, for whom, and what shows it is reached. Every card names one. Claude drafts them marked (draft); the user confirms.*
- **G1 (draft) Anyone in the group can copy this repo, run the demo and the test suite, and trust the result.** Done when: both run to the end on a fresh copy, and `git status` shows no changed file afterwards.
- **G2 (draft) Other repos can use this library as a release with a clear list of what it needs.** Done when: a release exists, and every function it calls is in it or in a listed release.
- **G3 (draft) A new reader learns from the README what this library does and how to start.** Done when: every line of the README is about this repo and agrees with the code.

## Names
*Names a cold reader (who knows the user's projects but not this session) would not know.*
- **Test runner**: `Functions/script_test_all_functions.m`, which finds and runs the test scripts.
- **LargeData**: the git-ignored folder for parsed van recordings; it does not exist on this computer yet.
- **TransformClassLibrary**: another IVSG repo, for coordinate transforms between the van's sensors.

## Priorities
*As of: 2026-12-27 04:16*
*One card per topic, its open W- and T-items inside, ranked in the user's order (#1 first); 7 cards or fewer recommended. Only this repo's own work. Fields and rules: skill session-handoff, cards.md.*

### #1 The demo and the tests run on a fresh copy and change no tracked file
*Everything here was found by reading; nothing was run. The demo needs data that is not in the repo, and one cleaning function can overwrite a tracked example file.*
- **Status:** Now
- **Goal:** G1
- **What:** Settle each suspected fault with a small test, then fix it.
- **Why:** Until the demo and tests run cleanly, no other change to the library can be checked.
- **How:** Work in a scratch copy first, so that a test cannot change the tracked data.
- **Then:** Claude runs the full test suite and records what fails.
- **Next by:** Claude
- **Next:** Fix W002 first, since any test run can trigger it.
- **Sean's part:** Light: say which script is the main one (Q003), 1 minute
- **Duration:** Claude 60 min, Sean 1 min
- **Can start:** now
- **As of:** 2026-12-27 04:16
- **W-items:**
  - W002 (Claude, now): cleaning time no longer overwrites a tracked example file; next: switch off the save at `Functions/fcn_DataClean_cleanTime.m:671`
  - W001 (Claude, now): the demo runs to its end on a fresh copy; next: the three small tests in Item notes
  - W006 (Claude, now): every test script is run, or says why not; next: list the tests that need LargeData and the three without a matching function

### #2 The library's needs are listed and current, with no loop between repos
*The demo calls a transform function that no installed library supplies, and this repo holds transform functions of its own. Library versions are listed in four places.*
- **Status:** Now
- **Goal:** G2
- **What:** Remove the need for a transform library from this one, and keep one list of library versions.
- **Why:** Two libraries that need each other each take two releases to update.
- **How:** Replace the one use of the local transform function by this library's own function that does the same conversion.
- **Then:** Sean decides about a first release.
- **Next by:** Sean
- **Next:** Answer Q004 (where the transform functions belong).
- **Sean's part:** Light: one choice, 2 minutes
- **Duration:** Claude 45 min, Sean 2 min
- **Can start:** now
- **As of:** 2026-12-27 04:16
- **W-items:**
  - W008 (Claude, now): calls of a DebugTools function that will stop working are replaced (request REQ_DebugTools_W055); next: write the receipt, then replace the 4 calls
  - W003 (Sean, light): the transform functions are in the right repo; next: Q004
  - W004 (Claude, now): library versions are listed once; next: compare the four lists

### #3 The README describes this repo
*Most of the README is copied from the point-to-point association repo.*
- **Status:** Now
- **Goal:** G3
- **What:** Replace the copied text by this library's own purpose, installation, demo and function list.
- **Why:** A new reader is sent to another repo's address and to functions that do not exist here.
- **Next by:** Claude
- **Next:** Draft the new text for Sean's review, keeping the data-transfer tables as they are.
- **Sean's part:** Light: review the draft, 10 minutes
- **Duration:** Claude 45 min, Sean 10 min
- **Can start:** now
- **As of:** 2026-12-27 04:16
- **W-items:**
  - W005 (Claude, now): every README line is about this repo; next: draft; the wrong lines are in Item notes

### #4 The repo holds only files that belong in it
*Small clean-ups that change no code.*
- **Status:** Now
- **Goal:** G2
- **What:** Settle the two data files over 20 MB, stray system files, and copies of functions.
- **Why:** They make every download larger, and copies can drift apart unseen.
- **Next by:** Sean
- **Next:** Answer Q005 (the two large files).
- **Sean's part:** Light: one choice, 1 minute
- **Duration:** Claude 20 min, Sean 1 min
- **Can start:** now
- **As of:** 2026-12-27 04:16
- **W-items:**
  - W007 (Sean, light): large, stray and doubled files are settled; next: Q005; the list is in Item notes

## Waiting on the user
*Only what is still undecided or untested; answered items come off as soon as they are read. A BUG answer closes the test and the fix becomes a card.*
### Questions
*Self-contained: files, items, options (recommended first), what each leads to. Asked by the Kit's session in its chat, not here.*
- **Q001** Which units do the IMU fields use (XAccel, YAccel, ZAccel, XGyro, YGyro, ZGyro)? `Functions/fcn_DataClean_initializeDataByType.m:215-227` states none. A: m/s^2 and rad/s. B: others (Sean names them). C: not known; Claude looks at example data to infer them.
- **Q002** Are the three draft goals right: G1 demo and tests run cleanly, G2 a release with a clear list of needs, G3 a README about this repo? A: yes, in this order. B: yes, another order. C: change them (Sean says how).
- **Q003** Which script is the main one to keep working? A: `script_demo_DataClean.m` (newest, May 2025). B: `script_mainDataClean_mappingVan.m` (longer, with all revision notes). C: both.
- **Q004** Where do the transform functions belong? A: this library stops needing them: its one test that uses `fcn_Transform_convertLLA2ENU` uses its own `fcn_DataClean_fillGPSENUFields` instead, and the demo's LiDAR step goes to TransformClassLibrary's demo; then the need runs one way, and one release each is enough. B: they move to TransformClassLibrary and the demo installs it; the two repos need each other, so two releases. C: they stay here.
- **Q005** Two tracked data files are over 20 MB: `Data/Route_Wahba.mat` (54 MB) and `Data/MappingVan_DecisionMaking_03132020.mat` (25 MB); only older scripts name them. A: keep them as an approved exception. B: move them to `LargeData/`, no longer tracked (they stay in git history).
- **Q006** Which related repos may Claude read from this repo's sessions? A: none for now; questions go through the requests folder. B: TransformClassLibrary, read only. C: others (Sean names them).

### Tests to run
*T-step ranges and the design file they are in.*
- none

## Bugs (open)
*Full B-items are kept here until closed (skill debugging).*
- none shown by a test yet; suspected ones are W001 and W002

## Rules learned (to place into the kit)
*`L### (<who>, YYYY-MM-DD HH:MM) "<their words>" → proposed layer: global / skill / project`*
- none

## Item notes
*Longer records of cards, by ID, when a card would grow too long. All from reading on 2026-12-27; nothing was run.*
- **W001** The demo, `script_demo_DataClean.m`. Suspected, each with the test that settles it:
  - Line 202 loads a file from `LargeData/`, which is not in the repo. Test: does the file exist after a fresh copy?
  - Lines 202-204: `load` with an output gives a structure, so `assert(iscell(...))` should fail even with the file. Test: save a cell array to a MAT file, load it the same way, check `iscell`.
  - Line 259 calls `fcn_Transform_transformLiDARToVehicle`, which calls `fcn_Transform_CalculateTransformation_LiDARVelodyneToVehicle` (`Functions/Temp/`, line 64), not in this repo. Test: after the demo's set-up, does `which` find it in one of the 8 libraries?
- **W002** `Functions/fcn_DataClean_cleanTime.m:671-674`: `if 1==1` around a save of `Data/ExampleData_trimDataToCommonStartEndGPSTimes3.mat`; the like saves in the same file have `if 1==0`. It runs when the ROS start and end times of the GPS sensors disagree. Test: run `script_test_fcn_DataClean_cleanTime` in a scratch copy, then compare the file.
- **W003** What the code shows from this repo only. This library towards transforms: the call in W001, and one test, `Functions/script_test_fcn_DataClean_calculateSigmaValuesFromRawData.m:43`, that uses the local `fcn_Transform_convertLLA2ENU`. The other way: `Functions/fcn_Transform_convertLLA2ENU.m:127` calls `fcn_DataClean_pullDataFromFieldAcrossAllSensors`, so if that function moves to TransformClassLibrary, that library needs this one. No library function outside `Functions/Temp/` calls a transform function. `fcn_DataClean_fillGPSENUFields` makes the same `lla2enu` call; it selects sensors by "GPS" in the name instead of by the GPS_Time field, so the two could differ for a sensor named otherwise.
- **W004** Library lists: `script_demo_DataClean.m:115` and `script_mainDataClean_mappingVan.m:227` agree; `script_mainDataClean.m:294` and `script_geoplotSparkFunGPS.m:30` name older DebugTools, PathClass and GPSClass releases.
- **W005** Wrong README lines: 11-31 (picture, links), 89-91 (about), 108-113 (address to copy, demo name), 125, 137 (PathClass version; 6 of the 8 libraries missing), 154-162 (descriptions of point functions beside loader names), 169-1167 (functions of the other repo), 1338 (a link into a folder that is not here), 1355-1363, 1381, 1388-1397. Right: line 20 and the data tables, 1173-1326 (their content not checked).
- **W006** Test runner: test scripts without a function of the same name are listed but not run: `..._checkDataTimeConsistency_Velodyne` (the function is `..._LiDARVelodyne`), `..._pullFieldFromFieldAcrossAllSensors` (`pullDataFrom...`), `script_test_fcn_loadRawDataFromFile_velodyneLIDAR` (no `DataClean_` in the name). Tests that need `LargeData/`: calculateROSTimeforVelodyneLiDAR, calculateSigmaValuesFromRawData, cleanTime, loadRawDataFromDirectories, mergeRawDataStructures, loadMappingVanDataFromFile.
- **W007** Over 20 MB: Q005. Stray: `.DS_Store` (root and `Documents/`), one PowerPoint lock file in `Documents/`. Two folder names, `documents/` and `Documents/`, that are one folder on Windows. `fcn_DataClean_predictYawSigmaFromPosition` and `...FromVelocity` are each in 3 places, identical today (same git hash).
- **W008** The calls: `Functions/fcn_DataClean_loadMatDataFromDirectories.m:221`, `Functions/fcn_DataClean_loadRawDataFromDirectories.m:285`, `script_mainDataClean_mappingVan.m:618` and `:682`. The demo pins an older DebugTools release, so nothing breaks until that version is raised. No receipt written yet.

## Finished (newest first)
- 2026-12-27 Project set up from Claude_BrennanStarterKit (core, matlab); `CLAUDE.md` and the records filled in from the code.
