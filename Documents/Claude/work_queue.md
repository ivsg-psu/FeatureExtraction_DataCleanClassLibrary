# Work queue: DataCleanClassLibrary   (updated 2026-12-27)
Next IDs: Q014 · S001 · W016 · D012 · T002 · B006 · L001 · R001
<!-- Kit v0.9. The kit's startup hook shows Claude this file from the top down to the Item notes, Finished or Done section, each line cut at about 260 characters: keep the important parts near the top, and every card shown (the start-up text ends with "cut for length" when it is not; long sections go below Item notes). The priorities are cards: skill session-handoff and its cards.md (template, fields, rules; Kit W084). Claude updates the ID ledger in the same edit that assigns an ID. -->

## Goals
*Two to five goals: what will be true, for whom, and what shows it is reached. Every card names one. Confirmed by Sean through the Kit, 2026-12-27 (D003).*
- **G1 The results are correct, and tests show it.** Done when: every test script passes, or fails only for want of the LargeData recordings, and the cleaning functions are tested on real example data.
- **G2 A new user can install and run this repo from the README.** Done when: someone new follows the README on a fresh copy, and the demo ends with "Demo finished". This includes a release with a clear list of what the library needs.

## Names
*Names a cold reader (who knows the user's projects but not this session) would not know.*
- **Test runner**: `Functions/script_test_all_functions.m`, which finds and runs the test scripts.
- **LargeData**: the git-ignored folder for parsed van recordings; it does not exist on this computer yet.
- **TransformClassLibrary**: another IVSG repo, for coordinate transforms between the van's sensors.
- **The time check**: `Functions/fcn_DataClean_checkDataTimeConsistency.m`, which decides what the cleaning functions repair.

## Priorities
**HOLD on all code fixes (Sean, 2026-12-27 4:58 AM, D010): every card below waits for the comparison of this repo with the others. No code change, no move of M1 to M10, no template work.**
*As of: 2026-12-27 05:47*
*One card per topic, its open W- and T-items inside, ranked in the user's order (#1 first); 7 cards or fewer recommended. Only this repo's own work. Fields and rules: skill session-handoff, cards.md.*

### #1 The cleaning functions work, and their tests pass
*The demo's cleaning function runs, but some of its time checks were switched off in May 2025. The two other cleaning functions stop on the example data. 11 test scripts fail for reasons in the code or the test.*
- **Status:** Paused
- **Waits on:** Sean's comparison of the repos (D010)
- **Goal:** G1
- **What:** Decide about the switched-off time checks, then repair the cleaning functions and the failing tests one at a time.
- **Why:** The demo can end without an error and still leave time errors in the data unseen.
- **How:** One bug at a time, each with its test script first failing, then passing.
- **Then:** Claude runs all tests again.
- **Next by:** Sean
- **Next:** Choose the direction (Q012), from the summary of the comparison, 5 minutes. Then Q013 (what `ROS_Time` means), and Q008, which direction A nearly answers.
- **Sean's part:** Light: three choices, 10 minutes
- **Duration:** Claude 3 hours, Sean 10 min
- **Can start:** after Q012
- **As of:** 2026-12-27 05:47
- **W-items:**
  - W011 (Sean, light): this branch and Sean's January 2026 branch are one; next: Q012, from the summary in `Documents/Documentation_DataCleanClassLibrary_BranchComparison.md`. Both receipts are in; the file now has a table of sensors and direction A in six steps, each with its test
  - W010 (Sean, light): the time checks and cleaning functions agree (B001, B002, B003); next: Q008, after the hold
  - W014 (Claude, waiting): heights in ENU use Altitude plus GeoSep, with a test (D011). Resumes when: Sean ends the hold
  - W006 (Claude, waiting): the remaining failing tests pass or are corrected (B004, B005). Resumes when: Q009 is answered, since 9 of the 11 failing tests are removed on that branch

### #2 The demo holds what is worth keeping from the mapping-van script
*Sean chose: nine parts (M1 to M9) come into the demo, and the batch menu (M10) is repaired where it is (D009). Then Claude found that his January 2026 branch takes the loading functions behind M2, M3 and M6 to M9 out of this library.*
- **Status:** Waiting
- **Goal:** G2
- **What:** Move the useful parts into the demo, and repair what stays.
- **Why:** Sean wants one main script, with the other one fixed too (D004).
- **Next by:** Sean
- **Next:** Answer Q009 (which branch is the base) and Q011 (what two menu choices should do).
- **Sean's part:** Light: two choices, 5 minutes; later, try the menu with real files, 10 minutes
- **Duration:** Claude 2 hours, Sean 15 min
- **Can start:** after Q009
- **Waits on:** Sean's answer to Q009
- **As of:** 2026-12-27 04:44
- **W-items:**
  - W012 (Claude, waiting): the demo has M1 to M9, and both scripts run. Resumes when: Q009 is answered
  - W013 (Claude, waiting): the batch menu (M10) gives cleaned files. The menu itself works on made-up files; the real cleaning function still stops. Resumes when: B002 is repaired (after Q008 and Q009); then T001 goes to Sean

### #3 The library's needs are listed once and point one way
*This library no longer calls a transform function. The LiDAR step was offered to TransformClassLibrary.*
- **Status:** Paused
- **Waits on:** Sean's comparison of the repos (D010)
- **Goal:** G2
- **What:** Remove the leftover transform functions, and keep one list of library versions.
- **Why:** Two libraries that need each other each take two releases to update.
- **Next by:** Claude
- **Next:** W004, as part of moving this repo to the current template, which has one file for the list.
- **Sean's part:** Light: agree to the template move, 1 minute
- **Duration:** Claude 60 min, Sean 1 min
- **Can start:** now
- **As of:** 2026-12-27 04:42
- **W-items:**
  - W004 (Claude, now): library versions are listed once; next: plan the template move
  - W015 (Claude, waiting): the repo is on the current IVSG template, with its demos in standard form, before any merge or release request (condition passed on by the Kit). Resumes when: Q009 is answered; includes W004
  - W003 (Claude, waiting): the leftover transform functions are gone. Resumes when: a TransformClassLibrary release holds `fcn_Transform_transformLiDARToVehicle`

### #4 Small facts and clean-ups
*None of these changes a result.*
- **Status:** Paused
- **Waits on:** Sean's comparison of the repos (D010)
- **Goal:** G2
- **What:** Write down the IMU units where the fields are defined; settle stray and doubled files.
- **Why:** A wrong guess of deg/s for rad/s changes a turn rate by a factor of 57.
- **Next by:** Claude
- **Next:** W009: add the estimated units to the comments in `fcn_DataClean_initializeDataByType.m`.
- **Sean's part:** Unattended: nothing needed now
- **Duration:** Claude 30 min, Sean 0 min
- **Can start:** now
- **As of:** 2026-12-27 04:42
- **W-items:**
  - W009 (Claude, now): IMU units are written down, marked estimated; next: see Item notes
  - W007 (Claude, now): stray and doubled files are settled; next: list them for Sean's review

## Waiting on the user
*Only what is still undecided or untested; answered items come off as soon as they are read. A BUG answer closes the test and the fix becomes a card.*
### Questions
*Self-contained: files, items, options (recommended first), what each leads to. Asked by the Kit's session in its chat, not here. Q012 comes first; Q008 and Q011 are on hold until it is answered (D010). Where older lines say Q009, read Q012.*
- **Q008** Commit 998dfaa (2025-05-20, "Create script_demo_DataClean") changed the time check, `fcn_DataClean_checkDataTimeConsistency.m`: four results are now set from other results or simply to "passed", and three checks are commented out. The demo can therefore finish while such time errors stay in the data. What should happen? A: switch the checks on again, and repair the cleaning functions until they pass on the example data. B: keep them off only for the demo, through a setting that prints which checks are skipped; they are on for everyone else. C: leave it as it is, and write the skipped checks into the README.
- **Q012** (replaces Q009) Where should DataCleanClassLibrary go, now that Sean's January 2026 branch moves loading to LoadRawDataToMATLAB and time cleaning to TimeClean? A: finish the split: this library keeps merging, filtering and plotting; base is the January branch plus main's later changes. Weakest point: nothing replaces `main` today; LoadRawDataToMATLAB loads 7 of the 33 kinds of messages that `main` has code for, and this library's main function calls 11 functions that are gone. B: `main` is the base and stays whole; the January branch is set aside. Weakest point: it drops the newest loading and time functions. C: join the three libraries again. Weakest point: it undoes a split with releases, and is the most work. Details, and what becomes of M1 to M10: `Documents/Documentation_DataCleanClassLibrary_BranchComparison.md`.
- **Q013** (after Q012, needed in every direction) What should the field `ROS_Time` mean in all libraries? Today LoadRawDataToMATLAB fills it with the time a message arrived in the bag; this library's `main` fills it with the time the message was made for 8 of 33 kinds of messages, and with the arrival for most others. For the Velodyne LiDAR the difference is about 0.1 s, by main's own code. A (recommended): two fields, `ROS_Time` = made, `Bag_Time` = arrived. Weakest point: files saved earlier hold arrival times as `ROS_Time`, so the code must check for a missing `Bag_Time`. B: `ROS_Time` stays the arrival, and the time made gets a new name. Weakest point: TimeClean keeps using the arrival unless it is changed. C: only the arrival. Weakest point: the delay stays in the data, and no check reports it.
- **Q011** What should "Data cleaning" and "Kalman filtering" do in the batch menu of `script_mainDataClean_mappingVan.m`? The code does not say; the only hint is old, commented-out code in `fcn_DataClean_cleanData.m:823-908`, where steps 1 to 8 remove outliers, align and merge, and step 9 is a Kalman filter. A: for now both say "not available yet" and stop, without marking any file as done. B: data cleaning runs steps 1 to 8 and Kalman filtering runs step 9, which first need work to run again. C: something else (Sean says what). Until Sean answers, the script does A.

### Tests to run
*T-step ranges and the design file they are in.*
- none ready. Prepared: **T001**, the batch menu with real files, for when W013 is done. In MATLAB, with drive F: connected, Sean runs `script_mainDataClean_mappingVan.m` from the section "Querying from storage directories" to the section before "Conditional loading", chooses 1 and one small file, and judges: is the list of files easy to read, are the questions in a natural order, and is the summary at the end clear? Claude cannot do this, since it needs the real drive.

## Bugs (open)
*Full B-items are kept here until closed (skill debugging). All shown by a test on 2026-12-27, MATLAB R2025b.*
- **B001** The time check reports "passed" for checks it no longer makes (Q008). `fcn_DataClean_checkDataTimeConsistency.m:526, 639, 675, 705`, and lines 726-797 commented out. Found by reading; it is why B003 and part of B005 fail.
- **B002** `fcn_DataClean_cleanData` stops on both example files: with `ExampleData_cleanData2` at line 404 (a flag the time check did not set, since it returned early), with `ExampleData_cleanData3` at line 798 (`name_flags` is not defined). The mapping-van script uses this function.
- **B003** `fcn_DataClean_cleanTime` stops at line 786: it asks for `GPSfromROS_Time_sample_counts_match_centiSeconds_in_GPS_sensors`, which the time check no longer sets.
- **B004** `fcn_DataClean_fillMissingsInGPSUnits` stops at line 247: it subtracts two time lists of different lengths.
- **B005** Test scripts that fail, cause not yet known: checkDataTimeConsistency (line 25), checkDataTimeConsistency_GPS (98), checkIfFieldInSensors (31), checkTimeRoundsCorrectly (51), checkTimeSamplingConsistency (53), correctTimeZoneErrorsInGPSTime (28), recalculateTriggerTimes, determineDataType (33: the function no longer knows the topic GPS_fix).

## Rules learned (to place into the kit)
*`L### (<who>, YYYY-MM-DD HH:MM) "<their words>" → proposed layer: global / skill / project`*
- none

## Item notes
*Longer records of cards, by ID, when a card would grow too long.*
- **W001** What `script_mainDataClean_mappingVan.m` does that the demo does not (from reading). M1 name cleaning on example data; M2 making test data; M3 joining structures (calls `fcn_DataClean_stichStructures`, misspelled); M4 ENU origin per site and map-image shift; M5 input-check and debug settings; M6 loading one bag folder; M7 loading all bag folders and saving them; M8 finding merged MAT files by identifiers; M9 pulling one field from all sensors (inputs in the wrong order); M10 the batch menu on drive F: (options 2 and 3 only set flags; the result is not saved; two variables are never set). Sean's choice: D009. Shown by a test (2026-12-27): M3's misspelled function does not exist, and the right one, `fcn_DataClean_stitchStructures`, works; M9's call stops (`fcn_DataClean_loadMappingVanDataFromFile.m:273`), and with the identifiers as second input it runs on an empty folder.
- **W011** Sean's branch has one commit that `main` lacks (be4d94c); `main` has 8 commits by X. Cao, from 2024-11-20 to 2025-05-20, that it lacks. It also removes `script_mainDataClean_loadAndSaveAllSitesRawData.m`, has no `script_demo_DataClean.m`, and installs LoadRawDataToMATLAB_v2025_09_23b and DebugTools_v2025_09_26b. By reading, it does not run alone either: its `fcn_DataClean_cleanData.m:276` calls the time check it removed. The time-cleaning functions seem to have gone to a library whose functions start with `fcn_TimeClean_` (a guess, from a rename script on that branch). The full comparison: `Documents/Documentation_DataCleanClassLibrary_BranchComparison.md`. Files that both branches changed or removed will conflict in a merge.
- **W013** `bytesPerSecond` and `timeInSeconds` were never set in the script's history either (`git log -S`), so there is no old value to restore; the menu now measures its speed and estimates the time left. Repaired 2026-12-27: the result is saved under the same file name in `Merged_01_TimeCleaned`; a file that fails is named and does not stop the others; choices 2 and 3 say they are not available yet. Shown by 7 runs of the script's own menu section on 3 made-up files: with a stand-in for the cleaning function, 2 good files are saved and the bad one is named, a second run lists them as done, and refusing to overwrite changes nothing; with the real `fcn_DataClean_cleanData`, all 3 fail (B002) and nothing is saved. Test: `Project_DataCleanClassLibrary\scratch\claudeRun_menu.m`. The example sections of the script that need no LargeData also run now (M1, M2, M3); M9's corrected call was tested on an empty folder only.
- **W014** Shown by a test: on 8 receivers in 3 example files, `fcn_DataClean_fillGPSENUFields` gives exactly the height for Altitude alone, and so does `fcn_Transform_convertLLA2ENU` on the 5 in the two files it can read. Not shown here: which formula is right, since these files hold no receiver to compare with, and whether the base-station heights in the scripts are above sea level or above the ellipsoid.
- **W003** The request is REQ_DataCleanClassLibrary_W003. Left here until then: `Functions/Temp/` (2 functions), `Functions/fcn_Transform_convertLLA2ENU.m`, `Data/Transformation/` (3 files). Shown by a test: `fcn_DataClean_fillGPSENUFields` gives exactly the values of `fcn_Transform_convertLLA2ENU` on ExampleData_cleanData2 and 3. The changed test script itself needs LargeData, so its change is only read.
- **W004** `script_demo_DataClean.m` and `script_mainDataClean_mappingVan.m` list the same 8 libraries; `script_mainDataClean.m` and `script_geoplotSparkFunGPS.m` name older DebugTools, PathClass and GPSClass releases. The current IVSG template keeps the list in one file, `dependencies.json`, so a home-made list now would be done twice.
- **W007** Stray: `.DS_Store` (root and `Documents/`), one PowerPoint lock file in `Documents/`. Two folder names, `documents/` and `Documents/`, that are one folder on Windows. `fcn_DataClean_predictYawSigmaFromPosition` and `...FromVelocity` are each in 3 places, identical today (same git hash). The two data files over 20 MB stay (D006, `style_exceptions.md`).
- **W009** Estimated (E) from `Data/rawdata_template.mat`, 21825 samples: ZAccel has mean 9.84, so accelerations are in m/s^2. Turn rates differ by source: ZGyro has mean 1.671 in `adis_msg` and 0.0292 in `adis_IMU_data`; the ratio is 57.2, so `adis_msg` is in deg/s and `adis_IMU_data` in rad/s. Not checked: which source, or a conversion, the present loading functions use.

## Finished (newest first)
- 2026-12-27 W008: the 4 calls of `fcn_DebugTools_listDirectoryContents` are replaced by `dir`; the lists were equal in 12 of 12 comparisons (request REQ_DebugTools_W055).
- 2026-12-27 W005: the README is about this repo. The data-transfer tables were kept letter for letter; their content was not checked.
- 2026-12-27 W001, first part: the demo runs to its end on a fresh copy, on example data. With the large data file it is not tested.
- 2026-12-27 W006, first part: the test runner runs every test script and ends with a summary; two test scripts renamed to match their functions.
- 2026-12-27 W002: `fcn_DataClean_cleanTime` no longer overwrites a tracked example file.
- 2026-12-27 Project set up from Claude_BrennanStarterKit (core, matlab); `CLAUDE.md` and the records filled in from the code.
