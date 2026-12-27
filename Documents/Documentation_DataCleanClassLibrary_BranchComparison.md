# DataCleanClassLibrary compared with LoadRawDataToMATLAB and TimeClean

Made 2026-12-27 by Claude for Sean Brennan. A snapshot: no code was changed for it, and nothing was run in the other repos.

## Summary

1. This library's `main` has 157 functions. 108 of them also have a version in another repo; 49 exist only here.
2. Of the 108: 35 are the same code (28 identical files in LoadRawDataToMATLAB, 7 renamed ones in TimeClean), and 73 have changed or are not proven equal.
3. Where the 108 went: 63 to LoadRawDataToMATLAB, 41 to TimeClean, 4 to TransformClassLibrary. No function went to both of the first two.
4. **Newest loading functions: LoadRawDataToMATLAB** (September to November 2025). **Newest time functions: TimeClean** (November 2025 to January 2026). Main's are from May 2025 or earlier.
5. **Newest merging, filtering and plotting functions: only here.**
6. After the two versions of this library parted, main received changes to 18 functions and 13 new ones, all by X. Cao. The other repos started from the version without them.
7. Of these, one missing piece of behavior is proven: TimeClean has no trigger times for the Ouster LiDAR. For 9 loading functions it is not known.
8. Time checks (Q008): TimeClean started from the version with the checks switched **on**. 27 of its 29 are live now.
9. Lost if the January branch wins as it is: main's changes to 18 functions, and 9 new functions that exist nowhere else.
10. Lost if main wins as it is: Sean's work since September 2025, among it 20 loading functions with tests and the 26 active time functions.

## Directions

**Q012: Where should this library go?** (It replaces Q009.)

**(A) Finish the split (Claude's recommendation).** LoadRawDataToMATLAB loads, TimeClean names sensors and repairs time, TransformClassLibrary converts coordinates, and this library keeps merging, filtering and plotting. The base here is the January branch, plus main's changes from section 4.
- Why: it is Sean's own newest work, both other libraries exist, and almost nothing is in two places by plan.
- **Weakest point:** what stays here does not work yet. On the January branch the main function, `cleanData`, calls 11 functions that were removed, and only 8 of the 43 functions that stay have a test script. After the split, this library must first get a working main function.
- One loop to cut: TimeClean's `cleanNaming` calls `fcn_DataClean_mergeSensorsByMethod`, which is only here. Nothing else calls it on the January branch, so moving that one function to TimeClean is enough.
- The test that would show it is wrong: run one recording through all three libraries. If it stops for more than missing or renamed functions, the split is not ready.
- M1 to M10: M2, M3 and M6 to M9 belong in LoadRawDataToMATLAB's demo (it already shows M7, M8 and the merge). M1 belongs in TimeClean's demo, which already has it. M4 comes with LoadRawDataToMATLAB's `identifyDataByScenarioDate`. M5 is per library. This library's demo then shows only merging and filtering.
- Batch menu (M10): stays here, repaired as on 2026-12-27, and calls TimeClean's `cleanTimeInStruct` in place of `fcn_DataClean_cleanData`.

**(B) Main is the base.** This library stays whole; the January branch is set aside.
- Why: the demo runs today, and X. Cao's work is already in.
- **Weakest point:** it drops the newest loading and time functions, or they must be copied back one by one. The two other libraries would then be second copies that drift.
- M1 to M10: as Sean chose on 2026-12-27: M1 to M9 into this demo, the menu repaired here. The time checks (Q008) must be switched on first.

**(C) Join the three again.** LoadRawDataToMATLAB and TimeClean come back into this library, newest version of each function.
- Why: one place, one release, no library needs another.
- **Weakest point:** it undoes a split that already has releases (LoadRawDataToMATLAB has at least five), and every function is renamed a second time. It is the most work.
- M1 to M10: all go into this one demo, written against the newest functions. The menu stays here.

**In every direction**, the 18 changes and 9 functions of section 4 need a decision first; they exist only on main.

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

**Changed functions (18).**

| Functions | Belongs to (direction A) | Is main's change there? |
|---|---|---|
| `calculateTriggerTime_AllSensors` | TimeClean | **No, proven.** 23 lines: trigger times for the Ouster LiDAR |
| `checkTimeSamplingConsistency` | TimeClean | No, proven. One line, in a value kept for display: GPS_Time in place of Trigger_Time |
| `checkDataTimeConsistency` | TimeClean | No, proven. It is the switched-off checks, so not wanted |
| `FindMaxAndMinTime`, `checkDataTimeConsistency_TriggerBox` | TimeClean | No, proven. Only spaces and comments |
| `initializeDataByType` | LoadRawDataToMATLAB | **Not known, and it matters.** Main adds `Bag_Time` and changes what `ROS_Time` means: when the data was made, no longer when it arrived in the bag |
| `determineDataType`, `loadMappingVanDataFromFile`, `loadRawDataFromDirectories`, `loadRawDataFromFile_` IMU_Ouster, Sparkfun_GPS, parse_Encoder, parse_Trigger, velodyneLIDAR | LoadRawDataToMATLAB | Not known |
| `calculateGPSVelocity`, `cleanData`, `loadSigmaValuesFromRawData`, `medianFilterFromRawAndSigmaData` | stays here | Not on the January branch |

## 5. What must still be compared line by line

The same name can hide different code. In order of importance:
1. **The 9 loading functions above:** main against LoadRawDataToMATLAB. First `initializeDataByType`, for `Bag_Time` and the meaning of `ROS_Time`. A request asks for the hash of each file at its first commit there; with it, most may be settled without reading.
2. **`cleanNaming`:** active here and in TimeClean, changed there in December 2025.
3. **`checkDataStrictlyIncreasing`:** active here and in TimeClean.
4. **`calculateTriggerTime_AllSensors`:** the Ouster lines, against TimeClean's newer `recalculateTriggerTimes`.
5. **The four functions shared with TransformClassLibrary.**
6. **Two faults repaired here on 2026-12-27 that TimeClean's files started with:** a save that overwrites an example data file (`cleanTime`), and a stop in `checkIfFieldHasRepeatedValues` when values do repeat. Whether they are still there is not known.

## How the matches were made

- **Read from:** here `main` 998dfaa (2025-05-20) and the January branch be4d94c (2026-01-27); LoadRawDataToMATLAB `main` 67da2a9, code last changed in aa5a613 (2025-11-29); TimeClean `main` fd9aace (2026-01-27). The other repos' names, dates, hashes and statements are their own sessions' lists (REQ_LoadRawDataToMATLAB_W009 and W011, REQ_TimeClean_W001 and W012). Their folders were not read.
- **Sure (hash):** the file there has the hash of a version of the file here, or of that version after the rename. Sean's rename tool (on the January branch) was repeated on all 792 versions in this repo's history, and the results were compared with the hashes in the lists. 40 of TimeClean's 46 files are proven this way.
- **Sure (named in that file or list):** the other repo names the old function. That proves where it came from, not that the code is the same.
- **Guess:** only the name matches.
- **"Not proven"** does not mean different: a renamed file with one changed comment has another hash.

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
| `fcn_DataClean_determineDataType` | 2024-12-09, X. Cao | changed; there: not known | removed | `determineDataType`, active, 2025-11-24 |  |  | not proven | sure (named in that file or list) |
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
| `fcn_DataClean_initializeDataByType` | 2024-11-30, X. Cao | changed; there: not known | to LOADDATA | `initializeDataByType`, active, 2025-11-24 |  |  | not proven | sure (named in that file or list) |
| `fcn_DataClean_insertCleanedData` | 2024-09-27, IVSG account |  | kept |  |  |  |  |  |
| `fcn_DataClean_interpolateGPS` | 2025-05-20, X. Cao | new on main | never had it |  |  |  |  |  |
| `fcn_DataClean_loadMappingVanDataFromDB` | 2023-09-11, X. Cao |  | to LOADDATA | `fcn_DataClean_loadMappingVanDataFromDB`, deprecated, 2025-11-24 |  |  | equal | sure (hash) |
| `fcn_DataClean_loadMappingVanDataFromFile` | 2024-12-09, X. Cao | changed; there: not known | to LOADDATA | `loadMappingVanDataFromFile`, active, 2025-11-24 |  |  | not proven | sure (named in that file or list) |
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
| `fcn_DataClean_loadRawDataFromFile_ADIS` | 2023-07-05, Sean |  | to LOADDATA | `loadRawDataFromFile_ADIS`, untested, in use, 2025-11-24 |  |  | not proven | sure (named in that file or list) |
| `fcn_DataClean_loadRawDataFromFile_Cameras` | 2024-10-10, X. Cao |  | to LOADDATA | `loadRawDataFromFile_Cameras`, untested, not in use, 2025-11-24 |  |  | not proven | sure (named in that file or list) |
| `fcn_DataClean_loadRawDataFromFile_Diagnostic` | 2024-10-03, Sean |  | to LOADDATA | `loadRawFromFile_Diagnostic`, active, 2025-11-24 |  |  | not proven | sure (named in that file or list) |
| `fcn_DataClean_loadRawDataFromFile_Encoder_RearWheels` | 2023-06-15, other author |  | to LOADDATA | `loadRawDataFromFile_Encoder_RearWheels`, untested, not in use, 2025-11-24 |  |  | not proven | guess (same name) |
| `fcn_DataClean_loadRawDataFromFile_Garmin_GPS` | 2023-07-05, Sean |  | to LOADDATA | `loadRawDataFromFile_Garmin_GPS`, untested, in use, 2025-11-24 |  |  | not proven | sure (named in that file or list) |
| `fcn_DataClean_loadRawDataFromFile_Hemisphere` | 2024-09-17, IVSG account |  | to LOADDATA | `loadRawDataFromFile_Hemisphere`, untested, in use, 2025-11-24 |  |  | not proven | sure (named in that file or list) |
| `fcn_DataClean_loadRawDataFromFile_IMU_ADIS` | 2024-09-17, IVSG account |  | to LOADDATA | `loadRawDataFromFile_IMU_ADIS`, untested, in use, 2025-11-24 |  |  | not proven | sure (named in that file or list) |
| `fcn_DataClean_loadRawDataFromFile_IMU_Novatel` | 2024-09-17, IVSG account |  | to LOADDATA | `loadRawDataFromFile_IMU_Novatel`, untested, in use, 2025-11-24 |  |  | not proven | sure (named in that file or list) |
| `fcn_DataClean_loadRawDataFromFile_IMU_Ouster` | 2024-11-30, X. Cao | changed; there: not known | to LOADDATA | `loadRawDataFromFile_IMU_Ouster`, untested, in use, 2025-11-24 |  |  | not proven | sure (named in that file or list) |
| `fcn_DataClean_loadRawDataFromFile_Input_Steering` | 2023-06-15, other author |  | to LOADDATA | `loadRawDataFromFile_Input_Steering`, untested, not in use, 2025-11-24 |  |  | not proven | guess (same name) |
| `fcn_DataClean_loadRawDataFromFile_LiDARs` | 2024-07-10, X. Cao |  | to LOADDATA | `loadRawDataFromFile_LiDARs`, active, 2025-11-24 |  |  | not proven | sure (named in that file or list) |
| `fcn_DataClean_loadRawDataFromFile_NTRIP` | 2023-07-05, Sean |  | to LOADDATA | `loadRawDataFromFile_NTRIP`, untested, not in use, 2025-11-24 |  |  | not proven | sure (named in that file or list) |
| `fcn_DataClean_loadRawDataFromFile_Novatel_GPS` | 2023-07-05, Sean |  | to LOADDATA | `loadRawDataFromFile_Novatel_GPS`, untested, in use, 2025-11-24 |  |  | not proven | sure (named in that file or list) |
| `fcn_DataClean_loadRawDataFromFile_OusterLiDAR` | 2024-12-09, X. Cao | new on main | never had it |  |  |  |  |  |
| `fcn_DataClean_loadRawDataFromFile_ROSOut` | 2023-06-20, X. Cao |  | to LOADDATA | `loadRawDataFromFile_ROSOut`, untested, not in use, 2025-11-24 |  |  | not proven | sure (named in that file or list) |
| `fcn_DataClean_loadRawDataFromFile_SickLidar` | 2024-09-17, IVSG account |  | removed |  |  |  |  |  |
| `fcn_DataClean_loadRawDataFromFile_Sparkfun_GPS` | 2024-11-30, X. Cao | changed; there: not known | to LOADDATA | `loadRawFromFile_GPSSparkfun`, active, 2025-11-24 |  |  | not proven | sure (named in that file or list) |
| `fcn_DataClean_loadRawDataFromFile_Sparkfun_GPS_merge` | 2023-08-31, X. Cao |  | to LOADDATA | `loadRawDataFromFile_Sparkfun_GPS_merge`, untested, not in use, 2025-11-24 |  |  | not proven | sure (named in that file or list) |
| `fcn_DataClean_loadRawDataFromFile_Transform` | 2023-07-05, Sean |  | to LOADDATA | `loadRawDataFromFile_Transform`, untested, in use, 2025-11-24 |  |  | not proven | sure (named in that file or list) |
| `fcn_DataClean_loadRawDataFromFile_parse_Encoder` | 2024-11-30, X. Cao | changed; there: not known | to LOADDATA | `loadRawFromFile_Encoder`, active, 2025-11-24 |  |  | not proven | sure (named in that file or list) |
| `fcn_DataClean_loadRawDataFromFile_parse_Trigger` | 2024-11-30, X. Cao | changed; there: not known | to LOADDATA | `loadRawFromFile_Trigger`, active, 2025-11-24 |  |  | not proven | sure (named in that file or list) |
| `fcn_DataClean_loadRawDataFromFile_sickLIDAR` | 2024-09-17, IVSG account |  | to LOADDATA | `loadRawFromFile_LidarSICK`, active, 2025-11-24 |  |  | not proven | sure (named in that file or list) |
| `fcn_DataClean_loadRawDataFromFile_velodyneLIDAR` | 2025-03-28, X. Cao | changed; there: not known | to LOADDATA | `loadRawDataFromFile_velodyneLIDAR`, untested, in use, 2025-11-24 |  |  | not proven | sure (named in that file or list) |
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
