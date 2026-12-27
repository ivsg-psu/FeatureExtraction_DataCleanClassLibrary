
# FeatureExtraction_DataCleanClassLibrary

<!-- PROJECT LOGO -->
<br>
<p align="center">
  <h2 align="center">
    FeatureExtraction_DataCleanClassLibrary
  </h2>
</p>


<p align="left">
  DataClean class library contains general functions for cleaning raw data
</p>
<p align="center
">
    <br />
    <a href="https://github.com/ivsg-psu/FeatureExtraction_DataCleanClassLibrary"><strong>Explore the docs »</strong></a>
    <br/>
    <a href="https://github.com/ivsg-psu/FeatureExtraction_DataCleanClassLibrary/tree/main/Documents">View Documents</a>
    ·
    <a href="https://github.com/ivsg-psu/FeatureExtraction_DataCleanClassLibrary/issues">Report Bug</a>
    ·
    <a href="https://github.com/ivsg-psu/FeatureExtraction_DataCleanClassLibrary/issues">Request Feature</a>
    <br />
</p>



<!-- TABLE OF CONTENTS -->
<details open="open">
  <summary><h2 style="display: inline-block">Table of Contents</h2></summary>
  <ol>
    <li>
      <a href="#about-the-project">About The Project</a>
    </li>
    <li>
      <a href="#getting-started">Getting Started</a>
      <ul>
        <li><a href="#installation">Installation</a></li>
      </ul>
    </li>
    <li>
      <a href="#structure">Repo Structure</a>
      <ul>
        <li><a href="#directories">Top-Level Directories</a></li>
        <li><a href="#dependencies">Dependencies</a></li>
      </ul>
    </li>
    <li>
    <a href="#functions">Functions</a>
    <ul>
        <li><a href="#load-raw-data-functions">Load Raw Data Functions</a></li>
        <li><a href="#merge-and-convert-functions">Merge and Convert Functions</a></li>
        <li><a href="#cleaning-functions">Cleaning Functions</a></li>
        <li><a href="#checking-functions">Checking Functions</a></li>
        <li><a href="#supporting-functions">Supporting Functions</a></li>
      </ul>
    </li>
    <li><a href="#transfer-confirmations">Transfer Confirmations</a></li>
    <li><a href="#usage">Usage</a></li>
    <li><a href="#license">License</a></li>
    <li><a href="#contact">Contact</a></li>
  </ol>
</details>

***
<!-- ABOUT THE PROJECT -->
## About The Project

  MATLAB code that loads, merges and cleans the raw data recorded by the Penn
  State mapping van: GPS, IMU, wheel encoders, trigger box and LiDAR. The
  functions read parsed bag files, join recordings made back-to-back, give the
  sensors standard names, and find and fix errors in the time fields so that
  the sensors can be compared with each other.

<a href="#featureextraction_datacleanclasslibrary">Back to top</a>

***

<!-- GETTING STARTED -->
## Getting Started

To get a local copy up and running follow these simple steps.

### Installation

1. Make sure to run a recent version of MATLAB. The code was last checked with MATLAB R2025b. The conversion of GPS positions to local coordinates uses the "lla2enu" command, which needs one of the MathWorks toolboxes that contain it.

2. Clone the repo
   ```sh
   git clone https://github.com/ivsg-psu/FeatureExtraction_DataCleanClassLibrary.git
   ```

3. In MATLAB, change to the root folder of the repo and run the main code there (script_demo_DataClean.m). This will download the required utilities for this code, unzip the zip files into a Utilities folder (.\Utilities, about 400 MB on disk), and update the MATLAB path to include the Utility locations. This install process will only occur the first time. Note: to force the install to occur again, delete the Utilities directory and clear all global variables in MATLAB (type: "clear global *").

4. Confirm it works! If the code works, script_demo_DataClean runs without errors and ends with "Demo finished" and a list of the sensors in the cleaned data. It uses a small example in the Data folder. The large recordings are not in the repo; if they are copied into a LargeData folder, the demo uses them instead.

<a href="#featureextraction_datacleanclasslibrary">Back to top</a>

***

<!-- STRUCTURE OF THE REPO -->
## Structure
### Directories
The following are the top level directories within the repository:
<ul>
	<li>Data: Small example data files used by the demo and the test scripts.</li>
	<li>Database and MapDatabase: The classes used to load data from a database.</li>
	<li>Documents: Descriptions of the data processing steps and of the sensor messages.</li>
	<li>Functions: All functions, as well as their test scripts. The functions that load each sensor are in the subfolder fcn_DataClean_loadRawData.</li>
	<li>LargeData: Not in the repo. Create it to hold the parsed recordings of the mapping van.</li>
	<li>Utilities: Dependencies that are utilized but not implemented in this repository are placed in the Utilities directory. It is created by the demo script.</li>
	<li>WahbaLoop_BACKUP_ORIGINALS: The older code that this library was made from, kept as a backup.</li>
</ul>

<a href="#featureextraction_datacleanclasslibrary">Back to top</a>

***

### Dependencies

* [Errata_Tutorials_DebugTools](https://github.com/ivsg-psu/Errata_Tutorials_DebugTools) - The DebugTools repo is used for the initial automated folder setup, and for input checking and general debugging calls within subfunctions.

* [PathPlanning_PathTools_PathClassLibrary](https://github.com/ivsg-psu/PathPlanning_PathTools_PathClassLibrary)

* [FieldDataCollection_GPSRelatedCodes_GPSClass](https://github.com/ivsg-psu/FieldDataCollection_GPSRelatedCodes_GPSClass) - The GPS class is used to convert between GPS and local coordinates.

* [FeatureExtraction_Association_LineFitting](https://github.com/ivsg-psu/FeatureExtraction_Association_LineFitting)

* [PathPlanning_GeomTools_FindCircleRadius](https://github.com/ivsg-psu/PathPlanning_GeomTools_FindCircleRadius)

* [FeatureExtraction_DataClean_BreakDataIntoLaps](https://github.com/ivsg-psu/FeatureExtraction_DataClean_BreakDataIntoLaps)

* [FieldDataCollection_VisualizingFieldData_PlotRoad](https://github.com/ivsg-psu/FieldDataCollection_VisualizingFieldData_PlotRoad) - The PlotRoad repo is used to plot the data on maps.

* [PathPlanning_GeomTools_GeomClassLibrary](https://github.com/ivsg-psu/PathPlanning_GeomTools_GeomClassLibrary) - The geometry repo is used to find nearby points and to choose plot colors.

The dependencies are automatically installed by running the root master script, script_demo_DataClean.m, which also lists the version of each one.

<a href="#featureextraction_datacleanclasslibrary">Back to top</a>

***

<!-- FUNCTION DEFINITIONS -->
## Functions
The main functions are listed here. The header of each function explains its inputs and outputs, and most functions have a test script named "script_test_" followed by the function name, which shows how to call them.

### Load Raw Data Functions
<ul>
	<li>fcn_DataClean_loadMappingVanDataFromFile: loads all sensors of one parsed bag folder. It calls the functions named fcn_DataClean_loadRawDataFromFile_ and the sensor name.</li>
	<li>fcn_DataClean_loadRawDataFromDirectories: loads all parsed bag folders found inside the given folders, and can plot and save them</li>
	<li>fcn_DataClean_loadMatDataFromDirectories: loads the saved MAT files found inside the given folders that match given identifiers</li>
	<li>fcn_DataClean_identifyDataByScenarioDate: gives the identifiers that belong to a test scenario and date</li>
</ul>

### Merge and Convert Functions
<ul>
	<li>fcn_DataClean_mergeRawDataStructures: finds recordings that follow each other in time and merges them</li>
	<li>fcn_DataClean_stitchStructures: merges the fields that several structures have in common, and lists those they do not</li>
	<li>fcn_DataClean_fillGPSENUFields: converts the GPS positions to east, north and up, in meters</li>
</ul>

### Cleaning Functions
<ul>
	<li>fcn_DataClean_cleanNaming: changes the sensor names to the standard ones</li>
	<li>fcn_DataClean_cleanTime: finds and fixes errors in the time fields, and aligns ROS time with GPS time</li>
	<li>fcn_DataClean_cleanData_demo: the cleaning steps as used in the demo script</li>
	<li>fcn_DataClean_cleanData: the cleaning steps as used in script_mainDataClean_mappingVan.m</li>
</ul>

### Checking Functions
<ul>
	<li>fcn_DataClean_checkDataNameConsistency: checks that the sensor names are the standard ones</li>
	<li>fcn_DataClean_checkDataTimeConsistency: runs all checks of the time fields</li>
	<li>The other functions that start with fcn_DataClean_check each do one check, for example whether a field has repeated values</li>
</ul>

### Supporting Functions
<ul>
	<li>fcn_DataClean_initializeDataByType: creates an empty structure for one type of sensor. It lists every field, with units for most of them.</li>
	<li>fcn_DataClean_pullDataFromFieldAcrossAllSensors: collects one field from all sensors</li>
	<li>fcn_DataClean_plotRawData: plots the recorded positions on a map</li>
	<li>fcn_DataClean_fillTestDataStructure: creates five seconds of test data, with errors added if asked</li>
</ul>

<a href="#featureextraction_datacleanclasslibrary">Back to top</a>

***

<!-- Transfer Confirmations -->

## Transfer Confirmations


### Raw Transfers
This is the process of physically copying the mapped data from the vehicle to hard drives, onto permanent storage, and into the cloud.
NOTE: for data copied directly off the mapping van, a tool exists within the [DataCleanClassLibrary](https://github.com/ivsg-psu/FeatureExtraction_DataCleanClassLibrary) repo, under script_mainDataClean_loadAndSaveAllSitesRawData, that prepares bag file listings and the associated README.md file. 

| ProjectStage | WorkZonesScenario | WorkZoneDescriptor                                       | Test Dates                                        | Byte Count                 | Files, Folders Count            | Raw                        | Raw                        | Raw                        | Raw                        | Raw                        | Raw                        | Raw                        | 
|--------------|-------------------|----------------------------------------------------------|---------------------------------------------------|----------------------------|---------------------------------|----------------------------|----------------------------|----------------------------|----------------------------|----------------------------|----------------------------|----------------------------|
| <td colspan=3> IDENTIFIERS                                                                  |                                                   |                            |                                 |  <td colspan=7> RAW COPY OPERATIONS                                                                                                                                                                      |
| ProjectStage | WorkZonesScenario | WorkZoneDescriptor                                       |                                                   |                            |                                 | Copy off van               | Copy to Parsing Computer   | Create README.md           | Copy Bags/README to Master | Confirm on Master          | Copy to OneDrive Backup    | Confirm on OneDrive        |
| Simulation   | BaseMap           | BaseMap                                                  |                                                   |                            |                                 |                            |                            |                            |                            |                            |                            |                            | 
| Simulation   | 1.1               | ShoulderWorkWithMinorEncroachment                        |                                                   |                            |                                 |                            |                            |                            |                            |                            |                            |                            | 
| Simulation   | 1.2               | RoadClosureWithDetour                                    |                                                   |                            |                                 |                            |                            |                            |                            |                            |                            |                            | 
| Simulation   | 1.3               | SelfRegulatingLaneShiftIntoOpposingLane                  |                                                   |                            |                                 |                            |                            |                            |                            |                            |                            |                            | 
| Simulation   | 1.4               | SelfRegulatingLaneShiftIntoCenterOfTurnLane              |                                                   |                            |                                 |                            |                            |                            |                            |                            |                            |                            | 
| Simulation   | 1.5               | WorkInCenterTurnLane                                     |                                                   |                            |                                 |                            |                            |                            |                            |                            |                            |                            | 
| Simulation   | 1.6               | WorkInRightLaneOfUndividedHighway                        |                                                   |                            |                                 |                            |                            |                            |                            |                            |                            |                            | 
| Simulation   | 2.1               | RoadClosureWithDetourAndNumberedTrafficRoute             |                                                   |                            |                                 |                            |                            |                            |                            |                            |                            |                            | 
| TestTrack    | 2.2               | SingleLaneApproachWithSelfRegulatingStopControl          | NOT SET UP                                        |                            |                                 | XXXXXXXXXXXXXXXX           | XXXXXXXXXXXXXXXX           | XXXXXXXXXXXXXXXX           | XXXXXXXXXXXXXXXX           | XXXXXXXXXXXXXXXX           | XXXXXXXXXXXXXXXX           | XXXXXXXXXXXXXXXX           |
| Simulation   | 2.3               | LaneShiftToTemporaryRoadway                              |                                                   |                            |                                 |                            |                            |                            |                            |                            |                            |                            | 
| Simulation   | 2.4               | SingleLaneApproachWithTemporarySignals                   |                                                   |                            |                                 |                            |                            |                            |                            |                            |                            |                            | 
| Simulation   | 3.1               | MovingLaneClosure                                        |                                                   |                            |                                 |                            |                            |                            |                            |                            |                            |                            | 
| Simulation   | 4.1a              | WorkInRightLane                                          |                                                   |                            |                                 |                            |                            |                            |                            |                            |                            |                            | 
| Simulation   | 4.1b              | WorkInRightLanePennTurnpike                              |                                                   |                            |                                 |                            |                            |                            |                            |                            |                            |                            | 
| Simulation   | 4.2               | WorkInRightLaneNearExitRamp                              |                                                   |                            |                                 |                            |                            |                            |                            |                            |                            |                            | 
| Simulation   | 4.3               | WorkInEntranceRampWithStopControl                        |                                                   |                            |                                 |                            |                            |                            |                            |                            |                            |                            | 
| Simulation   | 5.1a              | WorkInRightLaneMobileWorkzone                            |                                                   |                            |                                 |                            |                            |                            |                            |                            |                            |                            | 
| Simulation   | 5.1b              | WorkInRightLaneMobileWorkzonePennTurnpike                |                                                   |                            |                                 |                            |                            |                            |                            |                            |                            |                            | 
| Simulation   | 5.2               | SingleLaneApproachWithTemporarySignals                   |                                                   |                            |                                 |                            |                            |                            |                            |                            |                            |                            | 
| Simulation   | 6.1               | LongTermShoulderUse                                      |                                                   |                            |                                 |                            |                            |                            |                            |                            |                            |                            | 
| TestTrack    | BaseMap           | BaseMap                                                  | 2024-08-05, 2024-08-12, 2024-08-13                |                            |                                 | 2024-10-11 - SNB           | 2024-10-11 - SNB           | 2024-10-11 - SNB           | 2024-10-11 - SNB           | 2024-10-11 - SNB           | 2024-10-11 - SNB           | 2024-10-11 - SNB           |
| TestTrack    | 1.1               | ShoulderWorkWithMinorEncroachment                        |                                                   |                            |                                 |                            |                            |                            |                            |                            |                            |                            | 
| TestTrack    | 1.2               | RoadClosureWithDetour                                    |                                                   |                            |                                 |                            |                            |                            |                            |                            |                            |                            | 
| TestTrack    | 1.3               | SelfRegulatingLaneShiftIntoOpposingLane                  |                                                   |                            |                                 |                            |                            |                            |                            |                            |                            |                            | 
| TestTrack    | 1.4               | SelfRegulatingLaneShiftIntoCenterOfTurnLane              |                                                   |                            |                                 |                            |                            |                            |                            |                            |                            |                            | 
| TestTrack    | 1.5               | WorkInCenterTurnLane                                     |                                                   |                            |                                 |                            |                            |                            |                            |                            |                            |                            | 
| TestTrack    | 1.6               | WorkInRightLaneOfUndividedHighway                        | 2024-09-17                                        |                            |                                 | 2024-10-11 - SNB           | 2024-10-11 - SNB           | 2024-10-11 - SNB           | 2024-10-11 - SNB           | 2024-10-11 - SNB           | 2024-10-11 - SNB           | 2024-10-11 - SNB           | 
| TestTrack    | 2.1               | RoadClosureWithDetourAndNumberedTrafficRoute             |                                                   |                            |                                 |                            |                            |                            |                            |                            |                            |                            | 
| TestTrack    | 2.2               | SingleLaneApproachWithSelfRegulatingStopControl          | NOT SET UP                                        |                            |                                 | XXXXXXXXXXXXXXXX           | XXXXXXXXXXXXXXXX           | XXXXXXXXXXXXXXXX           | XXXXXXXXXXXXXXXX           | XXXXXXXXXXXXXXXX           | XXXXXXXXXXXXXXXX           | XXXXXXXXXXXXXXXX           |
| TestTrack    | 2.3               | LaneShiftToTemporaryRoadway                              | 2024-04-19                                        |                            |                                 | 2024-10-12 - SNB           | 2024-10-12 - SNB           | 2024-10-12 - SNB           | 2024-10-12 - SNB           | 2024-10-12 - SNB           | 2024-10-11 - SNB           |                            |
| TestTrack    | 2.4               | SingleLaneApproachWithTemporarySignals                   | NOT SET UP                                        |                            |                                 | XXXXXXXXXXXXXXXX           | XXXXXXXXXXXXXXXX           | XXXXXXXXXXXXXXXX           | XXXXXXXXXXXXXXXX           | XXXXXXXXXXXXXXXX           | XXXXXXXXXXXXXXXX           | XXXXXXXXXXXXXXXX           |
| TestTrack    | 3.1               | MovingLaneClosure                                        | NOT SET UP                                        |                            |                                 | XXXXXXXXXXXXXXXX           | XXXXXXXXXXXXXXXX           | XXXXXXXXXXXXXXXX           | XXXXXXXXXXXXXXXX           | XXXXXXXXXXXXXXXX           | XXXXXXXXXXXXXXXX           | XXXXXXXXXXXXXXXX           |
| TestTrack    | 4.1a              | WorkInRightLane                                          | 2024-08-14, 2024-08-15                            |                            |                                 | 2024-10-11 - SNB           | 2024-10-11 - SNB           | 2024-10-11 - SNB           | 2024-10-11 - SNB           | 2024-10-11 - SNB           | 2024-10-11 - SNB           | 2024-10-11 - SNB           |
| TestTrack    | 4.1b              | WorkInRightLanePennTurnpike                              | 2024-06-28                                        |                            |                                 | 2024-10-12 - SNB           | 2024-10-12 - SNB           | 2024-10-12 - SNB           | 2024-10-12 - SNB           | 2024-10-12 - SNB           | 2024-10-11 - SNB           |                            |
| TestTrack    | 4.2               | WorkInRightLaneNearExitRamp                              | 2024-02-01                                        |                            |                                 | 2024-10-12 - SNB           | 2024-10-12 - SNB           | 2024-10-12 - SNB           | 2024-10-12 - SNB           | 2024-10-12 - SNB           | 2024-10-11 - SNB           |                            |
| TestTrack    | 4.3               | WorkInEntranceRampWithStopControl                        | 2024-02-06, 2024-08-15                            |                            |                                 | 2024-10-11 - SNB           | 2024-10-11 - SNB           | 2024-10-11 - SNB           | 2024-10-11 - SNB           | 2024-10-11 - SNB           | 2024-10-11 - SNB           | 2024-10-11 - SNB           |
| TestTrack    | 5.1a              | WorkInRightLaneMobileWorkzone                            | 2024-09-04                                        |                            |                                 | 2024-10-11 - SNB           | 2024-10-11 - SNB           | 2024-10-11 - SNB           | 2024-10-11 - SNB           | 2024-10-11 - SNB           | 2024-10-11 - SNB           | 2024-10-11 - SNB           |
| TestTrack    | 5.1b              | WorkInRightLaneMobileWorkzonePennTurnpike                | NOT SET UP                                        |                            |                                 | XXXXXXXXXXXXXXXX           | XXXXXXXXXXXXXXXX           | XXXXXXXXXXXXXXXX           | XXXXXXXXXXXXXXXX           | XXXXXXXXXXXXXXXX           | XXXXXXXXXXXXXXXX           | XXXXXXXXXXXXXXXX           |
| TestTrack    | 5.2               | SingleLaneApproachWithTemporarySignals                   | 2024-09-13                                        |                            |                                 | 2024-10-11 - SNB           | 2024-10-11 - SNB           | 2024-10-11 - SNB           | 2024-10-11 - SNB           | 2024-10-11 - SNB           | 2024-10-11 - SNB           | 2024-10-11 - SNB           |
| TestTrack    | 6.1               | LongTermShoulderUse                                      |                                                   |                            |                                 |                            |                            |                            |                            |                            |                            |                            | 
| OnRoad       | I376ParkwayPitt   | WorkInRightLaneOfUndividedHighway                        | 2024-06-24, 2024-07-10, 2024-07-11                |                            |                                 | 2024-10-11 - SNB           | 2024-10-12 - SNB           | 2024-10-12 - SNB           | 2024-10-12 - SNB           | 2024-10-12 - SNB           | 2024-10-11 - SNB           |                            |
| OnRoad       | PA653Normalville  | SingleLaneApproachWithTemporarySignals                   | 2024-0-24                                         |                            |                                 | 2024-10-11 - SNB           | 2024-10-11 - SNB           | 2024-10-11 - SNB           | 2024-10-11 - SNB           | 2024-10-11 - SNB           | 2024-10-11 - SNB           | 2024-10-11 - SNB           |
| OnRoad       | PA51Aliquippa     | WorkInRightLaneMobileWorkzone                            | 2024-09-19, 2024-09-20                            |                            |                                 | 2024-10-11 - SNB           | 2024-10-11 - SNB           | 2024-10-11 - SNB           | 2024-10-11 - SNB           | 2024-10-11 - SNB           | 2024-10-11 - SNB           | 2024-10-11 - SNB           |


### Parsing Operations
This is the process of converting the compressed raw data into readable forms. CSV files are the most readable and this is the final output. 
NOTE: the parsing code is in the repo: [ParseRawDataToDatabase](https://github.com/ivsg-psu/FieldDataCollection_DataCollectionProcedures_ParseRawDataToDatabase)
 
| ProjectStage | WorkZonesScenario | WorkZoneDescriptor                                       | Test Dates                                        | Byte Count                 | Files, Folders Count            | Parsing                    | Parsing                    | Parsing                    | Parsing                    | Parsing                    | Parsing                    | Parsing                    | Parsing                    | Parsing                    | Parsing                    | 
|--------------|-------------------|----------------------------------------------------------|---------------------------------------------------|----------------------------|---------------------------------|----------------------------|----------------------------|----------------------------|----------------------------|----------------------------|----------------------------|----------------------------|----------------------------|----------------------------|----------------------------|
| <td colspan=3> IDENTIFIERS                                                                  |                                                   |                            |                                 |<td colspan=5> POSE-ONLY PARSING OPERATIONS                                                                                                     |<td colspan=5> FULL DATA PARSING OPERATIONS                                                                                                     |
| ProjectStage | WorkZonesScenario | WorkZoneDescriptor                                       |                                                   |                            |                                 | Parse pose-only bags-->CSV | Copy CSVs to Master        | Confirm CSVs on Master     | Copy CSVs to OneDrive      | Confirm CSVs on OneDrive   | Parse full bags-->CSV+hash | Copy CSV/Hash to Master    | Confirm CSV/Hash on Master | Copy CSV/Hash to OneDrive  | Confirm CSV/Hash OneDrive  |
| TestTrack    | BaseMap           | BaseMap                                                  | 2024-08-05, 2024-08-12, 2024-08-13                |   419,108,946,178 bytes(B) |  40.135 Files, 33,672 Folders   | 2024-10-11 - SNB           | 2024-10-11 - SNB           | 2024-10-11 - SNB           | 2024-10-11 - SNB           | 2024-10-11 - SNB           | 2024-10-11 - SNB           | 2024-10-11 - SNB           | 2024-10-11 - SNB           |                            |                            |
| TestTrack    | 1.1               | ShoulderWorkWithMinorEncroachment                        |                                                   |                            |                                 |                            |                            |                            |                            |                            |                            |                            |                            |                            |                            |
| TestTrack    | 1.2               | RoadClosureWithDetour                                    |                                                   |                            |                                 |                            |                            |                            |                            |                            |                            |                            |                            |                            |                            |
| TestTrack    | 1.3               | SelfRegulatingLaneShiftIntoOpposingLane                  |                                                   |                            |                                 |                            |                            |                            |                            |                            |                            |                            |                            |                            |                            |
| TestTrack    | 1.4               | SelfRegulatingLaneShiftIntoCenterOfTurnLane              |                                                   |                            |                                 |                            |                            |                            |                            |                            |                            |                            |                            |                            |                            |
| TestTrack    | 1.5               | WorkInCenterTurnLane                                     |                                                   |                            |                                 |                            |                            |                            |                            |                            |                            |                            |                            |                            |                            |
| TestTrack    | 1.6               | WorkInRightLaneOfUndividedHighway                        | 2024-09-17                                        |  119,393,236,540 bytes (A) |  38,299 Files, 28,878 Folders   | 2024-10-11 - SNB           | 2024-10-11 - SNB           | 2024-10-11 - SNB           | 2024-10-11 - SNB           | 2024-10-11 - SNB           | 2024-10-12 - SNB           | 2024-10-12 - SNB           |                            |                            |                            |
| TestTrack    | 2.1               | RoadClosureWithDetourAndNumberedTrafficRoute             |                                                   |                            |                                 |                            |                            |                            |                            |                            |                            |                            |                            |                            |                            |
| TestTrack    | 2.2               | SingleLaneApproachWithSelfRegulatingStopControl          | NOT SET UP                                        |                            |                                 | XXXXXXXXXXXXXXXX           | XXXXXXXXXXXXXXXX           | XXXXXXXXXXXXXXXX           | XXXXXXXXXXXXXXXX           | XXXXXXXXXXXXXXXX           | XXXXXXXXXXXXXXXX           | XXXXXXXXXXXXXXXX           | XXXXXXXXXXXXXXXX           | XXXXXXXXXXXXXXXX           | XXXXXXXXXXXXXXXX           |
| TestTrack    | 2.3               | LaneShiftToTemporaryRoadway                              |                                                   |                            |                                 |                            |                            |                            |                            |                            |                            |                            |                            |                            |                            |
| TestTrack    | 2.4               | SingleLaneApproachWithTemporarySignals                   |                                                   |                            |                                 |                            |                            |                            |                            |                            |                            |                            |                            |                            |                            |
| TestTrack    | 3.1               | MovingLaneClosure                                        |                                                   |                            |                                 |                            |                            |                            |                            |                            |                            |                            |                            |                            |                            |
| TestTrack    | 4.1a              | WorkInRightLane                                          | 2024-08-14, 2024-08-15                            |   84,038,382,188 bytes (A) |  26,726 Files, 23,647 Folders   | 2024-10-11 - SNB           | 2024-10-11 - SNB           | 2024-10-11 - SNB           | 2024-10-11 - SNB           | 2024-10-11 - SNB           |                            |                            |                            |                            |                            |
| TestTrack    | 4.1b              | WorkInRightLanePennTurnpike                              |                                                   |                            |                                 |                            |                            |                            |                            |                            |                            |                            |                            |                            |                            |
| TestTrack    | 4.2               | WorkInRightLaneNearExitRamp                              |                                                   |                            |                                 |                            |                            |                            |                            |                            |                            |                            |                            |                            |                            |
| TestTrack    | 4.3               | WorkInEntranceRampWithStopControl                        | 2024-08-15                                        |  166,863,824,002 bytes (A) |  53,528 Files, 20,451 Folders   | 2024-10-11 - SNB           | 2024-10-11 - SNB           | 2024-10-11 - SNB           | 2024-10-11 - SNB           | 2024-10-11 - SNB           |                            |                            |                            |                            |                            |
| TestTrack    | 5.1a              | WorkInRightLaneMobileWorkzone                            | 2024-09-04                                        |   63,206,644,490 bytes (A) |  20,089 Files, 17,151 Folders   | 2024-10-11 - SNB           | 2024-10-11 - SNB           | 2024-10-11 - SNB           | 2024-10-11 - SNB           | 2024-10-11 - SNB           |                            |                            |                            |                            |                            |
| TestTrack    | 5.1b              | WorkInRightLaneMobileWorkzonePennTurnpike                |                                                   |                            |                                 |                            |                            |                            |                            |                            |                            |                            |                            |                            |                            |
| TestTrack    | 5.2               | SingleLaneApproachWithTemporarySignals                   | 2024-09-13                                        |  124,237,635,274 bytes (A) |  39,404 Files, 29,579 Folders   | 2024-10-11 - SNB           | 2024-10-11 - SNB           | 2024-10-11 - SNB           | 2024-10-11 - SNB           | 2024-10-11 - SNB           |                            |                            |                            |                            |                            |
| TestTrack    | 6.1               | LongTermShoulderUse                                      |                                                   |                            |                                 |                            |                            |                            |                            |                            |                            |                            |                            |                            |                            |
| OnRoad       | I376ParkwayPitt   | WorkInRightLaneOfUndividedHighway                        | 2024-06-24, 2024-07-10, 2024-07-11                |   973,396,148,188 bytes(B) | 244,722 Files, 149,321 Folders  | 2024-10-11 - SNB           | INCOMPLETE                 |                            |                            |                            |                            |                            |                            |                            |                            |
| OnRoad       | PA653Normalville  | SingleLaneApproachWithTemporarySignals                   | 2024-0-24                                         |   261,949,242,971 bytes(B) |  62,571 Files,  45,097 Folders  | 2024-10-11 - SNB           | 2024-10-11 - SNB           | 2024-10-11 - SNB           | 2024-10-11 - SNB           | 2024-10-11 - SNB           | 2024-10-11 - SNB           | 2024-10-11 - SNB           |                            |                            |                            |
| OnRoad       | PA51Aliquippa     | WorkInRightLaneMobileWorkzone                            | 2024-09-19, 2024-09-20                            | 1,096,553,041,389 bytes(B) | 544,305 Files, 225,454 Folders  | 2024-10-11 - SNB           | 2024-10-11 - SNB           | 2024-10-11 - SNB           | 2024-10-11 - SNB           | 2024-10-11 - SNB           | 2024-10-11 - SNB           | 2024-10-11 - SNB           |                            |                            |                            |



### MAT File Creation from CSVs
This is the process of reading the CSV files into MATLAB "mat" file formats for fast processing. 
NOTE: this code is found within the repo: [DataCleanClassLibrary](https://github.com/ivsg-psu/FeatureExtraction_DataCleanClassLibrary)

| ProjectStage | WorkZonesScenario | WorkZoneDescriptor                                       | Test Dates                                        | MAT file                   | MAT file                   | MAT file                   | MAT file                   | MAT file                   | MAT file                   | MAT file                   | MAT file                   | MAT file                   | MAT file                   | 
|--------------|-------------------|----------------------------------------------------------|---------------------------------------------------|----------------------------|----------------------------|----------------------------|----------------------------|----------------------------|----------------------------|----------------------------|----------------------------|----------------------------|----------------------------|
| <td colspan=3> IDENTIFIERS                                                                  |                                                   |<td colspan=5> POSE-ONLY MAT CREATION OPERATIONS                                                                                                |<td colspan=5> FULL DATA MAT CREATION OPERATIONS                                                                                                |
| ProjectStage | WorkZonesScenario | WorkZoneDescriptor                                       |                                                   | Pose-only MAT file made    | Copy PoseOnly MAT Master   | Confirm Pose MAT on Master | Copy Pose MAT to OneDrive  | Confirm Pose MAT OneDrive  | Full MAT file made         | Copy Full MAT Master       | Confirm Full MAT on Master | Copy Full MAT to OneDrive  | Confirm Full MAT OneDrive  | 
| TestTrack    | BaseMap           | BaseMap                                                  | 2024-08-05, 2024-08-12, 2024-08-13                |                            |                            |                            |                            |                            |                            |                            |                            |                            |                            |
| TestTrack    | 1.1               | ShoulderWorkWithMinorEncroachment                        |                                                   |                            |                            |                            |                            |                            |                            |                            |                            |                            |                            |
| TestTrack    | 1.2               | RoadClosureWithDetour                                    |                                                   |                            |                            |                            |                            |                            |                            |                            |                            |                            |                            |
| TestTrack    | 1.3               | SelfRegulatingLaneShiftIntoOpposingLane                  |                                                   |                            |                            |                            |                            |                            |                            |                            |                            |                            |                            |
| TestTrack    | 1.4               | SelfRegulatingLaneShiftIntoCenterOfTurnLane              |                                                   |                            |                            |                            |                            |                            |                            |                            |                            |                            |                            |
| TestTrack    | 1.5               | WorkInCenterTurnLane                                     |                                                   |                            |                            |                            |                            |                            |                            |                            |                            |                            |                            |
| TestTrack    | 1.6               | WorkInRightLaneOfUndividedHighway                        | 2024-09-17                                        |                            |                            |                            |                            |                            |                            |                            |                            |                            |                            |
| TestTrack    | 2.1               | RoadClosureWithDetourAndNumberedTrafficRoute             |                                                   |                            |                            |                            |                            |                            |                            |                            |                            |                            |                            |
| TestTrack    | 2.2               | SingleLaneApproachWithSelfRegulatingStopControl          | NOT SET UP                                        | XXXXXXXXXXXXXXXX           | XXXXXXXXXXXXXXXX           | XXXXXXXXXXXXXXXX           | XXXXXXXXXXXXXXXX           | XXXXXXXXXXXXXXXX           | XXXXXXXXXXXXXXXX           | XXXXXXXXXXXXXXXX           |
| TestTrack    | 2.3               | LaneShiftToTemporaryRoadway                              |                                                   |                            |                            |                            |                            |                            |                            |                            |                            |                            |                            |
| TestTrack    | 2.4               | SingleLaneApproachWithTemporarySignals                   |                                                   |                            |                            |                            |                            |                            |                            |                            |                            |                            |                            |
| TestTrack    | 3.1               | MovingLaneClosure                                        |                                                   |                            |                            |                            |                            |                            |                            |                            |                            |                            |                            |
| TestTrack    | 4.1a              | WorkInRightLane                                          | 2024-08-14, 2024-08-15                            |                            |                            |                            |                            |                            |                            |                            |                            |                            |                            |
| TestTrack    | 4.1b              | WorkInRightLanePennTurnpike                              |                                                   |                            |                            |                            |                            |                            |                            |                            |                            |                            |                            |
| TestTrack    | 4.2               | WorkInRightLaneNearExitRamp                              |                                                   |                            |                            |                            |                            |                            |                            |                            |                            |                            |                            |
| TestTrack    | 4.3               | WorkInEntranceRampWithStopControl                        | 2024-08-15                                        |                            |                            |                            |                            |                            |                            |                            |                            |                            |                            |
| TestTrack    | 5.1a              | WorkInRightLaneMobileWorkzone                            | 2024-09-04                                        |                            |                            |                            |                            |                            |                            |                            |                            |                            |                            |
| TestTrack    | 5.1b              | WorkInRightLaneMobileWorkzonePennTurnpike                |                                                   |                            |                            |                            |                            |                            |                            |                            |                            |                            |                            |
| TestTrack    | 5.2               | SingleLaneApproachWithTemporarySignals                   | 2024-09-13                                        |                            |                            |                            |                            |                            |                            |                            |                            |                            |                            |
| TestTrack    | 6.1               | LongTermShoulderUse                                      |                                                   |                            |                            |                            |                            |                            |                            |                            |                            |                            |                            |
| OnRoad       | I376ParkwayPitt   | WorkInRightLaneOfUndividedHighway                        | 2024-06-24, 2024-07-10, 2024-07-11                |                            | INCOMPLETE                 |                            |                            |                            |                            |                            |                            |                            |                            |
| OnRoad       | PA653Normalville  | SingleLaneApproachWithTemporarySignals                   | 2024-0-24                                         |                            |                            |                            |                            |                            |                            |                            |                            |                            |                            |
| OnRoad       | PA51Aliquippa     | WorkInRightLaneMobileWorkzone                            | 2024-09-19, 2024-09-20                            |                            |                            |                            |                            |                            |                            |                            |                            |                            |                            |


### MAT File Mergers
This is the process of merging data that was collected back-to-back in time, but was separated into different files. The merged files thus represent a full data "run".
NOTE: this code is found within the repo: [DataCleanClassLibrary](https://github.com/ivsg-psu/FeatureExtraction_DataCleanClassLibrary)
 
| ProjectStage | WorkZonesScenario | WorkZoneDescriptor                                       | Test Dates                                        | MAT merged                 | MAT merged                 | MAT merged                 | MAT merged                 | MAT merged                 | MAT merged                 | MAT merged                 | MAT merged                 | MAT merged                 | MAT merged                 | 
|--------------|-------------------|----------------------------------------------------------|---------------------------------------------------|----------------------------|----------------------------|----------------------------|----------------------------|----------------------------|----------------------------|----------------------------|----------------------------|----------------------------|----------------------------|
| <td colspan=3> IDENTIFIERS                                                                  |                                                   |<td colspan=5> POSE-ONLY MAT MERGER OPERATIONS                                                                                                     |<td colspan=5> FULL DATA MAT MERGER OPERATIONS                                                                                               |
| ProjectStage | WorkZonesScenario | WorkZoneDescriptor                                       |                                                   | Pose-only MAT file made    | Copy PoseOnly Mat Master   | Confirm Pose Mat on Master | Copy Pose Mat to OneDrive  | Confirm Pose Mat OneDrive  | Full MAT file made         | Copy Full Mat Master       | Confirm Full Mat on Master | Copy Full Mat to OneDrive  | Confirm Full Mat OneDrive  | 
| TestTrack    | BaseMap           | BaseMap                                                  | 2024-08-05, 2024-08-12, 2024-08-13                |                            |                            |                            |                            |                            |                            |                            |                            |                            |                            |
| TestTrack    | 1.1               | ShoulderWorkWithMinorEncroachment                        |                                                   |                            |                            |                            |                            |                            |                            |                            |                            |                            |                            |
| TestTrack    | 1.2               | RoadClosureWithDetour                                    |                                                   |                            |                            |                            |                            |                            |                            |                            |                            |                            |                            |
| TestTrack    | 1.3               | SelfRegulatingLaneShiftIntoOpposingLane                  |                                                   |                            |                            |                            |                            |                            |                            |                            |                            |                            |                            |
| TestTrack    | 1.4               | SelfRegulatingLaneShiftIntoCenterOfTurnLane              |                                                   |                            |                            |                            |                            |                            |                            |                            |                            |                            |                            |
| TestTrack    | 1.5               | WorkInCenterTurnLane                                     |                                                   |                            |                            |                            |                            |                            |                            |                            |                            |                            |                            |
| TestTrack    | 1.6               | WorkInRightLaneOfUndividedHighway                        | 2024-09-17                                        |                            |                            |                            |                            |                            |                            |                            |                            |                            |                            |
| TestTrack    | 2.1               | RoadClosureWithDetourAndNumberedTrafficRoute             |                                                   |                            |                            |                            |                            |                            |                            |                            |                            |                            |                            |
| TestTrack    | 2.2               | SingleLaneApproachWithSelfRegulatingStopControl          | NOT SET UP                                        | XXXXXXXXXXXXXXXX           | XXXXXXXXXXXXXXXX           | XXXXXXXXXXXXXXXX           | XXXXXXXXXXXXXXXX           | XXXXXXXXXXXXXXXX           | XXXXXXXXXXXXXXXX           | XXXXXXXXXXXXXXXX           |
| TestTrack    | 2.3               | LaneShiftToTemporaryRoadway                              |                                                   |                            |                            |                            |                            |                            |                            |                            |                            |                            |                            |
| TestTrack    | 2.4               | SingleLaneApproachWithTemporarySignals                   |                                                   |                            |                            |                            |                            |                            |                            |                            |                            |                            |                            |
| TestTrack    | 3.1               | MovingLaneClosure                                        |                                                   |                            |                            |                            |                            |                            |                            |                            |                            |                            |                            |
| TestTrack    | 4.1a              | WorkInRightLane                                          | 2024-08-14, 2024-08-15                            |                            |                            |                            |                            |                            |                            |                            |                            |                            |                            |
| TestTrack    | 4.1b              | WorkInRightLanePennTurnpike                              |                                                   |                            |                            |                            |                            |                            |                            |                            |                            |                            |                            |
| TestTrack    | 4.2               | WorkInRightLaneNearExitRamp                              |                                                   |                            |                            |                            |                            |                            |                            |                            |                            |                            |                            |
| TestTrack    | 4.3               | WorkInEntranceRampWithStopControl                        | 2024-08-15                                        |                            |                            |                            |                            |                            |                            |                            |                            |                            |                            |
| TestTrack    | 5.1a              | WorkInRightLaneMobileWorkzone                            | 2024-09-04                                        |                            |                            |                            |                            |                            |                            |                            |                            |                            |                            |
| TestTrack    | 5.1b              | WorkInRightLaneMobileWorkzonePennTurnpike                |                                                   |                            |                            |                            |                            |                            |                            |                            |                            |                            |                            |
| TestTrack    | 5.2               | SingleLaneApproachWithTemporarySignals                   | 2024-09-13                                        |                            |                            |                            |                            |                            |                            |                            |                            |                            |                            |
| TestTrack    | 6.1               | LongTermShoulderUse                                      |                                                   |                            |                            |                            |                            |                            |                            |                            |                            |                            |                            |
| OnRoad       | I376ParkwayPitt   | WorkInRightLaneOfUndividedHighway                        | 2024-06-24, 2024-07-10, 2024-07-11                |                            | INCOMPLETE                 |                            |                            |                            |                            |                            |                            |                            |                            |
| OnRoad       | PA653Normalville  | SingleLaneApproachWithTemporarySignals                   | 2024-0-24                                         |                            |                            |                            |                            |                            |                            |                            |                            |                            |                            |
| OnRoad       | PA51Aliquippa     | WorkInRightLaneMobileWorkzone                            | 2024-09-19, 2024-09-20                            |                            |                            |                            |                            |                            |                            |                            |                            |                            |                            |



<a href="#featureextraction_datacleanclasslibrary">Back to top</a>

***

<!-- USAGE EXAMPLES -->
## Usage
<!-- Use this space to show useful examples of how a project can be used.
Additional screenshots, code examples and demos work well in this space. You may
also link to more resources. -->

1. Open MATLAB, change to the root folder of the repo, and run script_demo_DataClean once, so that the dependencies are on the path. Stay in the root folder: the test scripts look for their data from there.

2. Run any of the various test scripts, such as
   ```sh
   script_test_fcn_DataClean_cleanNaming
   ```
   or
   ```sh
   script_test_fcn_DataClean_fillGPSENUFields
   ```

3. To run all test scripts and see which ones pass, run
   ```sh
   script_test_all_functions
   ```
   Some test scripts need recordings in a LargeData folder, and say so when it is missing.

<a href="#featureextraction_datacleanclasslibrary">Back to top</a>
***

<!-- LICENSE -->
## License

Distributed under the MIT License. See `LICENSE` for more information.

<a href="#featureextraction_datacleanclasslibrary">Back to top</a>
***

<!-- CONTACT -->
## Contact

Prof. Sean Brennan - sbrennan@psu.edu

Project Link: [FeatureExtraction_DataCleanClassLibrary](https://github.com/ivsg-psu/FeatureExtraction_DataCleanClassLibrary)

<a href="#featureextraction_datacleanclasslibrary">Back to top</a>
***
