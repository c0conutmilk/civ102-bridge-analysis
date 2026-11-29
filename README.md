# CIV102 Bridge Design Project

MATLAB structural analysis of the initial bridge design and final bridge design.

## Running the analysis

1. Open MATLAB.
2. Set the Current Folder to this repository's root directory.
3. Run `main.m`.

The script calculates moving-train shear-force and bending-moment envelopes,
section properties, stresses, factors of safety, plots, and the final design's
mass and strength-to-weight ratio.

## Project organization

- `main.m`: coordinates the full analysis.
- `parameters/`: project dimensions, material properties, loads, and design data.
- `analysis/`: load envelopes, section properties, and factors of safety.
- `reporting/`: printed reports and plots.
- `mass/`: mass and strength-to-weight calculations.
- `results/`: generated plot images (created when `main.m` runs).

All dimensions are in mm unless otherwise stated. Loads are in N, stresses in
MPa, and mass in grams.
