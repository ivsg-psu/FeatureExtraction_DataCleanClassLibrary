# DataCleanClassLibrary compared with LoadRawDataToMATLAB and TimeClean

Made 2026-12-27 by Claude for Sean Brennan. A snapshot: no code was changed for it, and nothing was run in the other repos.

## Summary

1. This library's `main` has 157 functions: 63 also have a version in LoadRawDataToMATLAB, 41 in TimeClean and 4 in TransformClassLibrary; 49 exist only here.
2. Of the 108 with a version elsewhere, 35 are the same code. The other 73 have changed or are not proven equal.
3. **Loading: no version is best at everything.** LoadRawDataToMATLAB has the newest code, with tests, but today it loads 7 kinds of recorded messages; this library's main has code for 33.
4. Since its release of 2025-11-24, LoadRawDataToMATLAB stops with an error on the others, for example the ADIS IMU. The release that the January branch installs (2025-09-23) does not have these stops.
5. **`ROS_Time` has two meanings under one name.** In LoadRawDataToMATLAB: when the data arrived in the bag. On main: when the message was made, for 8 of the 33 kinds; arrival for most others. TimeClean cannot notice the difference.
6. For the Velodyne LiDAR, main's own code puts that difference at about 0.1 s: 2 m at 20 m/s.
7. **Time cleaning: TimeClean is the newest.** 27 of its 29 time checks are on; on main, 7 were switched off in May 2025 (Q008).
8. Main's later work (18 changed functions, 13 new ones, by X. Cao) did not reach the other repos, as far as reading shows. Nine of the new functions exist nowhere else.
9. **Recommendation: still A, finish the split, but in a fixed order** (six steps below), starting with one meaning for `ROS_Time` and then the missing sensors.
10. Until the last step passes, this library's `main` stays the version to use. No version is ready to replace it.
11. All of this comes from reading. None of the three libraries was run on a real recording.

## Directions

**Q012: Where should this library go?** (It replaces Q009.)

**(A) Finish the split (Claude's recommendation).** LoadRawDataToMATLAB loads, TimeClean names sensors and repairs time, TransformClassLibrary converts coordinates, and this library keeps merging, filtering and plotting. The base here is the January branch, plus main's changes from section 4.
- Why: it is Sean's own newest work, both other libraries exist, and almost nothing is in two places by plan.
- **Weakest point:** no part of the chain replaces main today. LoadRawDataToMATLAB loads 7 of 33 kinds of messages. On the January branch the main function, `cleanData`, calls 11 functions that were removed, and only 8 of the 43 functions that stay have a test script.
- What would show it is wrong: step 2 below cannot be passed for a sensor that is still needed, or step 6 gives results that differ from main's and nobody can say why. Then B is the better choice.
- M1 to M10: M2, M3 and M6 to M9 belong in LoadRawDataToMATLAB's demo (it already shows M7, M8 and the merge). M1 belongs in TimeClean's demo, which already has it. M4 comes with LoadRawDataToMATLAB's `identifyDataByScenarioDate`. M5 is per library. This library's demo then shows only merging and filtering.
- Batch menu (M10): stays here, repaired as on 2026-12-27, and calls TimeClean's `cleanTimeInStruct` in place of `fcn_DataClean_cleanData`.

**(B) Main is the base.** This library stays whole; the January branch is set aside.
- Why: it has code for the most sensors, the demo runs today, and X. Cao's work is already in.
- **Weakest point:** it drops the newest loading and time functions, or they must be copied back one by one. The two other libraries would then be second copies that drift. Main also mixes the two meanings of `ROS_Time` itself, so step 1 is needed here too.
- M1 to M10: as Sean chose on 2026-12-27: M1 to M9 into this demo, the menu repaired here. The time checks (Q008) must be switched on first.

**(C) Join the three again.** LoadRawDataToMATLAB and TimeClean come back into this library, newest version of each function.
- Why: one place, one release, no library needs another.
- **Weakest point:** it undoes a split that already has releases (LoadRawDataToMATLAB has at least five), and every function is renamed a second time. It is the most work.
- M1 to M10: all go into this one demo, written against the newest functions. The menu stays here.

**In every direction**, step 1 and a decision on the 18 changes and 9 functions of section 4 come first.

## Direction A, step by step

A step starts only when the test of the step before it passes. Each repo does its own part, in its own session. None of these tests exists yet.

| Step | What is done | Where | Test that must pass |
|---|---|---|---|
| **1. One meaning for the time fields** | Sean chooses the meaning (Q013). Every loader then fills the fields that way, in seconds, and the code says so | LoadRawDataToMATLAB, TimeClean, here | A made-up recording in which every message arrives a known time after it was made, different for each sensor. After loading, every sensor has both times right. After TimeClean, every sensor has the right GPS time, within a limit set beforehand |
| **2. Every sensor that main loads also loads there** | The stops are replaced by tested loaders. Main's later loading work goes in: Ouster point cloud, `.ply` scans, Ouster IMU sigmas, PVT only on request | LoadRawDataToMATLAB | For each row of the sensor table: the same file through main's loader and the new one gives the same fields and values, except the time fields agreed in step 1 |
| **3. Time cleaning is complete and safe** | Trigger times for the Ouster LiDAR; the two checks that are off are settled (Q008); the two saves over example files go; one rule for NaN in the repeat check; `mergeSensorsByMethod` moves in, since only `cleanNaming` needs it | TimeClean | For each check, example data with that one fault: the check fails before the repair and passes after it. `git status` shows no changed file |
| **4. This library works on top of the two** | January branch plus main's changes that stay here; `cleanData` calls the two other libraries in place of the 11 removed functions | here | `cleanData` runs to its end on the example data, and every function it calls has a passing test |
| **5. One home for each function** | The four functions still active in two places, the transform functions, and the height formula (D011) | all four | No function is active in two repos, and no library needs one that needs it back |
| **6. The whole chain replaces main** | One real recording through all three libraries, compared with main's result | here | It runs to its end, and every difference from main is explained in writing. Then come the demos (M1 to M10), the template and the releases |

- **Why this order:** TimeClean uses `ROS_Time` for every sensor, so step 3 cannot be judged before step 1. `cleanData` needs both libraries, so step 4 comes after 2 and 3.
- **Weakest points of the plan:** step 2 is the largest, and it needs a real sample file for each sensor; none is on this computer. If a sensor is no longer on the van, Sean can take it off the list, which makes step 2 smaller.
- **Releases:** this library installs the two others as releases, and Sean wants no release of a repo with known issues. So steps 2 and 3 each end with a release that has none, or steps 4 to 6 wait.

**Q013: What should `ROS_Time` mean in all libraries?** It is needed in every direction, after Q012.
- **(A) Two fields, as main began (recommended):** `ROS_Time` is when the message was made, `Bag_Time` is when it arrived in the bag. Every loader fills both. Weakest point: files saved earlier hold arrival times under the name `ROS_Time`. In four example files, the one GPS sensor that was checked has no `Bag_Time` field, so a missing `Bag_Time` can mark such old files, if the code checks for it.
- **(B) `ROS_Time` stays the arrival time,** as in LoadRawDataToMATLAB, and the time when the message was made gets a new name. Old files stay right. Weakest point: TimeClean uses `ROS_Time`, so it keeps the different delays of the sensors unless it is changed to the new field.
- **(C) Only the arrival time,** no second field. Least work. Weakest point: the delay of about 0.1 s of the Velodyne stays in the data, and no check reports it.

## Which version loads which sensor

By reading, not by running. **Yes** = loads whenever the file is there. **On request** = only when its flag is on. **Stops** = the whole load ends with an error.

| Sensor (kinds of messages) | Here, main (998dfaa) | January branch, with LoadRawDataToMATLAB_v2025_09_23b | LoadRawDataToMATLAB today (67da2a9) | `ROS_Time` on main |
|---|---|---|---|---|
| Encoder box (1) | yes | yes | yes | made; arrival in `Bag_Time` |
| Trigger box (1) | yes | yes | yes | made; arrival in `Bag_Time` |
| SparkFun GPS, GGA: rear left, rear right, front (3) | yes | yes | yes | made; arrival in `Bag_Time` |
| SparkFun GPS, GGA: "Temp" (1) | yes | probably yes | not loaded; whether it stops is not known | made; arrival in `Bag_Time` |
| SparkFun GPS, VTG and GST (6) | on request | probably on request | stops when requested | arrival |
| SparkFun GPS, PVT (3) | on request | probably always | stops | arrival |
| Trigger and encoder diagnostics (2) | yes | yes | yes | arrival |
| Hemisphere GPS (1) | yes | probably yes | stops | arrival, not converted to seconds |
| Novatel GPS, Garmin GPS (2) | yes | probably yes | stops | not filled |
| Novatel IMU (1) | yes | probably yes | stops | arrival, not converted to seconds |
| ADIS IMU: raw, filtered angles, data, magnetometer (4) | yes | probably yes | stops | arrival, not converted to seconds |
| ADIS message, temperature, pressure (3) | yes | probably yes | stops | arrival, not converted to seconds |
| Transforms, `tf` (1) | yes | probably yes | stops | arrival, by its comment |
| SICK LiDAR (1) | on request | probably on request | stops when requested | probably made, though its comment says arrival |
| Velodyne LiDAR (1) | on request, `.ply` or `.txt` scans | probably on request, `.txt` only | stops when requested | made; arrival in `Bag_Time` |
| Ouster IMU (1) | yes, with sigmas | probably yes, without sigmas | stops | made; arrival in `Bag_Time` |
| **Ouster LiDAR points (1)** | on request | **no** | **no** | end of the scan; no `Bag_Time` |

- Main: 33 kinds of messages, 21 always and 12 on request. LoadRawDataToMATLAB today: 7.
- "Probably" in the January column: LoadRawDataToMATLAB says that its 2025-09-23 release has no stops, and this library's code at the split loaded these. That release itself was not read.
- "Made" means the time written in the message by the program that sent it. How well it matches the moment of measuring was not checked.
- Cameras, NTRIP and the ROS log are switched off in the code of main. Sensors with no entry load nowhere.
- This library also has loaders that read from a database; they are not in this table.

## The time checks (Q008)

| | Time checks |
|---|---|
| Here, main, since 2025-05-20 | 4 results copied or set to "passed", 3 checks commented out |
| TimeClean, when it started (2025-11-22) | the version before that change: proven by hash |
| TimeClean now | moved into `cleanTimeInStruct`: 27 live, 1 set to "passed" without a test, 1 commented out |

- The two that are off in TimeClean: `ROS_Time_calibrated_to_GPS_Time` (set to 1 after a fit is run) and `ROS_Time_rounds_correctly_to_Trigger_Time_in_GPS_sensors` (commented out).
- One live check hides a failure: when `GPSfromROS_Time_sampling_matches_centiSeconds_in_GPS_sensors` fails, the trigger time is copied over the value and the check is made again.
- TimeClean's old function `checkDataTimeConsistency` now checks nothing.
- So direction A answers Q008 almost by itself: the checks are on. These are TimeClean's own statements from reading; nobody has run them on a recording for this comparison.

## 1. Functions in one repo only

- **Only here (49):** `Database`, `MapDatabase`, `UNCHECKED_checkDataPoseConsistency`, `AddLocationToLidar`, `KFmergeStateAndStateDerivative`, `bayesianAverageMatrixForm`, `calculateConfidenceInterval`, `calculateGPSVelocity`, `calculateROSTimeforVelodyneLiDAR`, `calculateSigmaValuesFromRawData`, `calculateSigmas_GPS`, `checkDataTimeConsistency_LiDARVelodyne`, `checkIfFieldHasNaN`, `cleanData`, `cleanData_demo`, `cleanEncoderData`, `cleanGPSData`, `cleanIMUData`, `cleanLidarData`, `cleanRawDataBeforeTimeAlignment`, `determineInterpolateMethod`, `estimateStatesFromIncrementedStatesViaCumsum`, `exportXYZ_to_GoogleKML`, `extractRTKLockedData`, `findExtrema`, `findLanesandBoundaries`, `fixLowRateGPS`, `grabTriggerLockedTime`, `insertCleanedData`, `interpolateGPS`, `loadRawDataFromFile_OusterLiDAR`, `loadRawDataFromFile_SickLidar`, `loadSigmaValuesFromRawData`, `matchOtherSensorsToGPSUnits`, `medianFilterFromRawAndSigmaData`, `medianFilterViaIncrementTemplate`, `mergeByTakingBayesianAverageOfSignals`, `mergeSensors`, `mergeSensorsByMethod`, `plotAllSources`, `plotAllYawSources`, `plotGenerateFigureNumber`, `plotStructureData`, `plotVariableWithBounds`, `removeGPSJumps`, `searchAllFieldsForNaN`, `timeFilterData`, `fnc_parallel_curve`, `fun_DataClean_extractENUCoordinatesFromGPS`
- **Only in LoadRawDataToMATLAB (2):** `plotRawDataPositions`, `saveRawDataMatFiles`
- **Only in TimeClean (1):** `fixAlignSensorsToTime`, probably made there from `recalculateTriggerTimes` (a guess of that session)

`loadRawDataFromFile_SickLidar` counts as "only here", but a file whose name differs only in capitals, `..._sickLIDAR`, went to LoadRawDataToMATLAB.

## 2. Functions under two names

The rule is simple: `fcn_DataClean_X` became `fcn_LoadRawDataToMATLAB_X` or `fcn_TimeClean_X`. The exceptions:

| Here (`fcn_DataClean_...`) | There | Match |
|---|---|---|
| cleanTime | TimeClean `cleanTimeInStruct` | sure (hash) |
| pullDataFromFieldAcrossAllSensors | LoadRawDataToMATLAB `pullDataFromFieldAcrossAll` | sure (its list) |
| loadRawDataFromFile_Diagnostic | `loadRawFromFile_Diagnostic` | sure (named in the file) |
| loadRawDataFromFile_Sparkfun_GPS | `loadRawFromFile_GPSSparkfun` | sure (named in the file) |
| loadRawDataFromFile_parse_Encoder | `loadRawFromFile_Encoder` | sure (named in the file) |
| loadRawDataFromFile_parse_Trigger | `loadRawFromFile_Trigger` | sure (named in the file) |
| loadRawDataFromFile_sickLIDAR | `loadRawFromFile_LidarSICK` | sure (named in the file) |
| fillGPSENUFields | TransformClassLibrary `fcn_Transform_fillGPSENUFields` | guess (name) |

The six LoadRawDataToMATLAB names in this table are newer than release v2025_09_23b, which the January branch installs. The current release is v2025_11_29, and some inputs changed order.

## 3. Functions in several repos

- The table below gives the date of the last change in each repo.
- **The same code today (35):** `alignToGPSTimeAllData`, `calculateGPSTimeForMergedData`, `checkAllSensorsHaveTriggerTime`, `checkDataTimeConsistency_GPS`, `createHashTable_LidarVelodyne`, `fillEmptyStructureVector`, `fillPositionIncrementsFromGPSPosition`, `fillRawYawEstimatesFromGPSPosition`, `fillRawYawEstimatesFromGPSVelocity`, `loadMappingVanDataFromDB`, `loadRawData`, `loadRawDataFromDB_Garmin_GPS`, `loadRawDataFromDB_Hemisphere`, `loadRawDataFromDB_IMU_ADIS`, `loadRawDataFromDB_Novatel_GPS`, `loadRawDataFromDB_Sparkfun_GPS`, `loadRawDataFromDB_parseEncoder`, `loadRawDataFromDB_parseTrigger`, `loadRawDataFromDB_sickLIDAR`, `loadRawDataFromDB_velodyneLIDAR`, `loadRawData_Encoder_RearWheels`, `loadRawData_Garmin_GPS`, `loadRawData_Hemisphere`, `loadRawData_IMU_ADIS`, `loadRawData_IMU_Novatel`, `loadRawData_Input_Steering`, `loadRawData_Novatel_GPS`, `loadRawData_old`, `mappingVanRawDataQuery`, `predictYawSigmaFromPosition`, `predictYawSigmaFromVelocity`, `queryRawData`, `removeTimeGaps`, `removeTimeGapsFromRawData`, `trimDataToCommonStartEndROSTimes`
- Four functions stay active on the January branch although another repo has them too: `checkDataStrictlyIncreasing` and `cleanNaming` (TimeClean), `predictYawSigmaFromPosition` and `predictYawSigmaFromVelocity` (LoadRawDataToMATLAB, deprecated there). In direction A each needs one home.

## 4. Only on main: changes and new functions after the split

**New functions (13).** Does another repo have them?
- **In TransformClassLibrary, by its receipt (4):** `fcn_Transform_convertLLA2ENU`, `fcn_DataClean_fillGPSENUFields` and `fcn_Transform_transformLiDARToVehicle`; for `fcn_LaneDetection_filterPointCloudInROI` it uses its own box filter. The code was not compared.
- **Nowhere else (9):** `calculateConfidenceInterval`, `calculateROSTimeforVelodyneLiDAR`, `calculateSigmaValuesFromRawData`, `calculateSigmas_GPS`, `checkDataTimeConsistency_LiDARVelodyne`, `cleanData_demo`, `fixLowRateGPS`, `interpolateGPS`, `loadRawDataFromFile_OusterLiDAR`

**Changed functions (18).** "By reading" = main's change was read here, and the other repo's session described its own code.

| Functions | Belongs to (direction A) | Is main's change there? |
|---|---|---|
| `calculateTriggerTime_AllSensors` | TimeClean | **No, proven.** 23 lines: trigger times for the Ouster LiDAR. TimeClean confirms that no function there treats them |
| `checkTimeSamplingConsistency` | TimeClean | No, proven. One line, in a value kept for display: GPS_Time in place of Trigger_Time |
| `checkDataTimeConsistency` | TimeClean | No, proven. It is the switched-off checks, so not wanted |
| `FindMaxAndMinTime`, `checkDataTimeConsistency_TriggerBox` | TimeClean | No, proven. Only spaces and comments |
| `initializeDataByType` | LoadRawDataToMATLAB | **No, by reading.** There is no `Bag_Time` there, and `ROS_Time` keeps the old meaning |
| `determineDataType` | LoadRawDataToMATLAB | No, by reading. No entry for the Ouster LiDAR |
| `loadMappingVanDataFromFile` | LoadRawDataToMATLAB | No, by reading. No Ouster LiDAR branch, and no flag for PVT |
| `loadRawDataFromDirectories` | LoadRawDataToMATLAB | Not known, and without effect there: one line that switches the Ouster LiDAR off by default |
| `loadRawDataFromFile_` Sparkfun_GPS, parse_Encoder, parse_Trigger | LoadRawDataToMATLAB | The new meaning of `ROS_Time`: **no, by reading**. Smaller parts (number of points, name and quotes of the mode field): not known |
| `loadRawDataFromFile_` IMU_Ouster, velodyneLIDAR | LoadRawDataToMATLAB | `Bag_Time`: **no, by reading**. Sigmas of the Ouster IMU and `.ply` scans: probably not, since main dated these changes in the file headers and no such dates are there |
| `calculateGPSVelocity`, `cleanData`, `loadSigmaValuesFromRawData`, `medianFilterFromRawAndSigmaData` | stays here | Not on the January branch |

## 5. What must still be compared line by line

In the order of the steps:
1. **Step 1:** every place where TimeClean uses `ROS_Time`, once Q013 is answered.
2. **Step 2:** the loaders with main's changes, sensor by sensor. In the file headers: the Ouster IMU sigmas, the `.ply` scans, and the smaller parts of the encoder, trigger and SparkFun loaders.
3. **Step 3:** the Ouster lines of `calculateTriggerTime_AllSensors`, against TimeClean's `recalculateTriggerTimes`. That function gives every sensor an even series of times, not times from its own scans, and stops if a sensor has no `GPS_Time` or no sample period.
4. **Step 5:** `cleanNaming` (active here and in TimeClean, changed there in December 2025), `checkDataStrictlyIncreasing`, and the four functions shared with TransformClassLibrary.

**Two faults repaired here on 2026-12-27, asked of TimeClean:**
- **The save over an example file is still there**, and there is a second one of the same kind: `cleanTimeInStruct.m:1002-1006` and `1558-1562`.
- The stop when values repeat is gone there. But one NaN among good values now makes that check fail there, and here it does not. Small test for both: `[1 2 NaN 4]'`. One rule is needed.

## How the matches were made

- **Read from:** here `main` 998dfaa (2025-05-20) and the January branch be4d94c (2026-01-27); LoadRawDataToMATLAB `main` 67da2a9, code last changed in aa5a613 (2025-11-29); TimeClean `main` fd9aace (2026-01-27). The other repos' names, dates, hashes and statements are their own sessions' lists and receipts (REQ_LoadRawDataToMATLAB_W009 and W011, REQ_TimeClean_W001 and W012, and the receipts for REQ_DataCleanClassLibrary_W011). Their folders were not read.
- **Sure (hash):** the file there has the hash of a version of the file here, or of that version after the rename. Sean's rename tool (on the January branch) was repeated on all 792 versions in this repo's history, and the results were compared with the hashes in the lists. 40 of TimeClean's 46 files are proven this way.
- **LoadRawDataToMATLAB's first commit** (d01a6f6, 2025-09-21): the hashes of its 36 files were tried against every version of the same function here, renamed in four ways. None matched, not even the 7 files without new header lines. So nothing is proven equal or different by hash there; section 4 rests on reading.
- **Sure (named in that file or list):** the other repo names the old function. That proves where it came from, not that the code is the same.
- **Guess:** only the name matches.
- **"Not proven"** does not mean different: a renamed file with one changed comment has another hash.
- **Corrected 2026-12-27:** an earlier version of this file called 9 untested loaders of LoadRawDataToMATLAB "in use". That came from its first list; its receipt says none of them is reached today.

## Libraries

| Library | January branch installs | main installs | Newest known |
|---|---|---|---|
| DebugTools | DebugTools_v2025_09_26b | DebugTools_v2024_12_16 | not checked |
| LoadRawDataToMATLAB | LoadRawDataToMATLAB_v2025_09_23b | not installed | LoadRawDataToMATLAB_v2025_11_29 |
| TimeClean | not installed | not installed | no release named in its list |
| PathClass, GPSClass, LineFitting, FindCircleRadius, BreakDataIntoLaps, PlotRoad, GeometryClass | v2024_03_14, v2023_06_29, v2023_07_24, v2023_08_02, v2023_08_25, v2024_11_07, v2024_08_28 | same | not checked |

## Table: every function of this library

- **Main: last change:** date and author of the last commit on main that touched the file. People other than Sean and X. Cao are "other author".
- **Main after the split:** what main changed that the January branch does not have (section 4).
- **January branch:** kept, removed, or moved to `DEPRECATED_TO_LOADDATA` ("to LOADDATA").
- **LoadRawDataToMATLAB / TimeClean:** name after the repo's prefix, status there, date of the last change there.
- **Code there:** "equal" means the same code as main today.

| Function | Main: last change | Main after the split | January branch | LoadRawDataToMATLAB | TimeClean | TransformClassLibrary | Code there | Match |
|---|---|---|---|---|---|---|---|---|
| `Database` | 2023-08-31, X. Cao |  | kept |  |  |  |  |  |
| `MapDatabase` | 2023-09-10, X. Cao |  | kept |  |  |  |  |  |
| `UNCHECKED_fcn_DataClean_checkDataPoseConsistency` | 2024-11-14, Sean |  | kept |  |  |  |  |  |
| `fcn_DataClean_AddLocationToLidar` | 2021-11-11, other author |  | kept |  |  |  |  |  |
| `fcn_DataClean_FindMaxAndMinTime` | 2025-05-20, X. Cao | **changed; missing there** | removed |  | `FindMaxAndMinTime`, archived, 2025-11-22 |  | began as the version of the split, changed since | sure (hash) |
| `fcn_DataClean_KFmergeStateAndStateDerivative` | 2021-01-07, Sean |  | kept |  |  |  |  |  |
| `fcn_DataClean_alignToGPSTimeAllData` | 2021-10-17, other author |  | removed |  | `alignToGPSTimeAllData`, archived, 2025-11-22 |  | equal | sure (hash) |
| `fcn_DataClean_bayesianAverageMatrixForm` | 2021-01-07, Sean |  | kept |  |  |  |  |  |
| `fcn_DataClean_calculateConfidenceInterval` | 2024-12-23, X. Cao | new on main | never had it |  |  |  |  |  |
| `fcn_DataClean_calculateGPSTimeForMergedData` | 2024-08-27, X. Cao |  | removed |  | `calculateGPSTimeForMergedData`, archived, 2025-11-22 |  | equal | sure (hash) |
| `fcn_DataClean_calculateGPSVelocity` | 2024-11-20, X. Cao | changed | kept, changed on main |  |  |  |  |  |
| `fcn_DataClean_calculateROSTimeforVelodyneLiDAR` | 2024-11-30, X. Cao | new on main | never had it |  |  |  |  |  |
| `fcn_DataClean_calculateSigmaValuesFromRawData` | 2024-11-21, X. Cao | new on main | never had it |  |  |  |  |  |
| `fcn_DataClean_calculateSigmas_GPS` | 2024-12-23, X. Cao | new on main | never had it |  |  |  |  |  |
| `fcn_DataClean_calculateTriggerTime_AllSensors` | 2024-12-09, X. Cao | **changed; missing there** | removed |  | `calculateTriggerTime_AllSensors`, deprecated, 2025-12-02 |  | began as the version of the split, changed since | sure (hash) |
| `fcn_DataClean_calculateTriggerTime_Velodyne` | 2024-09-27, IVSG account |  | removed |  | `calculateTriggerTime_Velodyne`, archived, 2025-11-25 |  | began as main's version, changed since | sure (hash) |
| `fcn_DataClean_checkAllSensorsHaveTriggerTime` | 2024-11-07, Sean |  | removed |  | `checkAllSensorsHaveTriggerTime`, archived, 2025-11-22 |  | equal | sure (hash) |
| `fcn_DataClean_checkConsistencyOfStartEnd` | 2024-11-06, Sean |  | removed |  | `checkConsistencyOfStartEnd`, active, 2025-11-25 |  | began as main's version, changed since | sure (hash) |
| `fcn_DataClean_checkDataNameConsistency` | 2024-09-27, IVSG account |  | removed |  | `checkDataNameConsistency`, active, 2025-11-25<br>`fcn_DataClean_checkDataNameConsistency`, deprecated, 2025-11-25 |  | not proven | guess (same name) |
| `fcn_DataClean_checkDataStrictlyIncreasing` | 2024-12-10, IVSG account |  | kept |  | `checkDataStrictlyIncreasing`, active, 2025-11-25 |  | began as main's version, changed since | sure (hash) |
| `fcn_DataClean_checkDataTimeConsistency` | 2025-05-20, X. Cao | **changed; missing there** | removed |  | `checkDataTimeConsistency`, active, 2025-11-30 |  | began as the version of the split, changed since | sure (hash) |
| `fcn_DataClean_checkDataTimeConsistency_GPS` | 2024-11-24, IVSG account |  | removed |  | `checkDataTimeConsistency_GPS`, archived, 2025-11-22 |  | equal | sure (hash) |
| `fcn_DataClean_checkDataTimeConsistency_LiDARVelodyne` | 2024-11-30, X. Cao | new on main | never had it |  |  |  |  |  |
| `fcn_DataClean_checkDataTimeConsistency_TriggerBox` | 2024-12-09, X. Cao | **changed; missing there** | removed |  | `checkDataTimeConsistency_TriggerBox`, archived, 2025-11-25 |  | began as the version of the split, changed since | sure (hash) |
| `fcn_DataClean_checkFieldCountMatchesTimeCount` | 2024-11-07, Sean |  | removed |  | `checkFieldCountMatchesTimeCount`, active, 2025-11-25 |  | began as main's version, changed since | sure (hash) |
| `fcn_DataClean_checkFieldDifferencesForJumps` | 2024-11-14, Sean |  | removed |  | `checkFieldDifferencesForJumps`, active, 2025-11-25 |  | began as main's version, changed since | sure (hash) |
| `fcn_DataClean_checkFieldDifferencesForMissings` | 2024-12-10, IVSG account |  | removed |  | `checkFieldDifferencesForMissings`, active, 2025-11-25 |  | began as main's version, changed since | sure (hash) |
| `fcn_DataClean_checkIfFieldHasNaN` | 2024-09-27, IVSG account |  | kept |  |  |  |  |  |
| `fcn_DataClean_checkIfFieldHasRepeatedValues` | 2024-11-24, IVSG account |  | removed |  | `checkIfFieldHasRepeatedValues`, active, 2025-11-26 |  | began as main's version, changed since | sure (hash) |
| `fcn_DataClean_checkIfFieldInSensors` | 2024-11-24, IVSG account |  | removed |  | `checkIfFieldInSensors`, active, 2025-11-25 |  | began as main's version, changed since | sure (hash) |
| `fcn_DataClean_checkTimeRoundsCorrectly` | 2024-11-19, Sean |  | removed |  | `checkTimeRoundsCorrectly`, active, 2025-11-25 |  | began as main's version, changed since | sure (hash) |
| `fcn_DataClean_checkTimeSamplingConsistency` | 2025-05-20, X. Cao | **changed; missing there** | removed |  | `checkTimeSamplingConsistency`, active, 2026-01-27 |  | began as the version of the split, changed since | sure (hash) |
| `fcn_DataClean_cleanData` | 2025-05-20, X. Cao | changed | kept, changed on main |  |  |  |  |  |
| `fcn_DataClean_cleanData_demo` | 2025-05-20, X. Cao | new on main | never had it |  |  |  |  |  |
| `fcn_DataClean_cleanEncoderData` | 2021-01-07, Sean |  | kept |  |  |  |  |  |
| `fcn_DataClean_cleanGPSData` | 2024-09-27, IVSG account |  | kept |  |  |  |  |  |
| `fcn_DataClean_cleanIMUData` | 2021-01-07, Sean |  | kept |  |  |  |  |  |
| `fcn_DataClean_cleanLidarData` | 2021-10-15, Sean |  | kept |  |  |  |  |  |
| `fcn_DataClean_cleanNaming` | 2024-11-05, Sean |  | kept |  | `cleanNaming`, active, 2025-12-17 |  | not proven | guess (same name) |
| `fcn_DataClean_cleanRawDataBeforeTimeAlignment` | 2023-06-11, Sean |  | kept |  |  |  |  |  |
| `fcn_DataClean_cleanTime` | 2024-11-24, IVSG account |  | removed |  | `cleanTimeInStruct`, active, 2026-01-27<br>`fcn_DataClean_cleanTime_OLD`, deprecated, 2025-11-25<br>`cleanTime`, deprecated, 2025-11-25 |  | began as main's version, changed since | sure (hash) |
| `fcn_DataClean_convertROSTimeToSeconds` | 2024-09-27, IVSG account |  | removed |  | `convertROSTimeToSeconds`, active, 2025-11-25 |  | began as main's version, changed since | sure (hash) |
| `fcn_DataClean_correctTimeZoneErrorsInGPSTime` | 2024-09-27, IVSG account |  | removed |  | `correctTimeZoneErrorsInGPSTime`, active, 2025-11-25 |  | began as main's version, changed since | sure (hash) |
| `fcn_DataClean_createHashTable_LidarVelodyne` | 2023-09-11, X. Cao |  | to LOADDATA | `fcn_DataClean_createHashTable_LidarVelodyne`, deprecated, 2025-11-24 |  |  | equal | sure (hash) |
| `fcn_DataClean_determineDataType` | 2024-12-09, X. Cao | changed; not there, by reading | removed | `determineDataType`, active, 2025-11-24 |  |  | not proven | sure (named in that file or list) |
| `fcn_DataClean_determineInterpolateMethod` | 2024-10-10, IVSG account |  | kept |  |  |  |  |  |
| `fcn_DataClean_estimateStatesFromIncrementedStatesViaCumsum` | 2021-01-07, Sean |  | kept |  |  |  |  |  |
| `fcn_DataClean_exportXYZ_to_GoogleKML` | 2021-07-06, other author |  | kept |  |  |  |  |  |
| `fcn_DataClean_extractRTKLockedData` | 2024-10-10, X. Cao |  | kept |  |  |  |  |  |
| `fcn_DataClean_fillEmptyStructureVector` | 2021-01-10, other author |  | to LOADDATA | `fcn_DataClean_fillEmptyStructureVector`, deprecated, 2025-11-24 |  |  | equal | sure (hash) |
| `fcn_DataClean_fillGPSENUFields` | 2025-05-20, X. Cao | new on main | never had it |  |  | fcn_Transform_fillGPSENUFields, changed 2026-12-27 (heights) | not proven | guess (name) |
| `fcn_DataClean_fillGPSTimeFromROSTime` | 2024-11-24, IVSG account |  | removed |  | `fillGPSTimeFromROSTime`, active, 2025-11-25 |  | began as main's version, changed since | sure (hash) |
| `fcn_DataClean_fillMissingsInGPSUnits` | 2024-12-10, IVSG account |  | removed |  | `fillMissingsInGPSUnits`, active, 2025-11-25 |  | began as main's version, changed since | sure (hash) |
| `fcn_DataClean_fillPositionIncrementsFromGPSPosition` | 2021-01-10, other author |  | to LOADDATA | `fcn_DataClean_fillPositionIncrementsFromGPSPosition`, deprecated, 2025-11-24 |  |  | equal | sure (hash) |
| `fcn_DataClean_fillRawYawEstimatesFromGPSPosition` | 2021-01-10, other author |  | to LOADDATA | `fcn_DataClean_fillRawYawEstimatesFromGPSPosition`, deprecated, 2025-11-24 |  |  | equal | sure (hash) |
| `fcn_DataClean_fillRawYawEstimatesFromGPSVelocity` | 2021-01-10, other author |  | to LOADDATA | `fcn_DataClean_fillRawYawEstimatesFromGPSVelocity`, deprecated, 2025-11-24 |  |  | equal | sure (hash) |
| `fcn_DataClean_fillTestDataStructure` | 2024-11-14, Sean |  | to LOADDATA | `fillTestDataStructure`, active, 2025-11-24 |  |  | not proven | sure (named in that file or list) |
| `fcn_DataClean_fillTriggerTimes` | 2024-09-27, IVSG account |  | removed |  | `fillTriggerTimes`, deprecated, 2025-12-02 |  | began as main's version, changed since | sure (hash) |
| `fcn_DataClean_findExtrema` | 2023-08-07, X. Cao |  | kept |  |  |  |  |  |
| `fcn_DataClean_findLanesandBoundaries` | 2023-08-07, X. Cao |  | kept |  |  |  |  |  |
| `fcn_DataClean_findMatchingSensors` | 2024-09-27, IVSG account |  | to LOADDATA | `findMatchingSensors`, active, 2025-11-29 |  |  | not proven | guess (same name) |
| `fcn_DataClean_findNearPoints` | 2024-10-28, IVSG account |  | removed |  | `findNearPoints`, active, 2025-11-24 |  | began as main's version, changed since | sure (hash) |
| `fcn_DataClean_fitROSTime2GPSTime` | 2024-11-24, IVSG account |  | removed |  | `fitROSTime2GPSTime`, active, 2025-11-25 |  | began as main's version, changed since | sure (hash) |
| `fcn_DataClean_fixLowRateGPS` | 2025-05-20, X. Cao | new on main | never had it |  |  |  |  |  |
| `fcn_DataClean_grabTimeOffsetForVelodyneLiDAR` | 2024-08-21, X. Cao |  | removed |  | `grabTimeOffsetForVelodyneLiDAR`, archived, 2025-11-25 |  | began as main's version, changed since | sure (hash) |
| `fcn_DataClean_grabTriggerLockedTime` | 2024-07-15, X. Cao |  | kept |  |  |  |  |  |
| `fcn_DataClean_identifyDataByScenarioDate` | 2024-11-07, Sean |  | to LOADDATA | `identifyDataByScenarioDate`, active, 2025-11-24 |  |  | not proven | sure (named in that file or list) |
| `fcn_DataClean_initializeDataByType` | 2024-11-30, X. Cao | changed; not there, by reading | to LOADDATA | `initializeDataByType`, active, 2025-11-24 |  |  | not proven | sure (named in that file or list) |
| `fcn_DataClean_insertCleanedData` | 2024-09-27, IVSG account |  | kept |  |  |  |  |  |
| `fcn_DataClean_interpolateGPS` | 2025-05-20, X. Cao | new on main | never had it |  |  |  |  |  |
| `fcn_DataClean_loadMappingVanDataFromDB` | 2023-09-11, X. Cao |  | to LOADDATA | `fcn_DataClean_loadMappingVanDataFromDB`, deprecated, 2025-11-24 |  |  | equal | sure (hash) |
| `fcn_DataClean_loadMappingVanDataFromFile` | 2024-12-09, X. Cao | changed; not there, by reading | to LOADDATA | `loadMappingVanDataFromFile`, active, 2025-11-24 |  |  | not proven | sure (named in that file or list) |
| `fcn_DataClean_loadMatDataFromDirectories` | 2024-11-05, IVSG account |  | to LOADDATA | `loadMatDataFromDirectories`, active, 2025-11-24 |  |  | not proven | sure (named in that file or list) |
| `fcn_DataClean_loadRawData` | 2023-06-16, X. Cao |  | to LOADDATA | `fcn_DataClean_loadRawData`, deprecated, 2025-11-24 |  |  | equal | sure (hash) |
| `fcn_DataClean_loadRawDataFromDB_Garmin_GPS` | 2023-09-11, X. Cao |  | to LOADDATA | `fcn_DataClean_loadRawDataFromDB_Garmin_GPS`, deprecated, 2025-11-24 |  |  | equal | sure (hash) |
| `fcn_DataClean_loadRawDataFromDB_Hemisphere` | 2023-09-11, X. Cao |  | to LOADDATA | `fcn_DataClean_loadRawDataFromDB_Hemisphere`, deprecated, 2025-11-24 |  |  | equal | sure (hash) |
| `fcn_DataClean_loadRawDataFromDB_IMU_ADIS` | 2023-09-11, X. Cao |  | to LOADDATA | `fcn_DataClean_loadRawDataFromDB_IMU_ADIS`, deprecated, 2025-11-24 |  |  | equal | sure (hash) |
| `fcn_DataClean_loadRawDataFromDB_Novatel_GPS` | 2023-09-11, X. Cao |  | to LOADDATA | `fcn_DataClean_loadRawDataFromDB_Novatel_GPS`, deprecated, 2025-11-24 |  |  | equal | sure (hash) |
| `fcn_DataClean_loadRawDataFromDB_Sparkfun_GPS` | 2023-09-11, X. Cao |  | to LOADDATA | `fcn_DataClean_loadRawDataFromDB_Sparkfun_GPS`, deprecated, 2025-11-24 |  |  | equal | sure (hash) |
| `fcn_DataClean_loadRawDataFromDB_parseEncoder` | 2023-09-11, X. Cao |  | to LOADDATA | `fcn_DataClean_loadRawDataFromDB_parseEncoder`, deprecated, 2025-11-24 |  |  | equal | sure (hash) |
| `fcn_DataClean_loadRawDataFromDB_parseTrigger` | 2023-09-11, X. Cao |  | to LOADDATA | `fcn_DataClean_loadRawDataFromDB_parseTrigger`, deprecated, 2025-11-24 |  |  | equal | sure (hash) |
| `fcn_DataClean_loadRawDataFromDB_sickLIDAR` | 2023-09-11, X. Cao |  | to LOADDATA | `fcn_DataClean_loadRawDataFromDB_sickLIDAR`, deprecated, 2025-11-24 |  |  | equal | sure (hash) |
| `fcn_DataClean_loadRawDataFromDB_velodyneLIDAR` | 2023-09-11, X. Cao |  | to LOADDATA | `fcn_DataClean_loadRawDataFromDB_velodyneLIDAR`, deprecated, 2025-11-24 |  |  | equal | sure (hash) |
| `fcn_DataClean_loadRawDataFromDirectories` | 2024-12-09, X. Cao | changed; there: not known | to LOADDATA | `loadRawDataFromDirectories`, active, 2025-11-28 |  |  | not proven | sure (named in that file or list) |
| `fcn_DataClean_loadRawDataFromFile` | 2023-06-15, other author |  | to LOADDATA | `loadRawDataFromFile`, untested, not in use, 2025-11-24 |  |  | not proven | sure (named in that file or list) |
| `fcn_DataClean_loadRawDataFromFile_ADIS` | 2023-07-05, Sean |  | to LOADDATA | `loadRawDataFromFile_ADIS`, untested, not reached today, 2025-11-24 |  |  | not proven | sure (named in that file or list) |
| `fcn_DataClean_loadRawDataFromFile_Cameras` | 2024-10-10, X. Cao |  | to LOADDATA | `loadRawDataFromFile_Cameras`, untested, not in use, 2025-11-24 |  |  | not proven | sure (named in that file or list) |
| `fcn_DataClean_loadRawDataFromFile_Diagnostic` | 2024-10-03, Sean |  | to LOADDATA | `loadRawFromFile_Diagnostic`, active, 2025-11-24 |  |  | not proven | sure (named in that file or list) |
| `fcn_DataClean_loadRawDataFromFile_Encoder_RearWheels` | 2023-06-15, other author |  | to LOADDATA | `loadRawDataFromFile_Encoder_RearWheels`, untested, not in use, 2025-11-24 |  |  | not proven | guess (same name) |
| `fcn_DataClean_loadRawDataFromFile_Garmin_GPS` | 2023-07-05, Sean |  | to LOADDATA | `loadRawDataFromFile_Garmin_GPS`, untested, not reached today, 2025-11-24 |  |  | not proven | sure (named in that file or list) |
| `fcn_DataClean_loadRawDataFromFile_Hemisphere` | 2024-09-17, IVSG account |  | to LOADDATA | `loadRawDataFromFile_Hemisphere`, untested, not reached today, 2025-11-24 |  |  | not proven | sure (named in that file or list) |
| `fcn_DataClean_loadRawDataFromFile_IMU_ADIS` | 2024-09-17, IVSG account |  | to LOADDATA | `loadRawDataFromFile_IMU_ADIS`, untested, not reached today, 2025-11-24 |  |  | not proven | sure (named in that file or list) |
| `fcn_DataClean_loadRawDataFromFile_IMU_Novatel` | 2024-09-17, IVSG account |  | to LOADDATA | `loadRawDataFromFile_IMU_Novatel`, untested, not reached today, 2025-11-24 |  |  | not proven | sure (named in that file or list) |
| `fcn_DataClean_loadRawDataFromFile_IMU_Ouster` | 2024-11-30, X. Cao | changed; time meaning not there, by reading; rest not known | to LOADDATA | `loadRawDataFromFile_IMU_Ouster`, untested, not reached today, 2025-11-24 |  |  | not proven | sure (named in that file or list) |
| `fcn_DataClean_loadRawDataFromFile_Input_Steering` | 2023-06-15, other author |  | to LOADDATA | `loadRawDataFromFile_Input_Steering`, untested, not in use, 2025-11-24 |  |  | not proven | guess (same name) |
| `fcn_DataClean_loadRawDataFromFile_LiDARs` | 2024-07-10, X. Cao |  | to LOADDATA | `loadRawDataFromFile_LiDARs`, active, 2025-11-24 |  |  | not proven | sure (named in that file or list) |
| `fcn_DataClean_loadRawDataFromFile_NTRIP` | 2023-07-05, Sean |  | to LOADDATA | `loadRawDataFromFile_NTRIP`, untested, not in use, 2025-11-24 |  |  | not proven | sure (named in that file or list) |
| `fcn_DataClean_loadRawDataFromFile_Novatel_GPS` | 2023-07-05, Sean |  | to LOADDATA | `loadRawDataFromFile_Novatel_GPS`, untested, not reached today, 2025-11-24 |  |  | not proven | sure (named in that file or list) |
| `fcn_DataClean_loadRawDataFromFile_OusterLiDAR` | 2024-12-09, X. Cao | new on main | never had it |  |  |  |  |  |
| `fcn_DataClean_loadRawDataFromFile_ROSOut` | 2023-06-20, X. Cao |  | to LOADDATA | `loadRawDataFromFile_ROSOut`, untested, not in use, 2025-11-24 |  |  | not proven | sure (named in that file or list) |
| `fcn_DataClean_loadRawDataFromFile_SickLidar` | 2024-09-17, IVSG account |  | removed |  |  |  |  |  |
| `fcn_DataClean_loadRawDataFromFile_Sparkfun_GPS` | 2024-11-30, X. Cao | changed; time meaning not there, by reading; rest not known | to LOADDATA | `loadRawFromFile_GPSSparkfun`, active, 2025-11-24 |  |  | not proven | sure (named in that file or list) |
| `fcn_DataClean_loadRawDataFromFile_Sparkfun_GPS_merge` | 2023-08-31, X. Cao |  | to LOADDATA | `loadRawDataFromFile_Sparkfun_GPS_merge`, untested, not in use, 2025-11-24 |  |  | not proven | sure (named in that file or list) |
| `fcn_DataClean_loadRawDataFromFile_Transform` | 2023-07-05, Sean |  | to LOADDATA | `loadRawDataFromFile_Transform`, untested, not reached today, 2025-11-24 |  |  | not proven | sure (named in that file or list) |
| `fcn_DataClean_loadRawDataFromFile_parse_Encoder` | 2024-11-30, X. Cao | changed; time meaning not there, by reading; rest not known | to LOADDATA | `loadRawFromFile_Encoder`, active, 2025-11-24 |  |  | not proven | sure (named in that file or list) |
| `fcn_DataClean_loadRawDataFromFile_parse_Trigger` | 2024-11-30, X. Cao | changed; time meaning not there, by reading; rest not known | to LOADDATA | `loadRawFromFile_Trigger`, active, 2025-11-24 |  |  | not proven | sure (named in that file or list) |
| `fcn_DataClean_loadRawDataFromFile_sickLIDAR` | 2024-09-17, IVSG account |  | to LOADDATA | `loadRawFromFile_LidarSICK`, active, 2025-11-24 |  |  | not proven | sure (named in that file or list) |
| `fcn_DataClean_loadRawDataFromFile_velodyneLIDAR` | 2025-03-28, X. Cao | changed; time meaning not there, by reading; rest not known | to LOADDATA | `loadRawDataFromFile_velodyneLIDAR`, untested, not reached today, 2025-11-24 |  |  | not proven | sure (named in that file or list) |
| `fcn_DataClean_loadRawData_Encoder_RearWheels` | 2021-01-10, other author |  | to LOADDATA | `fcn_DataClean_loadRawData_Encoder_RearWheels`, deprecated, 2025-11-24 |  |  | equal | sure (hash) |
| `fcn_DataClean_loadRawData_Garmin_GPS` | 2021-01-10, other author |  | to LOADDATA | `fcn_DataClean_loadRawData_Garmin_GPS`, deprecated, 2025-11-24 |  |  | equal | sure (hash) |
| `fcn_DataClean_loadRawData_Hemisphere` | 2023-06-12, Sean |  | to LOADDATA | `fcn_DataClean_loadRawData_Hemisphere`, deprecated, 2025-11-24 |  |  | equal | sure (hash) |
| `fcn_DataClean_loadRawData_IMU_ADIS` | 2021-01-10, other author |  | to LOADDATA | `fcn_DataClean_loadRawData_IMU_ADIS`, deprecated, 2025-11-24 |  |  | equal | sure (hash) |
| `fcn_DataClean_loadRawData_IMU_Novatel` | 2021-01-10, other author |  | to LOADDATA | `fcn_DataClean_loadRawData_IMU_Novatel`, deprecated, 2025-11-24 |  |  | equal | sure (hash) |
| `fcn_DataClean_loadRawData_Input_Steering` | 2021-01-10, other author |  | to LOADDATA | `fcn_DataClean_loadRawData_Input_Steering`, deprecated, 2025-11-24 |  |  | equal | sure (hash) |
| `fcn_DataClean_loadRawData_Novatel_GPS` | 2021-07-08, other author |  | to LOADDATA | `fcn_DataClean_loadRawData_Novatel_GPS`, deprecated, 2025-11-24 |  |  | equal | sure (hash) |
| `fcn_DataClean_loadRawData_SickLidar` | 2023-06-16, X. Cao |  | to LOADDATA | `fcn_DataClean_loadRawData_SickLidar`, deprecated, 2025-11-24 |  |  | not proven | sure (named in that file or list) |
| `fcn_DataClean_loadRawData_old` | 2021-01-10, other author |  | to LOADDATA | `fcn_DataClean_loadRawData_old`, deprecated, 2025-11-24 |  |  | equal | sure (hash) |
| `fcn_DataClean_loadSigmaValuesFromRawData` | 2024-11-20, X. Cao | changed | kept, changed on main |  |  |  |  |  |
| `fcn_DataClean_mapROSTimeToGPSTime` | 2024-11-24, IVSG account |  | removed |  | `mapROSTimeToGPSTime`, archived, 2025-11-25 |  | began as main's version, changed since | sure (hash) |
| `fcn_DataClean_mappingVanRawDataQuery` | 2023-10-20, X. Cao |  | to LOADDATA | `fcn_DataClean_mappingVanRawDataQuery`, deprecated, 2025-11-24 |  |  | equal | sure (hash) |
| `fcn_DataClean_matchOtherSensorsToGPSUnits` | 2024-09-10, X. Cao |  | kept |  |  |  |  |  |
| `fcn_DataClean_medianFilterFromRawAndSigmaData` | 2024-11-30, X. Cao | changed | kept, changed on main |  |  |  |  |  |
| `fcn_DataClean_medianFilterViaIncrementTemplate` | 2023-06-19, other author |  | kept |  |  |  |  |  |
| `fcn_DataClean_mergeByTakingBayesianAverageOfSignals` | 2024-09-27, IVSG account |  | kept |  |  |  |  |  |
| `fcn_DataClean_mergeRawDataStructures` | 2024-10-22, Sean |  | to LOADDATA | `mergeRawDataStructures`, active, 2025-11-24 |  |  | not proven | sure (named in that file or list) |
| `fcn_DataClean_mergeSensors` | 2023-06-19, other author |  | kept |  |  |  |  |  |
| `fcn_DataClean_mergeSensorsByMethod` | 2024-11-05, IVSG account |  | kept |  |  |  |  |  |
| `fcn_DataClean_plotAllSources` | 2021-01-07, Sean |  | kept |  |  |  |  |  |
| `fcn_DataClean_plotAllYawSources` | 2021-01-07, Sean |  | kept |  |  |  |  |  |
| `fcn_DataClean_plotGenerateFigureNumber` | 2021-01-07, Sean |  | kept |  |  |  |  |  |
| `fcn_DataClean_plotRawData` | 2024-10-03, Sean |  | to LOADDATA | `plotRawData`, active, 2025-11-24 |  |  | not proven | sure (named in that file or list) |
| `fcn_DataClean_plotStructureData` | 2021-01-07, Sean |  | kept |  |  |  |  |  |
| `fcn_DataClean_plotVariableWithBounds` | 2021-01-07, Sean |  | kept |  |  |  |  |  |
| `fcn_DataClean_predictGPSTimeFromROSTime` | 2024-11-20, Sean |  | removed |  | `predictGPSTimeFromROSTime`, active, 2025-11-24 |  | began as main's version, changed since | sure (hash) |
| `fcn_DataClean_predictYawSigmaFromPosition` | 2021-01-10, other author |  | kept | `fcn_DataClean_predictYawSigmaFromPosition`, deprecated, 2025-11-24 |  |  | equal | sure (hash) |
| `fcn_DataClean_predictYawSigmaFromVelocity` | 2021-01-10, other author |  | kept | `fcn_DataClean_predictYawSigmaFromVelocity`, deprecated, 2025-11-24 |  |  | equal | sure (hash) |
| `fcn_DataClean_pullDataFromFieldAcrossAllSensors` | 2024-09-27, IVSG account |  | to LOADDATA | `pullDataFromFieldAcrossAll`, active, 2025-11-29 |  |  | not proven | sure (named in that file or list) |
| `fcn_DataClean_queryRawData` | 2023-10-20, X. Cao |  | to LOADDATA | `fcn_DataClean_queryRawData`, deprecated, 2025-11-24 |  |  | equal | sure (hash) |
| `fcn_DataClean_recalculateTriggerTimes` | 2024-11-24, IVSG account |  | removed |  | `recalculateTriggerTimes`, active, 2025-12-02 |  | began as main's version, changed since | sure (hash) |
| `fcn_DataClean_removeGPSJumps` | 2023-06-19, other author |  | kept |  |  |  |  |  |
| `fcn_DataClean_removeTimeGaps` | 2024-07-24, X. Cao |  | removed |  | `removeTimeGaps`, archived, 2025-11-22 |  | equal | sure (hash) |
| `fcn_DataClean_removeTimeGapsFromRawData` | 2024-07-15, X. Cao |  | removed |  | `removeTimeGapsFromRawData`, archived, 2025-11-22 |  | equal | sure (hash) |
| `fcn_DataClean_renameSensorsToStandardNames` | 2024-11-05, IVSG account |  | removed |  | `renameSensorsToStandardNames`, active, 2025-11-25<br>`fcn_DataClean_renameSensorsToStandardNames`, deprecated, 2025-11-25 |  | not proven | guess (same name) |
| `fcn_DataClean_roundROSTimeForGPSUnits` | 2024-11-18, Sean |  | removed |  | `roundROSTimeForGPSUnits`, archived, 2025-11-25 |  | began as main's version, changed since | sure (hash) |
| `fcn_DataClean_searchAllFieldsForNaN` | 2021-01-07, Sean |  | kept |  |  |  |  |  |
| `fcn_DataClean_sortSensorDataByGPSTime` | 2024-09-27, IVSG account |  | removed |  | `sortSensorDataByGPSTime`, active, 2025-11-25 |  | began as main's version, changed since | sure (hash) |
| `fcn_DataClean_stitchStructures` | 2024-09-24, Sean |  | to LOADDATA | `stitchStructures`, active, 2025-11-24 |  |  | not proven | sure (named in that file or list) |
| `fcn_DataClean_timeFilterData` | 2023-06-20, other author |  | kept |  |  |  |  |  |
| `fcn_DataClean_trimDataToCommonStartEndGPSTimes` | 2024-12-16, IVSG account |  | removed |  | `trimDataToCommonStartEndGPSTimes`, active, 2025-12-17 |  | began as main's version, changed since | sure (hash) |
| `fcn_DataClean_trimDataToCommonStartEndROSTimes` | 2024-08-27, X. Cao |  | removed |  | `trimDataToCommonStartEndROSTimes`, archived, 2025-11-22 |  | equal | sure (hash) |
| `fcn_DataClean_trimDataToCommonStartEndTriggerTimes` | 2024-11-24, IVSG account |  | removed |  | `trimDataToCommonStartEndTriggerTimes`, archived, 2025-11-25 |  | began as main's version, changed since | sure (hash) |
| `fcn_DataClean_trimRepeatsFromField` | 2024-09-27, IVSG account |  | removed |  | `trimRepeatsFromField`, active, 2025-11-30 |  | began as main's version, changed since | sure (hash) |
| `fcn_DebugTools_findStringInDirectory` | no |  | only there |  |  |  |  |  |
| `fcn_DebugTools_replaceStringInDirectory` | no |  | only there |  |  |  |  |  |
| `fcn_LaneDetection_filterPointCloudInROI` | 2025-05-20, X. Cao | new on main | never had it |  |  | its own box filter fcn_Transform_filterPointCloudInROI; not compared | not proven | guess (name) |
| `fcn_Transform_convertLLA2ENU` | 2024-11-21, X. Cao | new on main | never had it |  |  | fcn_Transform_convertLLA2ENU, changed 2026-12-27 (heights) | not proven | guess (name) |
| `fcn_Transform_transformLiDARToVehicle` | 2025-05-20, X. Cao | new on main | never had it |  |  | same name; not compared | not proven | guess (name) |
| `fnc_parallel_curve` | 2021-07-06, other author |  | kept |  |  |  |  |  |
| `fun_DataClean_extractENUCoordinatesFromGPS` | 2024-09-10, X. Cao |  | kept |  |  |  |  |  |

## Main scripts

| Script | main | January branch |
|---|---|---|
| `script_demo_DataClean` | yes; runs on a fresh copy since 2026-12-27 | no |
| `script_mainDataClean_mappingVan` | yes; batch menu repaired 2026-12-27 | yes, with the newer library list |
| `script_mainDataClean_loadAndSaveAllSitesRawData` | yes | removed |
| `script_checkOusterLiDAR_Range`, `script_checkOusterLiDAR_data` | yes | never had them |
| `script_create_example_dataSets` | yes | removed; TimeClean has an archived copy |
| `script_mainDataClean`, `script_geoplotSparkFunGPS`, `script_compareGPSTimeFromDifferentMessages`, `script_mainDataClean_2021_01_07`, `script_main_laneChange` | yes | yes |
