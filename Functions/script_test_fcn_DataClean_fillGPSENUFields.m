% script_test_fcn_DataClean_fillGPSENUFields.m
% tests fcn_DataClean_fillGPSENUFields.m

% REVISION HISTORY:
% 2026_12_27 - S. Brennan (drafted with Claude)
% -- wrote the code originally

%% Set up the workspace
close all

%% Demonstration cases (1XXXX)
%
% DEMO case 10001: fill the ENU fields of all GPS sensors in example data
% The example file holds GPS, encoder and trigger data from the mapping van
load(fullfile(cd,'Data','ExampleData_cleanData2.mat'),'dataStructure');

% The place that becomes the origin: [latitude (deg), longitude (deg), altitude (m)]
ref_baseStationLLA = [40.44181017, -79.76090840, 327.428]; % Pittsburgh, site 1

filledDataStructure = fcn_DataClean_fillGPSENUFields(dataStructure, ref_baseStationLLA);

% Every GPS sensor with a position has east, north and up in meters
sensorNames = {'GPS_SparkFun_Front_GGA','GPS_SparkFun_LeftRear_GGA','GPS_SparkFun_RightRear_GGA'};
for ith_sensor = 1:length(sensorNames)
    thisSensor = filledDataStructure.(sensorNames{ith_sensor});
    Nrows = length(thisSensor.Latitude);
    assert(isequal(size(thisSensor.xEast),[Nrows 1]));
    assert(isequal(size(thisSensor.yNorth),[Nrows 1]));
    assert(isequal(size(thisSensor.zUp),[Nrows 1]));
end

%% Test cases (2XXXX)
%
% TEST case 20001: known positions give known ENU values
ref_baseStationLLA = [40.86368573 -77.83592832 344.189]; % Test track base station
clear testStructure
% Row 1: the origin. Row 2: 10 m above it. Row 3: 0.001 deg north of it.
testStructure.GPS_Test.Latitude  = ref_baseStationLLA(1) + [0; 0; 0.001];
testStructure.GPS_Test.Longitude = ref_baseStationLLA(2) + [0; 0; 0];
testStructure.GPS_Test.Altitude  = ref_baseStationLLA(3) + [0; 10; 0];
filled = fcn_DataClean_fillGPSENUFields(testStructure, ref_baseStationLLA);

% The origin is at zero
assert(max(abs([filled.GPS_Test.xEast(1) filled.GPS_Test.yNorth(1) filled.GPS_Test.zUp(1)]))<1E-6);
% 10 m higher is 10 m up, and nowhere else
assert(max(abs([filled.GPS_Test.xEast(2) filled.GPS_Test.yNorth(2) filled.GPS_Test.zUp(2)-10]))<1E-6);
% A degree of latitude on the WGS84 ellipsoid is a*(1-e^2)/(1-e^2*sin(lat)^2)^1.5
% times pi/180, plus the altitude's share
a = 6378137; e2 = 0.00669437999014; lat = ref_baseStationLLA(1)*pi/180;
expectedNorth = (a*(1-e2)/(1-e2*sin(lat)^2)^1.5 + ref_baseStationLLA(3))*0.001*pi/180;
assert(abs(filled.GPS_Test.yNorth(3)-expectedNorth)<0.01);
assert(abs(filled.GPS_Test.xEast(3))<1E-6);

% TEST case 20002: sensors without a position, or without GPS in the name,
% are passed through unchanged
testStructure.GPS_Test_VTG.SpdOverGrndKmph = [1; 2; 3];
testStructure.ENCODER_Test.DeltaCounts = [4; 5; 6];
filled = fcn_DataClean_fillGPSENUFields(testStructure, ref_baseStationLLA);
assert(isequal(filled.GPS_Test_VTG,testStructure.GPS_Test_VTG));
assert(isequal(filled.ENCODER_Test,testStructure.ENCODER_Test));

%% Fast mode cases (8XXXX)
% (none: the function has no fast mode)

%% BUG cases
%
% BUG case: GPS sensors without Latitude stopped the function (2026_12_27)
% (each section sets its own inputs, since the test runner runs them apart)
load(fullfile(cd,'Data','ExampleData_cleanData.mat'),'dataStructure');
ref_baseStationLLA = [40.86368573 -77.83592832 344.189]; % Test track base station
assert(~isfield(dataStructure.GPS_SparkFun_Front_VTG,'Latitude'));
filled = fcn_DataClean_fillGPSENUFields(dataStructure, ref_baseStationLLA);
assert(isfield(filled.GPS_SparkFun_Front_GGA,'xEast'));

%% Fail conditions
if 1==0
    % No reference location given
    fcn_DataClean_fillGPSENUFields(dataStructure);
end
