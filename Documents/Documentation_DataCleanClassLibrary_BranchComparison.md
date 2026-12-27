# DataCleanClassLibrary: `main` compared with the January 2026 branch

Made on 2026-12-27 by Claude, for Sean Brennan's comparison of several repos. It is a snapshot; nothing in the code was changed for it.

- **main**: commit 998dfaa, 2025-05-20, "Create script_demo_DataClean" (X. Cao).
- **January branch**: `ROS_Time_sample_intervals_match_centiSeconds_in_GPS_sensors`, commit be4d94c, 2026-01-27, "Significant clean-up work" (Sean Brennan). Not merged.
- **The split**: both share everything up to commit 15a3af0 of Sean's work (2025-01-10). After it, the January branch has one commit. `main` also has X. Cao's 8 commits, from 2024-11-20 to 2025-05-20, which the January branch never received.

## In short

| | Functions |
|---|---|
| In both, still active | 43 |
| Moved to a `DEPRECATED_TO_LOADDATA` folder on the January branch | 60 |
| Removed on the January branch | 41 |
| Only on main, added after the split | 13 |
| Only on the January branch | 2 |
| **All** | **159** |

1. The January branch seems to split this library in three: loading goes to LoadRawDataToMATLAB (stated there), time cleaning goes to a library whose functions start with `fcn_TimeClean_` (a guess, from the evidence below), and the rest stays here.
2. The January branch is not finished. Its active files still call functions by their old names that it moved to the deprecated folder or removed. By reading, its cleaning function cannot run without them.
3. Taking either version alone loses work: X. Cao's changes are only on main, and Sean's split is only on the January branch.

## Libraries the January branch installs

From its `script_mainDataClean_mappingVan.m`, lines 230 to 272. main installs the same list, except where noted.

| Library | Release on the January branch | On main |
|---|---|---|
| DebugTools | DebugTools_v2025_09_26b | DebugTools_v2024_12_16 |
| LoadRawDataToMATLAB | LoadRawDataToMATLAB_v2025_09_23b (repo `FieldDataCollection_DataCollectionProcedures_LoadRawDataToMATLAB`) | not installed |
| PathClass | PathClass_v2024_03_14 | same |
| GPSClass | GPSClass_v2023_06_29 | same |
| LineFitting | LineFitting_v2023_07_24 | same |
| FindCircleRadius | FindCircleRadius_v2023_08_02 | same |
| BreakDataIntoLaps | BreakDataIntoLaps_v2023_08_25 | same |
| PlotRoad | PlotRoad_v2024_11_07 | same |
| GeometryClass | GeometryClass_v2024_08_28 | same |

**Not installed, but expected:** a time-cleaning library. The branch gives no repo name and no release for it. The evidence is in `script_test_fcn_DebugTools_replaceStringInDirectory.m` (lines 75 to 81), which renames `_DataClean_` to `_TimeClean_` in folders named `DEPRECATED_TO_TIMECLEAN`, `DEPRECATED_TO_TIMECLEAN_UNUSED` and `DEPRECATED_TO_TIMECLEAN_ROOT`. Those folders are not in the commit.

Two older scripts there, `script_mainDataClean.m` and `script_geoplotSparkFunGPS.m`, install older releases of DebugTools, PathClass and GPSClass, as they do on main.

## Functions

How to read the table:
- **On main / January branch**: the folder, or "no".
- **Content**: compared by git's hash. "Main changed since the split" means that work on main would be lost if the January version were taken as it is.
- **Expected from**: the library the January branch seems to expect the function from. **Basis** says why; "guess" marks a guess. The `DEPRECATED_TO_LOADDATA` folder name is the basis for most loading functions. Two files state it themselves.
- **Test**: whether a test script of the same name exists, on main / on the January branch.
- **Still called there by**: active files of the January branch that call the function although it was moved or removed.
- **Changed 2026-12-27**: changed by Claude on the branch `claude/2026-12-27-kit-add`, on top of main.
- **Other repos**: left empty for the comparison with the other libraries.

| Function | On main | January branch | Content | Expected from | Basis | Test | Still called there by | Changed 2026-12-27 | Other repos |
|---|---|---|---|---|---|---|---|---|---|
| `Database` | Database | Database | same | stays here |  | no / no |  |  |  |
| `MapDatabase` | MapDatabase | MapDatabase | same | stays here |  | no / no |  |  |  |
| `UNCHECKED_fcn_DataClean_checkDataPoseConsistency` | Functions | Functions | same | stays here |  | no / no |  |  |  |
| `fcn_DataClean_AddLocationToLidar` | Functions | Functions | same | stays here |  | no / no |  |  |  |
| `fcn_DataClean_FindMaxAndMinTime` | Functions | no | main changed since the split | TimeClean | guess | no / no |  |  |  |
| `fcn_DataClean_KFmergeStateAndStateDerivative` | Functions | Functions | same | stays here |  | no / no |  |  |  |
| `fcn_DataClean_alignToGPSTimeAllData` | Functions | no | main unchanged since the split | TimeClean | guess | no / no | `script_mainDataClean_2021_01_07`, `script_main_laneChange`, `script_mainDataClean` |  |  |
| `fcn_DataClean_bayesianAverageMatrixForm` | Functions | Functions | same | stays here |  | no / no |  |  |  |
| `fcn_DataClean_calculateConfidenceInterval` | Functions | no | added on main after the split | ? | the branch does not know it | no / no |  |  |  |
| `fcn_DataClean_calculateGPSTimeForMergedData` | Functions | no | main unchanged since the split | TimeClean | guess | no / no |  |  |  |
| `fcn_DataClean_calculateGPSVelocity` | Functions | Functions | changed on main | stays here |  | no / no |  |  |  |
| `fcn_DataClean_calculateROSTimeforVelodyneLiDAR` | Functions | no | added on main after the split | ? | the branch does not know it | yes / no |  |  |  |
| `fcn_DataClean_calculateSigmaValuesFromRawData` | Functions | no | added on main after the split | ? | the branch does not know it | yes / no |  |  |  |
| `fcn_DataClean_calculateSigmas_GPS` | Functions | no | added on main after the split | ? | the branch does not know it | no / no |  |  |  |
| `fcn_DataClean_calculateTriggerTime_AllSensors` | Functions | no | main changed since the split | TimeClean | guess | yes / no | `fcn_DataClean_cleanData` |  |  |
| `fcn_DataClean_calculateTriggerTime_Velodyne` | Functions | no | main unchanged since the split | TimeClean | guess | no / no |  |  |  |
| `fcn_DataClean_checkAllSensorsHaveTriggerTime` | Functions | no | main unchanged since the split | TimeClean | guess | yes / no |  |  |  |
| `fcn_DataClean_checkConsistencyOfStartEnd` | Functions | no | main unchanged since the split | TimeClean | guess | yes / no | `UNCHECKED_script_test_fcn_DataClean_checkDataPoseConsistency` |  |  |
| `fcn_DataClean_checkDataNameConsistency` | Functions | no | main unchanged since the split | TimeClean | guess | yes / no | `fcn_DataClean_cleanNaming` |  |  |
| `fcn_DataClean_checkDataStrictlyIncreasing` | Functions | Functions | same | stays here |  | yes / yes |  |  |  |
| `fcn_DataClean_checkDataTimeConsistency` | Functions | no | main changed since the split | TimeClean | guess | yes / no | `fcn_DataClean_cleanData` |  |  |
| `fcn_DataClean_checkDataTimeConsistency_GPS` | Functions | no | main unchanged since the split | TimeClean | guess | yes / no |  |  |  |
| `fcn_DataClean_checkDataTimeConsistency_LiDARVelodyne` | Functions | no | added on main after the split | ? | the branch does not know it | no / no |  |  |  |
| `fcn_DataClean_checkDataTimeConsistency_TriggerBox` | Functions | no | main changed since the split | TimeClean | guess | no / no | `script_compareGPSTimeFromDifferentMessages` |  |  |
| `fcn_DataClean_checkFieldCountMatchesTimeCount` | Functions | no | main unchanged since the split | TimeClean | guess | yes / no |  |  |  |
| `fcn_DataClean_checkFieldDifferencesForJumps` | Functions | no | main unchanged since the split | TimeClean | guess | yes / no |  |  |  |
| `fcn_DataClean_checkFieldDifferencesForMissings` | Functions | no | main unchanged since the split | TimeClean | guess | yes / no |  |  |  |
| `fcn_DataClean_checkIfFieldHasNaN` | Functions | Functions | same | stays here |  | yes / yes |  |  |  |
| `fcn_DataClean_checkIfFieldHasRepeatedValues` | Functions | no | main unchanged since the split | TimeClean | guess | yes / no | `UNCHECKED_fcn_DataClean_checkDataPoseConsistency` | yes |  |
| `fcn_DataClean_checkIfFieldInSensors` | Functions | no | main unchanged since the split | TimeClean | guess | yes / no | `UNCHECKED_fcn_DataClean_checkDataPoseConsistency` |  |  |
| `fcn_DataClean_checkTimeRoundsCorrectly` | Functions | no | main unchanged since the split | TimeClean | guess | yes / no |  |  |  |
| `fcn_DataClean_checkTimeSamplingConsistency` | Functions | no | main changed since the split | TimeClean | guess | yes / no | `UNCHECKED_fcn_DataClean_checkDataPoseConsistency` |  |  |
| `fcn_DataClean_cleanData` | Functions | Functions | changed on main | stays here |  | yes / yes |  |  |  |
| `fcn_DataClean_cleanData_demo` | Functions | no | added on main after the split | ? | the branch does not know it | no / no |  |  |  |
| `fcn_DataClean_cleanEncoderData` | Functions | Functions | same | stays here |  | no / no |  |  |  |
| `fcn_DataClean_cleanGPSData` | Functions | Functions | same | stays here |  | no / no |  |  |  |
| `fcn_DataClean_cleanIMUData` | Functions | Functions | same | stays here |  | no / no |  |  |  |
| `fcn_DataClean_cleanLidarData` | Functions | Functions | same | stays here |  | no / no |  |  |  |
| `fcn_DataClean_cleanNaming` | Functions | Functions | same | stays here |  | yes / yes |  |  |  |
| `fcn_DataClean_cleanRawDataBeforeTimeAlignment` | Functions | Functions | same | stays here |  | no / no |  |  |  |
| `fcn_DataClean_cleanTime` | Functions | no | main unchanged since the split | TimeClean | guess | yes / no |  | yes |  |
| `fcn_DataClean_convertROSTimeToSeconds` | Functions | no | main unchanged since the split | TimeClean | guess | yes / no | `fcn_DataClean_cleanData` |  |  |
| `fcn_DataClean_correctTimeZoneErrorsInGPSTime` | Functions | no | main unchanged since the split | TimeClean | guess | yes / no | `fcn_DataClean_cleanData` |  |  |
| `fcn_DataClean_createHashTable_LidarVelodyne` | Functions/fcn_DataClean_loadRawData | Functions/DEPRECATED_TO_LOADDATA/fcn_DataClean_loadRawData | same | LoadRawDataToMATLAB | folder name | no / no |  |  |  |
| `fcn_DataClean_determineDataType` | Functions/fcn_DataClean_loadRawData | no | main changed since the split | LoadRawDataToMATLAB | its new name is in comments there | yes / yes | `script_test_fcn_DebugTools_findStringInDirectory`, `script_test_fcn_DebugTools_replaceStringInDirectory` |  |  |
| `fcn_DataClean_determineInterpolateMethod` | Functions | Functions | same | stays here |  | yes / yes |  |  |  |
| `fcn_DataClean_estimateStatesFromIncrementedStatesViaCumsum` | Functions | Functions | same | stays here |  | no / no |  |  |  |
| `fcn_DataClean_exportXYZ_to_GoogleKML` | Functions | Functions | same | stays here |  | no / no |  |  |  |
| `fcn_DataClean_extractRTKLockedData` | Functions | Functions | same | stays here |  | no / no |  |  |  |
| `fcn_DataClean_fillEmptyStructureVector` | Functions/fcn_DataClean_loadRawData | Functions/DEPRECATED_TO_LOADDATA/fcn_DataClean_loadRawData | same | LoadRawDataToMATLAB | folder name | no / no |  |  |  |
| `fcn_DataClean_fillGPSENUFields` | Functions | no | added on main after the split | ? | the branch does not know it | no / no |  | yes |  |
| `fcn_DataClean_fillGPSTimeFromROSTime` | Functions | no | main unchanged since the split | TimeClean | guess | yes / no |  |  |  |
| `fcn_DataClean_fillMissingsInGPSUnits` | Functions | no | main unchanged since the split | TimeClean | guess | yes / no | `fcn_DataClean_cleanData` |  |  |
| `fcn_DataClean_fillPositionIncrementsFromGPSPosition` | Functions/fcn_DataClean_loadRawData | Functions/DEPRECATED_TO_LOADDATA/fcn_DataClean_loadRawData | same | LoadRawDataToMATLAB | folder name | no / no |  |  |  |
| `fcn_DataClean_fillRawYawEstimatesFromGPSPosition` | Functions/fcn_DataClean_loadRawData | Functions/DEPRECATED_TO_LOADDATA/fcn_DataClean_loadRawData<br>Functions/DEPRECATED_TO_LOADDATA/fcn_DataClean_loadRawData/ToIsaiah | same | LoadRawDataToMATLAB | folder name; a second copy in a folder ToIsaiah | no / no |  |  |  |
| `fcn_DataClean_fillRawYawEstimatesFromGPSVelocity` | Functions/fcn_DataClean_loadRawData | Functions/DEPRECATED_TO_LOADDATA/fcn_DataClean_loadRawData<br>Functions/DEPRECATED_TO_LOADDATA/fcn_DataClean_loadRawData/ToIsaiah | same | LoadRawDataToMATLAB | folder name; a second copy in a folder ToIsaiah | no / no |  |  |  |
| `fcn_DataClean_fillTestDataStructure` | Functions | Functions/DEPRECATED_TO_LOADDATA | same | LoadRawDataToMATLAB | folder name | yes / yes | `UNCHECKED_script_test_fcn_DataClean_checkDataPoseConsistency`, `script_mainDataClean_mappingVan` | yes |  |
| `fcn_DataClean_fillTriggerTimes` | Functions | no | main unchanged since the split | TimeClean | guess | no / no |  |  |  |
| `fcn_DataClean_findExtrema` | Functions | Functions | same | stays here |  | no / no |  |  |  |
| `fcn_DataClean_findLanesandBoundaries` | Functions | Functions | same | stays here |  | no / no |  |  |  |
| `fcn_DataClean_findMatchingSensors` | Functions | Functions/DEPRECATED_TO_LOADDATA | same | LoadRawDataToMATLAB | folder name | yes / yes | `fcn_DataClean_mergeSensorsByMethod` |  |  |
| `fcn_DataClean_findNearPoints` | Functions | no | main unchanged since the split | TimeClean | guess | yes / no |  |  |  |
| `fcn_DataClean_fitROSTime2GPSTime` | Functions | no | main unchanged since the split | TimeClean | guess | yes / no |  |  |  |
| `fcn_DataClean_fixLowRateGPS` | Functions | no | added on main after the split | ? | the branch does not know it | no / no |  |  |  |
| `fcn_DataClean_grabTimeOffsetForVelodyneLiDAR` | Functions | no | main unchanged since the split | TimeClean | guess | no / no |  |  |  |
| `fcn_DataClean_grabTriggerLockedTime` | (root) | (root) | same | stays here |  | no / no |  |  |  |
| `fcn_DataClean_identifyDataByScenarioDate` | Functions | Functions/DEPRECATED_TO_LOADDATA | same | LoadRawDataToMATLAB | folder name | yes / yes |  |  |  |
| `fcn_DataClean_initializeDataByType` | Functions | Functions/DEPRECATED_TO_LOADDATA | changed on main | LoadRawDataToMATLAB | folder name | yes / yes |  |  |  |
| `fcn_DataClean_insertCleanedData` | Functions | Functions | same | stays here |  | no / no |  |  |  |
| `fcn_DataClean_interpolateGPS` | Functions | no | added on main after the split | ? | the branch does not know it | no / no |  |  |  |
| `fcn_DataClean_loadMappingVanDataFromDB` | Functions/fcn_DataClean_loadRawData | Functions/DEPRECATED_TO_LOADDATA/fcn_DataClean_loadRawData | same | LoadRawDataToMATLAB | folder name | yes / yes |  |  |  |
| `fcn_DataClean_loadMappingVanDataFromFile` | Functions/fcn_DataClean_loadRawData | Functions/DEPRECATED_TO_LOADDATA | changed on main | LoadRawDataToMATLAB | folder name | yes / yes | `script_geoplotSparkFunGPS`, `script_mainDataClean_mappingVan` |  |  |
| `fcn_DataClean_loadMatDataFromDirectories` | Functions | Functions/DEPRECATED_TO_LOADDATA | changed on the January branch | LoadRawDataToMATLAB | **stated in the file** | yes / yes | `script_mainDataClean_mappingVan` | yes |  |
| `fcn_DataClean_loadRawData` | Functions/fcn_DataClean_loadRawData | Functions/DEPRECATED_TO_LOADDATA/fcn_DataClean_loadRawData | same | LoadRawDataToMATLAB | folder name | no / no | `script_mainDataClean_2021_01_07`, `script_main_laneChange` |  |  |
| `fcn_DataClean_loadRawDataFromDB_Garmin_GPS` | Functions/fcn_DataClean_loadRawData | Functions/DEPRECATED_TO_LOADDATA/fcn_DataClean_loadRawData | same | LoadRawDataToMATLAB | folder name | no / no |  |  |  |
| `fcn_DataClean_loadRawDataFromDB_Hemisphere` | Functions/fcn_DataClean_loadRawData | Functions/DEPRECATED_TO_LOADDATA/fcn_DataClean_loadRawData | same | LoadRawDataToMATLAB | folder name | no / no |  |  |  |
| `fcn_DataClean_loadRawDataFromDB_IMU_ADIS` | Functions/fcn_DataClean_loadRawData | Functions/DEPRECATED_TO_LOADDATA/fcn_DataClean_loadRawData | same | LoadRawDataToMATLAB | folder name | no / no |  |  |  |
| `fcn_DataClean_loadRawDataFromDB_Novatel_GPS` | Functions/fcn_DataClean_loadRawData | Functions/DEPRECATED_TO_LOADDATA/fcn_DataClean_loadRawData | same | LoadRawDataToMATLAB | folder name | no / no |  |  |  |
| `fcn_DataClean_loadRawDataFromDB_Sparkfun_GPS` | Functions/fcn_DataClean_loadRawData | Functions/DEPRECATED_TO_LOADDATA/fcn_DataClean_loadRawData | same | LoadRawDataToMATLAB | folder name | no / no |  |  |  |
| `fcn_DataClean_loadRawDataFromDB_parseEncoder` | Functions/fcn_DataClean_loadRawData | Functions/DEPRECATED_TO_LOADDATA/fcn_DataClean_loadRawData | same | LoadRawDataToMATLAB | folder name | no / no |  |  |  |
| `fcn_DataClean_loadRawDataFromDB_parseTrigger` | Functions/fcn_DataClean_loadRawData | Functions/DEPRECATED_TO_LOADDATA/fcn_DataClean_loadRawData | same | LoadRawDataToMATLAB | folder name | no / no |  |  |  |
| `fcn_DataClean_loadRawDataFromDB_sickLIDAR` | Functions/fcn_DataClean_loadRawData | Functions/DEPRECATED_TO_LOADDATA/fcn_DataClean_loadRawData | same | LoadRawDataToMATLAB | folder name | no / no |  |  |  |
| `fcn_DataClean_loadRawDataFromDB_velodyneLIDAR` | Functions/fcn_DataClean_loadRawData | Functions/DEPRECATED_TO_LOADDATA/fcn_DataClean_loadRawData | same | LoadRawDataToMATLAB | folder name | no / no |  |  |  |
| `fcn_DataClean_loadRawDataFromDirectories` | Functions | Functions/DEPRECATED_TO_LOADDATA | changed on both | LoadRawDataToMATLAB | folder name | yes / yes | `script_compareGPSTimeFromDifferentMessages`, `script_mainDataClean_mappingVan` | yes |  |
| `fcn_DataClean_loadRawDataFromFile` | Functions/fcn_DataClean_loadRawData | Functions/DEPRECATED_TO_LOADDATA | same | LoadRawDataToMATLAB | folder name | no / no |  |  |  |
| `fcn_DataClean_loadRawDataFromFile_ADIS` | Functions/fcn_DataClean_loadRawData | Functions/DEPRECATED_TO_LOADDATA | same | LoadRawDataToMATLAB | folder name | no / no |  |  |  |
| `fcn_DataClean_loadRawDataFromFile_Cameras` | Functions/fcn_DataClean_loadRawData | Functions/DEPRECATED_TO_LOADDATA | same | LoadRawDataToMATLAB | folder name | no / no |  |  |  |
| `fcn_DataClean_loadRawDataFromFile_Diagnostic` | Functions/fcn_DataClean_loadRawData | Functions/DEPRECATED_TO_LOADDATA | same | LoadRawDataToMATLAB | folder name | no / no |  |  |  |
| `fcn_DataClean_loadRawDataFromFile_Encoder_RearWheels` | Functions/fcn_DataClean_loadRawData | Functions/DEPRECATED_TO_LOADDATA | same | LoadRawDataToMATLAB | folder name | no / no |  |  |  |
| `fcn_DataClean_loadRawDataFromFile_Garmin_GPS` | Functions/fcn_DataClean_loadRawData | Functions/DEPRECATED_TO_LOADDATA | same | LoadRawDataToMATLAB | folder name | no / no |  |  |  |
| `fcn_DataClean_loadRawDataFromFile_Hemisphere` | Functions/fcn_DataClean_loadRawData | Functions/DEPRECATED_TO_LOADDATA | same | LoadRawDataToMATLAB | folder name | no / no |  |  |  |
| `fcn_DataClean_loadRawDataFromFile_IMU_ADIS` | Functions/fcn_DataClean_loadRawData | Functions/DEPRECATED_TO_LOADDATA | same | LoadRawDataToMATLAB | folder name | no / no |  |  |  |
| `fcn_DataClean_loadRawDataFromFile_IMU_Novatel` | Functions/fcn_DataClean_loadRawData | Functions/DEPRECATED_TO_LOADDATA | same | LoadRawDataToMATLAB | folder name | no / no |  |  |  |
| `fcn_DataClean_loadRawDataFromFile_IMU_Ouster` | Functions/fcn_DataClean_loadRawData | Functions/DEPRECATED_TO_LOADDATA | changed on main | LoadRawDataToMATLAB | folder name | no / no |  |  |  |
| `fcn_DataClean_loadRawDataFromFile_Input_Steering` | Functions/fcn_DataClean_loadRawData | Functions/DEPRECATED_TO_LOADDATA | same | LoadRawDataToMATLAB | folder name | no / no |  |  |  |
| `fcn_DataClean_loadRawDataFromFile_LiDARs` | Functions/fcn_DataClean_loadRawData | Functions/DEPRECATED_TO_LOADDATA | same | LoadRawDataToMATLAB | folder name | no / no |  |  |  |
| `fcn_DataClean_loadRawDataFromFile_NTRIP` | Functions/fcn_DataClean_loadRawData | Functions/DEPRECATED_TO_LOADDATA | same | LoadRawDataToMATLAB | folder name | no / no |  |  |  |
| `fcn_DataClean_loadRawDataFromFile_Novatel_GPS` | Functions/fcn_DataClean_loadRawData | Functions/DEPRECATED_TO_LOADDATA | same | LoadRawDataToMATLAB | folder name | no / no |  |  |  |
| `fcn_DataClean_loadRawDataFromFile_OusterLiDAR` | Functions/fcn_DataClean_loadRawData | no | added on main after the split | ? | the branch does not know it | no / no |  |  |  |
| `fcn_DataClean_loadRawDataFromFile_ROSOut` | Functions/fcn_DataClean_loadRawData | Functions/DEPRECATED_TO_LOADDATA | same | LoadRawDataToMATLAB | folder name | no / no |  |  |  |
| `fcn_DataClean_loadRawDataFromFile_SickLidar` | Functions/fcn_DataClean_loadRawData | no | main unchanged since the split | LoadRawDataToMATLAB | guess, from its name | no / no |  |  |  |
| `fcn_DataClean_loadRawDataFromFile_Sparkfun_GPS` | Functions/fcn_DataClean_loadRawData | Functions/DEPRECATED_TO_LOADDATA | changed on main | LoadRawDataToMATLAB | folder name | no / no |  |  |  |
| `fcn_DataClean_loadRawDataFromFile_Sparkfun_GPS_merge` | Functions/fcn_DataClean_loadRawData | Functions/DEPRECATED_TO_LOADDATA | same | LoadRawDataToMATLAB | folder name | no / no |  |  |  |
| `fcn_DataClean_loadRawDataFromFile_Transform` | Functions/fcn_DataClean_loadRawData | Functions/DEPRECATED_TO_LOADDATA | same | LoadRawDataToMATLAB | folder name | no / no |  |  |  |
| `fcn_DataClean_loadRawDataFromFile_parse_Encoder` | Functions/fcn_DataClean_loadRawData | Functions/DEPRECATED_TO_LOADDATA | changed on main | LoadRawDataToMATLAB | folder name | no / no |  |  |  |
| `fcn_DataClean_loadRawDataFromFile_parse_Trigger` | Functions/fcn_DataClean_loadRawData | Functions/DEPRECATED_TO_LOADDATA | changed on main | LoadRawDataToMATLAB | folder name | no / no |  |  |  |
| `fcn_DataClean_loadRawDataFromFile_sickLIDAR` | Functions/fcn_DataClean_loadRawData | Functions/DEPRECATED_TO_LOADDATA | same | LoadRawDataToMATLAB | folder name | no / no |  |  |  |
| `fcn_DataClean_loadRawDataFromFile_velodyneLIDAR` | Functions/fcn_DataClean_loadRawData | Functions/DEPRECATED_TO_LOADDATA | changed on main | LoadRawDataToMATLAB | folder name | no / no |  |  |  |
| `fcn_DataClean_loadRawData_Encoder_RearWheels` | Functions/fcn_DataClean_loadRawData | Functions/DEPRECATED_TO_LOADDATA/fcn_DataClean_loadRawData | same | LoadRawDataToMATLAB | folder name | no / no |  |  |  |
| `fcn_DataClean_loadRawData_Garmin_GPS` | Functions/fcn_DataClean_loadRawData | Functions/DEPRECATED_TO_LOADDATA/fcn_DataClean_loadRawData | same | LoadRawDataToMATLAB | folder name | no / no |  |  |  |
| `fcn_DataClean_loadRawData_Hemisphere` | Functions/fcn_DataClean_loadRawData | Functions/DEPRECATED_TO_LOADDATA/fcn_DataClean_loadRawData | same | LoadRawDataToMATLAB | folder name | no / no |  |  |  |
| `fcn_DataClean_loadRawData_IMU_ADIS` | Functions/fcn_DataClean_loadRawData | Functions/DEPRECATED_TO_LOADDATA/fcn_DataClean_loadRawData | same | LoadRawDataToMATLAB | folder name | no / no |  |  |  |
| `fcn_DataClean_loadRawData_IMU_Novatel` | Functions/fcn_DataClean_loadRawData | Functions/DEPRECATED_TO_LOADDATA/fcn_DataClean_loadRawData | same | LoadRawDataToMATLAB | folder name | no / no |  |  |  |
| `fcn_DataClean_loadRawData_Input_Steering` | Functions/fcn_DataClean_loadRawData | Functions/DEPRECATED_TO_LOADDATA/fcn_DataClean_loadRawData | same | LoadRawDataToMATLAB | folder name | no / no |  |  |  |
| `fcn_DataClean_loadRawData_Novatel_GPS` | Functions/fcn_DataClean_loadRawData | Functions/DEPRECATED_TO_LOADDATA/fcn_DataClean_loadRawData | same | LoadRawDataToMATLAB | folder name | no / no |  |  |  |
| `fcn_DataClean_loadRawData_SickLidar` | Functions/fcn_DataClean_loadRawData | Functions/DEPRECATED_TO_LOADDATA/fcn_DataClean_loadRawData | same | LoadRawDataToMATLAB | folder name | no / no |  |  |  |
| `fcn_DataClean_loadRawData_old` | Functions/fcn_DataClean_loadRawData | Functions/DEPRECATED_TO_LOADDATA/fcn_DataClean_loadRawData | same | LoadRawDataToMATLAB | folder name | no / no |  |  |  |
| `fcn_DataClean_loadSigmaValuesFromRawData` | Functions | Functions | changed on main | stays here |  | no / no |  |  |  |
| `fcn_DataClean_mapROSTimeToGPSTime` | Functions | no | main unchanged since the split | TimeClean | guess | no / no |  |  |  |
| `fcn_DataClean_mappingVanRawDataQuery` | Functions/fcn_DataClean_loadRawData | Functions/DEPRECATED_TO_LOADDATA/fcn_DataClean_loadRawData | same | LoadRawDataToMATLAB | folder name | no / no |  |  |  |
| `fcn_DataClean_matchOtherSensorsToGPSUnits` | Functions | Functions | same | stays here |  | no / no |  |  |  |
| `fcn_DataClean_medianFilterFromRawAndSigmaData` | Functions | Functions | changed on main | stays here |  | no / no |  |  |  |
| `fcn_DataClean_medianFilterViaIncrementTemplate` | Functions | Functions | same | stays here |  | no / no |  |  |  |
| `fcn_DataClean_mergeByTakingBayesianAverageOfSignals` | Functions | Functions | same | stays here |  | no / no |  |  |  |
| `fcn_DataClean_mergeRawDataStructures` | Functions | Functions/DEPRECATED_TO_LOADDATA | same | LoadRawDataToMATLAB | folder name | yes / yes | `script_mainDataClean_mappingVan` |  |  |
| `fcn_DataClean_mergeSensors` | Functions | Functions | same | stays here |  | yes / yes |  |  |  |
| `fcn_DataClean_mergeSensorsByMethod` | Functions | Functions | same | stays here |  | yes / yes |  |  |  |
| `fcn_DataClean_plotAllSources` | Functions | Functions | same | stays here |  | no / no |  |  |  |
| `fcn_DataClean_plotAllYawSources` | Functions | Functions | same | stays here |  | no / no |  |  |  |
| `fcn_DataClean_plotGenerateFigureNumber` | Functions | Functions | same | stays here |  | no / no |  |  |  |
| `fcn_DataClean_plotRawData` | Functions | Functions/DEPRECATED_TO_LOADDATA | changed on the January branch | LoadRawDataToMATLAB | **stated in the file** | yes / yes |  |  |  |
| `fcn_DataClean_plotStructureData` | Functions | Functions | same | stays here |  | no / no |  |  |  |
| `fcn_DataClean_plotVariableWithBounds` | Functions | Functions | same | stays here |  | no / no |  |  |  |
| `fcn_DataClean_predictGPSTimeFromROSTime` | Functions | no | main unchanged since the split | TimeClean | guess | yes / no |  |  |  |
| `fcn_DataClean_predictYawSigmaFromPosition` | Functions<br>Functions/DataClean_predictYawSigmaFromPosition<br>Functions/fcn_DataClean_loadRawData | Functions<br>Functions/DEPRECATED_TO_LOADDATA/fcn_DataClean_loadRawData<br>Functions/DataClean_predictYawSigmaFromPosition | same | stays here |  | no / no |  |  |  |
| `fcn_DataClean_predictYawSigmaFromVelocity` | Functions<br>Functions/DataClean_predictYawSigmaFromVelocity<br>Functions/fcn_DataClean_loadRawData | Functions<br>Functions/DEPRECATED_TO_LOADDATA/fcn_DataClean_loadRawData<br>Functions/DataClean_predictYawSigmaFromVelocity | same | stays here |  | no / no |  |  |  |
| `fcn_DataClean_pullDataFromFieldAcrossAllSensors` | Functions | Functions/DEPRECATED_TO_LOADDATA | same | LoadRawDataToMATLAB | folder name | yes / yes | `UNCHECKED_fcn_DataClean_checkDataPoseConsistency`, `fcn_DataClean_checkDataStrictlyIncreasing`, `fcn_DataClean_checkIfFieldHasNaN`, `fcn_DataClean_extractRTKLockedData`, `fcn_DataClean_matchOtherSensorsToGPSUnits`, `fun_DataClean_extractENUCoordinatesFromGPS`, `script_compareGPSTimeFromDifferentMessages`, `script_mainDataClean_mappingVan` |  |  |
| `fcn_DataClean_queryRawData` | Functions/fcn_DataClean_loadRawData | Functions/DEPRECATED_TO_LOADDATA/fcn_DataClean_loadRawData | same | LoadRawDataToMATLAB | folder name | no / no | `script_mainDataClean_2021_01_07`, `script_mainDataClean` |  |  |
| `fcn_DataClean_recalculateTriggerTimes` | Functions | no | main unchanged since the split | TimeClean | guess | yes / no | `fcn_DataClean_cleanData` |  |  |
| `fcn_DataClean_removeGPSJumps` | Functions | Functions | same | stays here |  | no / no |  |  |  |
| `fcn_DataClean_removeTimeGaps` | Functions | no | main unchanged since the split | TimeClean | guess | no / no |  |  |  |
| `fcn_DataClean_removeTimeGapsFromRawData` | Functions | no | main unchanged since the split | TimeClean | guess | no / no | `script_mainDataClean_2021_01_07`, `script_main_laneChange`, `script_mainDataClean` |  |  |
| `fcn_DataClean_renameSensorsToStandardNames` | Functions | no | main unchanged since the split | TimeClean | guess | yes / no | `fcn_DataClean_cleanNaming` |  |  |
| `fcn_DataClean_roundROSTimeForGPSUnits` | Functions | no | main unchanged since the split | TimeClean | guess | no / no | `fcn_DataClean_cleanData` |  |  |
| `fcn_DataClean_searchAllFieldsForNaN` | Functions | Functions | same | stays here |  | no / no |  |  |  |
| `fcn_DataClean_sortSensorDataByGPSTime` | Functions | no | main unchanged since the split | TimeClean | guess | yes / no | `fcn_DataClean_cleanData` |  |  |
| `fcn_DataClean_stitchStructures` | Functions | Functions/DEPRECATED_TO_LOADDATA | same | LoadRawDataToMATLAB | folder name | yes / yes |  |  |  |
| `fcn_DataClean_timeFilterData` | Functions | Functions | same | stays here |  | no / no |  |  |  |
| `fcn_DataClean_trimDataToCommonStartEndGPSTimes` | Functions | no | main unchanged since the split | TimeClean | guess | yes / no | `fcn_DataClean_cleanData` |  |  |
| `fcn_DataClean_trimDataToCommonStartEndROSTimes` | Functions | no | main unchanged since the split | TimeClean | guess | no / no |  |  |  |
| `fcn_DataClean_trimDataToCommonStartEndTriggerTimes` | Functions | no | main unchanged since the split | TimeClean | guess | yes / no | `fcn_DataClean_cleanData` |  |  |
| `fcn_DataClean_trimRepeatsFromField` | Functions | no | main unchanged since the split | TimeClean | guess | yes / no | `fcn_DataClean_cleanData` |  |  |
| `fcn_DebugTools_findStringInDirectory` | no | (root) | only on the January branch |  |  | no / yes |  |  |  |
| `fcn_DebugTools_replaceStringInDirectory` | no | (root) | only on the January branch |  |  | no / yes |  |  |  |
| `fcn_LaneDetection_filterPointCloudInROI` | Functions/Temp | no | added on main after the split | ? | the branch does not know it | no / no |  |  |  |
| `fcn_Transform_convertLLA2ENU` | Functions | no | added on main after the split | ? | the branch does not know it | no / no |  |  |  |
| `fcn_Transform_transformLiDARToVehicle` | Functions/Temp | no | added on main after the split | ? | the branch does not know it | no / no |  |  |  |
| `fnc_parallel_curve` | Functions | Functions | same | stays here |  | no / no |  |  |  |
| `fun_DataClean_extractENUCoordinatesFromGPS` | Functions | Functions | same | stays here |  | no / no |  |  |  |

**Moved or removed, but still called by active files there:** `fcn_DataClean_alignToGPSTimeAllData`, `fcn_DataClean_calculateTriggerTime_AllSensors`, `fcn_DataClean_checkConsistencyOfStartEnd`, `fcn_DataClean_checkDataNameConsistency`, `fcn_DataClean_checkDataTimeConsistency`, `fcn_DataClean_checkDataTimeConsistency_TriggerBox`, `fcn_DataClean_checkIfFieldHasRepeatedValues`, `fcn_DataClean_checkIfFieldInSensors`, `fcn_DataClean_checkTimeSamplingConsistency`, `fcn_DataClean_convertROSTimeToSeconds`, `fcn_DataClean_correctTimeZoneErrorsInGPSTime`, `fcn_DataClean_determineDataType`, `fcn_DataClean_fillMissingsInGPSUnits`, `fcn_DataClean_fillTestDataStructure`, `fcn_DataClean_findMatchingSensors`, `fcn_DataClean_loadMappingVanDataFromFile`, `fcn_DataClean_loadMatDataFromDirectories`, `fcn_DataClean_loadRawData`, `fcn_DataClean_loadRawDataFromDirectories`, `fcn_DataClean_mergeRawDataStructures`, `fcn_DataClean_pullDataFromFieldAcrossAllSensors`, `fcn_DataClean_queryRawData`, `fcn_DataClean_recalculateTriggerTimes`, `fcn_DataClean_removeTimeGapsFromRawData`, `fcn_DataClean_renameSensorsToStandardNames`, `fcn_DataClean_roundROSTimeForGPSUnits`, `fcn_DataClean_sortSensorDataByGPSTime`, `fcn_DataClean_trimDataToCommonStartEndGPSTimes`, `fcn_DataClean_trimDataToCommonStartEndTriggerTimes`, `fcn_DataClean_trimRepeatsFromField`

## Other scripts

Main scripts, and test scripts whose name matches no function.

| Script | On main | January branch | Content | Other repos |
|---|---|---|---|---|
| `UNCHECKED_script_test_fcn_DataClean_checkDataPoseConsistency` | Functions | Functions | same |  |
| `script_checkOusterLiDAR_Range` | (root) | no | added on main after the split |  |
| `script_checkOusterLiDAR_data` | (root) | no | added on main after the split |  |
| `script_compareGPSTimeFromDifferentMessages` | (root) | (root) | changed on main |  |
| `script_create_example_dataSets` | Functions | no | main unchanged since the split |  |
| `script_demo_DataClean` | (root) | no | added on main after the split |  |
| `script_extractTestDataFromRawData` | Functions/fcn_DataClean_loadRawData | Functions/DEPRECATED_TO_LOADDATA/fcn_DataClean_loadRawData | same |  |
| `script_findYawSigmaFromPosition` | Functions/DataClean_predictYawSigmaFromPosition | Functions/DataClean_predictYawSigmaFromPosition | same |  |
| `script_findYawSigmaFromVelocity` | Functions/DataClean_predictYawSigmaFromVelocity | Functions/DataClean_predictYawSigmaFromVelocity | same |  |
| `script_geoplotSparkFunGPS` | (root) | (root) | changed on main |  |
| `script_mainDataClean` | (root) | (root) | same |  |
| `script_mainDataClean_2021_01_07` | Functions | Functions | same |  |
| `script_mainDataClean_loadAndSaveAllSitesRawData` | (root) | no | main unchanged since the split |  |
| `script_mainDataClean_mappingVan` | (root) | (root) | changed on the January branch |  |
| `script_main_laneChange` | Functions | Functions | same |  |
| `script_test_all_functions` | Functions | Functions | same |  |
| `script_test_fcn_DataClean_checkDataTimeConsistency_Velodyne` | Functions | no | added on main after the split |  |
| `script_test_fcn_DataClean_pullFieldFromFieldAcrossAllSensors` | Functions | Functions/DEPRECATED_TO_LOADDATA | same |  |
| `script_test_fcn_loadRawDataFromFile_velodyneLIDAR` | Functions/fcn_DataClean_loadRawData | Functions/DEPRECATED_TO_LOADDATA/fcn_DataClean_loadRawData | same |  |

## Also different

- **Data**: the January branch removes `ExampleData_findMatchingSensors.mat` and `ExampleData_pullDataFromFieldAcrossAllSensors.mat`. It does not have `Data/Transformation/` (3 files, added on main in 998dfaa).
- **Names that differ only in capitals**: main has `fcn_DataClean_loadRawDataFromFile_SickLidar.m` and `fcn_DataClean_loadRawDataFromFile_sickLIDAR.m`. On Windows only one of them can be on disk. The January branch keeps only the second.

## What this comparison does not show

- Only this repo was read. That a function is really in LoadRawDataToMATLAB or in a time-cleaning library, and under which name, was not checked.
- Nothing was run on the January branch.
- "Still called" was found by searching for the names in code lines. A name inside quoted text also counts.
- `WahbaLoop_BACKUP_ORIGINALS/` is left out: the older code, which the January commit did not change.
