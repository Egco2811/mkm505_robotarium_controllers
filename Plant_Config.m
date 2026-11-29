
%% ================================================
%  MULTI-ROBOT PLANT CONFIGURATION
%  Model: MKM505_Unicycle_Robot_Plant_v2
% ================================================

CFG = struct();

%% 1. SIMULATION SETTINGS

CFG.Ts = 0.05;              % Sampling time [s]
CFG.StopTime = 0.50;         % Simulation duration [s]

%% 2. ROBOT INITIAL STATES & TEST COMMANDS

% ROBOT 1
CFG.robots(1).pose0 = [0;0;0];
CFG.robots(1).uCmd = [0.1;0];

% ROBOT 2
CFG.robots(2).pose0 = [0.5;0;0];
CFG.robots(2).uCmd = [0;0];

% uCmd = [v_cmd; omega_cmd]
% v_cmd     [m/s]
% omega_cmd [rad/s]

%% 3. ROBOT GEOMETRY

CFG.geometry.wheelRadius = 0.016;   % [m]
CFG.geometry.wheelBase = 0.11;   % [m]
CFG.geometry.robotRadius = 0.055;   % [m]

CFG.geometry.bodyCenterOffset = 0.025; % [m]
CFG.geometry.sensorCenterOffset = 0.01; % [m]

%% 4. ACTUATOR LIMITS

CFG.limits.maxWheelLinearSpeed = 0.2; % [m/s]

CFG.limits.maxWheelRate = ...
    CFG.limits.maxWheelLinearSpeed / ...
    CFG.geometry.wheelRadius;

%% 5. COLLISION SAFETY

CFG.safety.collisionDiameter = 0.135; % [m]

%% 6. ROBOTARIUM ARENA

CFG.arena.xMin = -1.6;
CFG.arena.xMax =  1.6;

CFG.arena.yMin = -1.0;
CFG.arena.yMax =  1.0;

%% 7. OBSTACLE MAP

% One vertical wall at x = 1.5 m
CFG.obstacles = cat(3,[1.0 1.0],[-1 1]);

%% 8. ENCODER PARAMETERS

CFG.encoder.countsPerRev = 28;
CFG.encoder.gearRatio = 100.37;
CFG.encoder.noiseCoefficient = 0.25;

%% 9. IMU PARAMETERS

CFG.imu.offsetX = 0.05621;
CFG.imu.offsetY = -0.0130372;

CFG.imu.gravity = 9.81;

CFG.imu.accelStd = ...
    [0.012929; 0.012127; 0.052979];

CFG.imu.gyroStd = ...
    [0.001663; 0.001216; 0.002372];

%% 10. MAGNETOMETER & ORIENTATION

CFG.magnetometer.Bxy = 8.0;     % [microtesla]
CFG.magnetometer.Bz = -42.0;   % [microtesla]

CFG.magnetometer.std = ...
    [3.275843; 2.365798; 5.232685];

CFG.orientation.stdDeg = 0.310830;

%% 11. DISTANCE SENSOR PARAMETERS

CFG.distance.maxRange = 1.2;   % [m]

CFG.distance.error = 0.03;
CFG.distance.dropoutProbability = 0.035;
CFG.distance.outlierProbability = 0.014;

% Sensor mounting positions and directions
% Each column = [x; y; heading]

CFG.distance.sensorFrames = ...
    [-0.04, 0, 0.04, 0.05, 0.04, 0, -0.04;
      0.04, 0.06, 0.05, 0, -0.05, -0.06, -0.04;
      pi, pi/2, pi/4, 0, -pi/4, -pi/2, -pi];

%% 12. NOISE ENABLE SWITCHES

% 0 = Noise OFF
% 1 = Noise ON

CFG.noise.encoder = 0;
CFG.noise.imu = 0;
CFG.noise.magnetometer = 0;
CFG.noise.distance = 0;

%% 13. RANDOM SEEDS

CFG.seeds.encoderLeft  = 101;
CFG.seeds.encoderRight = 202;

CFG.seeds.accel = [301; 302; 303];
CFG.seeds.gyro  = [401; 402; 403];

CFG.seeds.magnetometer = [501; 502; 503];
CFG.seeds.orientation  = 601;

CFG.seeds.distanceGaussian = (701:707)';
CFG.seeds.distanceDropout  = (711:717)';
CFG.seeds.distanceOutlier  = (721:727)';
CFG.seeds.distanceValue    = (731:737)';

% Different streams for the two robots
CFG.robots(1).seedOffset = 0;
CFG.robots(2).seedOffset = 1000;

%% 14. INITIAL MEMORY VALUES

CFG.init.encoderCounts = [0;0];
CFG.init.encoderDelta = [0;0];

CFG.init.previousVelocities = [0;0];
CFG.init.accelerometer = zeros(3,1);
CFG.init.gyroscope = zeros(3,1);

CFG.init.magnetometer = zeros(3,1);
CFG.init.orientation = 0;

CFG.init.distances = NaN(7,1);
CFG.init.measurementStatus = -ones(7,1);

CFG.init.errorCounts = zeros(3,1);

%% 15. CONFIGURATION SUMMARY

disp('===================================');
disp('MULTI-ROBOT PLANT CONFIG LOADED');
disp('===================================');

fprintf('Sample time: %.3f s\n', CFG.Ts);
fprintf('Stop time: %.3f s\n', CFG.StopTime);

disp('Robot 1 initial pose:');
disp(CFG.robots(1).pose0);

disp('Robot 2 initial pose:');
disp(CFG.robots(2).pose0);

disp('Robot 1 commands:');
disp(CFG.robots(1).uCmd);

disp('Robot 2 commands:');
disp(CFG.robots(2).uCmd);
