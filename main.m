% CIV102 Bridge Design Project - Structural Analysis
% runs Design 0 under Load Case 1 and the final design under Load Case 2.

clear; clc; close all;

% make functions in project subfolders available
projectRoot = fileparts(mfilename('fullpath'));
addpath(genpath(projectRoot));

% load project dimensions, material properties, loads, and design data
p = projectParameters();

% calculate shear-force and bending-moment envelopes for both load cases
[Venv, Menv] = calculateLoadEnvelopes(p);

% analyse each design using its corresponding load case
results = struct([]);
for d = 1:numel(p.designs)
    design = p.designs(d);
    k = design.loadCaseIndex;

    section = calculateSectionProperties(p.x, p, design);
    analysis = calculateFactorOfSafety(Venv(k,:), Menv(k,:), section, p);

    results(d).name = design.analysisName;
    results(d).fileTag = design.fileTag;
    results(d).load = p.trainWeight(k);
    results(d).V = Venv(k,:);
    results(d).M = Menv(k,:);
    results(d).section = section;
    results(d).analysis = analysis;

    printAnalysisReport(results(d), p);
    plotAnalysisResults(results(d), p);
end

% calculate mass and strength-to-weight ratio for the final design
massResults = calculateBridgeMass(p, results(end).analysis.governingFOS, results(end).load);
printMassReport(massResults);
