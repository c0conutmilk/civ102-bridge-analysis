function m = calculateBridgeMass(p,governingFOS,trainLoad)
%CALCULATEBRIDGEMASS Estimates final bridge mass and strength-to-weight.

gPerArea = 750/(813*1016);  % grams per mm^2; one sheet is 813 x 1016 mm
bridgeLength = 1260;
uPieceWidth = 2*p.tabWidth+2*117.5+p.webSpacing;

pieceArea = [bridgeLength*100;
             bridgeLength*uPieceWidth;
             (p.L-2*p.layerStarts(1))*62.5;
             (p.L-2*p.layerStarts(2))*62.5;
             6*82.5*117.5+82.5*116.2+3*82.5*114.9+80*114.9;
             2*60*110+60*60];

m.pieceNames = ["Deck","U-piece (webs, bottom, tabs)", ...
    "2nd deck layer","3rd deck layer","Diaphragms","Splice plates"];
m.pieceArea = pieceArea;
m.pieceMass = pieceArea*gPerArea;
m.totalMass = sum(m.pieceMass);
m.bridgeWeight = m.totalMass/1000*9.81;
m.sheetAreaPercentage = 100*sum(pieceArea)/(813*1016);
m.predictedFailureLoad = governingFOS*trainLoad;
m.strengthToWeight = m.predictedFailureLoad/m.bridgeWeight;
end
