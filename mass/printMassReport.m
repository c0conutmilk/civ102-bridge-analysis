function printMassReport(m)
%PRINTMASSREPORT Prints component mass and final strength-to-weight ratio.

fprintf("\n================================================================\n");
fprintf("Final design - mass and strength-to-weight\n");
fprintf("================================================================\n");

for k = 1:numel(m.pieceNames)
    fprintf("%-30s %6.1f g  (%4.1f%%)\n",m.pieceNames(k), ...
        m.pieceMass(k),100*m.pieceMass(k)/m.totalMass);
end

fprintf("Total mass = %.0f g (weight = %.2f N), uses %.0f%% of the sheet area\n", ...
    m.totalMass,m.bridgeWeight,m.sheetAreaPercentage);
fprintf("Strength-to-weight = %.0f N / %.2f N = %.0f\n", ...
    m.predictedFailureLoad,m.bridgeWeight,m.strengthToWeight);
end
