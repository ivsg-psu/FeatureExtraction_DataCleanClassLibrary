# DataCleanClassLibrary   (project code DCLN)
<!-- Kit v0.9 (DRAFT), roles per KIT-D029. Made from Claude_BrennanStarterKit profiles: core, matlab on 2026-12-27. Fill in every <...>; delete sections that don't apply. Keep under ~100 lines: this file loads in every session in this repo. -->

**Owner: Sean Brennan (sbrennan@psu.edu)**   <!-- The repo owner (KIT-D029): reviews and merges into main (in branch mode Claude makes its own claude/ branches, KIT-D053; in owner-commits mode the owner makes them), approves exceptions, deletions and copies between repos. Skills say "the repo owner" and mean this person. -->

**Session marker: 🧼 DataCleanClassLibrary**   <!-- One icon per project, from the list in the kit README; no two projects share one (KIT-D022). Every message starts with it, then the time. A second session on this project at the same time adds its role: 🧼 DataCleanClassLibrary·UI. -->

**This file and `Documents/Claude/` are this project's rules and record.** Nothing else holds project rules (no copies in a Claude app project, no stray how-we-work files). If another document disagrees with this one, say so to the user.

## Never open   <!-- KIT-D042. Files and folders Claude must never read, search, copy or check, even when asked indirectly. Each line here ALSO gets deny rules in .claude/settings.json, so Claude Code enforces it: "Read(/<path>)", "Edit(/<path>)" and "Bash(*<distinctive part of the name>*)" (a single leading / means "from the repo root"; use /<folder>/** for a whole folder). Never "//C:/...": with the colon it matches nothing (sandbox test 2026-12-07). The Read rule stops Claude's file tools and cat; only the Bash rule stops Windows type and Get-Content; the rule in the global CLAUDE.md covers everything else (scripts, MATLAB, wildcard names). Delete this section only if the repo has no such files. -->
- (none: Sean Brennan, 2026-12-27)

## Git
- GitHub: ivsg-psu/FeatureExtraction_DataCleanClassLibrary
- **Git mode: branch mode**   <!-- "branch mode" (default: Claude commits and pushes only claude/… branches; the repo owner merges into main) or "owner commits" (opt-out: Claude never commits). The two modes differ in .claude/settings.json. To switch modes, the repo owner runs the kit's update_repo_kit.ps1 -GitMode branch (or owner): it changes this line and the settings together, keeping the repo's own rules. Details: skill git-workflow. -->
- File sizes: under 20 MB may be committed; over 20 MB goes to `LargeData/` (never committed) unless the repo owner approves an exception, recorded in `Documents/Claude/style_exceptions.md` (KIT-D030). (GitHub warns at 50 MB and refuses 100 MB.) No `LargeData/` folder yet.

## Purpose
MATLAB functions that load, merge and clean raw sensor data (GPS, IMU, encoders, trigger box, LiDAR) recorded by the Penn State mapping van. (from script_mainDataClean_mappingVan.m:3, Functions/fcn_DataClean_initializeDataByType.m:121)
They read parsed bag files, join back-to-back recordings, give sensors standard names, and make the time fields agree across sensors. (from README.md, "MAT File Creation" and "MAT File Mergers"; Functions/fcn_DataClean_cleanNaming.m, fcn_DataClean_cleanTime.m)
The data in the scripts belongs to the project "PennDOT ADS Workzones". (from script_demo_DataClean.m:182) Who uses the library today: waiting on Sean.
State, 2026-12-27: by reading, the demo cannot finish on a fresh copy (W001), and most of the README describes another repo (W005). Nothing has been run.

## Start here
- State: `Documents/Claude/handoff.md`, `work_queue.md`, `decisions.md` (the kit's start-up hook, installed on each computer, shows Claude the top of the handoff and the open work at session start).
- Paths on this computer (where this repo is, Claude's work folder `Project_DataCleanClassLibrary`, git, MATLAB version): `CLAUDE.local.md`, one per computer, not committed. If it is missing, ask the user and create it from the kit's template.
- Design and reference docs: `Documents/Documentation_DataCleanClassLibrary_<topic>.md`.
- Using the Claude app instead of Claude Code: paste `Documents/Claude/claude_app_project_instructions.md` into the app project's instructions.

## Commands
Read, not run (2026-12-27). All start from the repo root, since paths are built from `cd`/`pwd`.
- Demo: `script_demo_DataClean`. The first run downloads 8 libraries into `Utilities/`; then it needs `LargeData/2024-11-26/Secnario1_1_CCW_rawData.mat` (spelled so), which is not in the repo. (from script_demo_DataClean.m:115-168, 202)
- Full test suite: `script_test_all_functions`, after the demo's set-up part has put the libraries on the path. It overwrites tracked files: see Gotchas. (from Functions/script_test_all_functions.m)
- Long main script, mapping van: `script_mainDataClean_mappingVan`; needs `LargeData/` and a drive `F:\Adrive`. (from script_mainDataClean_mappingVan.m:370, 580)
- Remake the example data: `script_create_example_dataSets`; needs merged MAT files and overwrites 6 tracked files. (from Functions/script_create_example_dataSets.m:35-79)

## Layout (only what differs from the profile's standard)
- `Functions/fcn_DataClean_loadRawData/`: loaders per sensor, from files (`..._FromFile_...`) or a database (`..._FromDB_...`), with 4 test scripts beside them. (from file names)
- `Functions/Temp/`: 2 functions to be moved to other repos. (from Functions/Temp/README.txt)
- `Functions/UNCHECKED_*`: a pose check and its test; the test runner skips both. (from Functions/script_test_all_functions.m:56)
- `Data/`: tracked example data (`ExampleData_*.mat`) that the tests load; `Data/RawData/` and `Data/RawDataMerged/` are output and git-ignored. (from .gitignore:6-7)
- `Database/`, `MapDatabase/`: one class file each. `WahbaLoop_BACKUP_ORIGINALS/`: the older code, kept as a backup. (from file names)
- Main scripts sit in the root, not only the demo. No `Images/` folder, though the README shows pictures from one. (from file names, README.md:11)

## Single sources ("one list in one place")
- Standard sensor names, and the old names mapped to them: `Functions/fcn_DataClean_renameSensorsToStandardNames.m:140-195`.
- Fields of each sensor type, with units: `Functions/fcn_DataClean_initializeDataByType.m:121-401`.
- Scenario, date and site identifiers: `Functions/fcn_DataClean_identifyDataByScenarioDate.m` (from its name and its callers; not read).
- Libraries and their versions: NOT single. Four scripts hold their own list, with different versions (W004): `script_demo_DataClean.m:115`, `script_mainDataClean_mappingVan.m:227`, `script_mainDataClean.m:294`, `script_geoplotSparkFunGPS.m:30`.   <!-- Other files point to the list instead of copying it (example: "what never goes to the student repo: README.md, 'What stays in this repo'"). -->

## Conventions for this repo
- GPS: latitude and longitude in degrees; altitude, xEast, yNorth, zUp in meters (East-North-Up); velocities in m/s; roll, pitch, yaw in degrees, "ISO coordinates". (from Functions/fcn_DataClean_initializeDataByType.m:157-185)
- 2D LiDAR: angles in rad, ranges in m. (from the same file:357-364)
- IMU accelerations and angular rates: the code states no unit there; m/s^2 and rad/s, UNCONFIRMED (Q001).
- Time: `GPS_Time` and `Trigger_Time` are UTC; `centiSeconds` is the sample period in hundredths of a second (20 Hz = 5). (from the same file:123-127) `ROS_Time` should be in seconds; raw files may hold nanoseconds. (from Functions/fcn_DataClean_checkDataTimeConsistency.m:566-568, 1001)
- ENU origin: the test-track base station [40.86368573, -77.83592832, 344.189] unless a script sets another. (from Functions/fcn_Transform_convertLLA2ENU.m:85, script_mainDataClean_mappingVan.m:284-306)
- Debugging and input checks are switched by the environment variables `MATLABFLAG_DATACLEAN_FLAG_CHECK_INPUTS` and `MATLABFLAG_DATACLEAN_FLAG_DO_DEBUG`. (from script_mainDataClean_mappingVan.m:322-323)

## Related repos
- Change requests to any repo go to the shared folder `%USERPROFILE%\Desktop\Claude\Requests\<that repo>\`, never into that repo (skill `change-requests`, KIT-D052).   <!-- kit line: update_repo_kit.ps1 keeps it current -->
- Installed by the demo as releases: DebugTools_v2024_12_16, PathClass_v2024_03_14, GPSClass_v2023_06_29, LineFitting_v2023_07_24, FindCircleRadius_v2023_08_02, BreakDataIntoLaps_v2023_08_25, PlotRoad_v2024_11_07, GeometryClass_v2024_08_28. (from script_demo_DataClean.m:115-153)
- TransformClassLibrary: not installed by the demo, yet `Functions/Temp/fcn_Transform_transformLiDARToVehicle.m:64` calls `fcn_Transform_CalculateTransformation_LiDARVelodyneToVehicle`, which is not in this repo; that it lives in TransformClassLibrary is a guess from its name (W003).
- ParseRawDataToDatabase: turns the van's bag files into the CSV files this library reads. (from README.md:1231)
- Which related repos Claude may read from here: waiting on Sean.

## Glossary
- Bag file: a ROS recording from the van; parsed into a folder of CSV files. (from README.md:1230)
- Merged data: recordings made back to back, joined into one run. (from README.md:1297)
- ENU, LLA: East-North-Up coordinates; latitude, longitude, altitude. (from Functions/fcn_Transform_convertLLA2ENU.m:4)
- Trigger_Time: sample time computed from the trigger box. (from script_mainDataClean_mappingVan.m:147)

## Gotchas
What running changes (read, not run, 2026-12-27):
- `fcn_DataClean_cleanTime` can overwrite the tracked `Data/ExampleData_trimDataToCommonStartEndGPSTimes3.mat`: a save meant for making test data is switched on (`if 1==1`), and the test suite reaches this function. After any run, check `git status`. (Functions/fcn_DataClean_cleanTime.m:671-674; W002)
- `script_create_example_dataSets` overwrites 6 tracked example files. (Functions/script_create_example_dataSets.m:58-79)
- `script_checkOusterLiDAR_data` overwrites the two tracked GIFs in the root. (lines 47, 69, 102, 124)
- The test runner writes `script_test_fcn_DataClean_all_stdout.txt` into the root, not git-ignored. (Functions/script_test_all_functions.m:22)
- The demo and `script_mainDataClean_mappingVan` download libraries into `Utilities/` and overwrite MAT files and images in `Data/RawDataMerged/` and, for the second, `Data/RawData/` (both git-ignored). (script_demo_DataClean.m:213-220, 563)
- `fcn_DataClean_findExtrema` and `fcn_DataClean_findLanesandBoundaries` save MAT files into `Data/`. (lines 317 and 706)

Other:
- `documents/` and `Documents/` are two folders in git but one on Windows; on GitHub they show apart. (from `git ls-files`)
- Names of the Velodyne LiDAR differ in capitals (`LiDAR_`, `LIDAR_`, `Lidar_Velodyne_Rear`); MATLAB treats them as different fields. (Functions/fcn_DataClean_renameSensorsToStandardNames.m:181-183, script_demo_DataClean.m:258)
