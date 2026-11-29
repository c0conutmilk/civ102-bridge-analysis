function p = projectParameters()
%PROJECTPARAMETERS Stores the bridge geometry, material properties, and loads.

% Bridge span and discretized positions.
p.L = 1200;                         % support centre-to-centre span [mm]
p.x = 0:1:p.L;                      % positions along span [mm]
p.N = numel(p.x);
p.t = 1.27;                         % matboard thickness [mm]

% Train geometry.
p.axleOffsets = [52 228 392 568 732 908];
p.trainLength = 960;

% Material properties.
p.E = 4000;
p.mu = 0.2;
p.sigT = 30;                         % flexural tensile strength [MPa]
p.sigC = 6;                          % flexural compressive strength [MPa]
p.tauM = 4;                          % matboard shear strength [MPa]
p.tauG = 2;                          % glue shear strength [MPa]
p.K = pi^2*p.E/(12*(1-p.mu^2));

% Train load cases: one row per case, one column per axle.
loadLC1 = ones(1,6)*400/6;
locoWeight = 182;
freightWeight = 135;
loadLC2 = [locoWeight locoWeight freightWeight freightWeight ...
    freightWeight freightWeight]/2;

p.allLoads = [loadLC1; loadLC2];
p.trainWeight = sum(p.allLoads,2).';

% Design 0.
p.designs(1).type = "initial";
p.designs(1).analysisName = "Design 0 - Load Case 1";
p.designs(1).fileTag = "design0_LC1";
p.designs(1).loadCaseIndex = 1;
p.designs(1).diaphragmPositions = [0 400 800 1200];

% Final design.
p.Hfinal = 120;
p.webSpacing = 65;
p.tabWidth = 10;
p.layerStarts = [150 300];

p.designs(2).type = "final";
p.designs(2).analysisName = "Final design - Load Case 2 base case";
p.designs(2).fileTag = "final_LC2";
p.designs(2).loadCaseIndex = 2;
p.designs(2).diaphragmPositions = [0 100 200 400 600 800 1000 1100 1200];

% Numerical safeguard for divisions by zero at the supports.
p.epsilon = 1e-12;
end
