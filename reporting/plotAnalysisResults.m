function plotAnalysisResults(result,p)
%PLOTANALYSISRESULTS Creates and saves shear and moment capacity plots.

x = p.x;
V = result.V;
M = result.M;
FOS = result.analysis.FOS;
fosMin = result.analysis.minFOS;

[ Vmax,~ ] = max(V);
[ Mmax,~ ] = max(M);

% Save generated figures in the repository's results folder.
resultsFolder = fullfile(fileparts(fileparts(mfilename('fullpath'))),'results');
if ~exist(resultsFolder,'dir')
    mkdir(resultsFolder);
end

% Shear force and shear-related capacities.
figure;
plot(x,V,"k","LineWidth",2);
hold on;
plot(x,FOS(6,:).*V,"r");
plot(x,FOS(7,:).*V,"b");
plot(x,FOS(8,:).*V,"g");
hold off;
ylim([0,3*min(FOS(6,:))*Vmax]);
grid on;
title(result.name+": shear capacity");
xlabel("x (mm)");
ylabel("V (N)");
legend("Shear force envelope","Matboard shear","Glue shear","Shear buckling");
saveas(gcf,fullfile(resultsFolder,result.fileTag+"_shear.png"));

% Bending moment and bending-related capacities.
inside = 2:numel(x)-1;
figure;
plot(x,M,"k","LineWidth",2);
hold on;
plot(x(inside),FOS(1,inside).*M(inside),"r");
plot(x(inside),FOS(2,inside).*M(inside),"b");
plot(x(inside),FOS(3,inside).*M(inside),"g");
plot(x(inside),FOS(4,inside).*M(inside),"m");
plot(x(inside),FOS(5,inside).*M(inside),"c");
hold off;
ylim([0,2.5*min(fosMin(1:5))*Mmax]);
grid on;
title(result.name+": moment capacity");
xlabel("x (mm)");
ylabel("M (N*mm)");
legend("Bending moment envelope","Flexural tension","Flexural compression", ...
    "Deck buckling, between webs","Deck buckling, tips","Web buckling");
saveas(gcf,fullfile(resultsFolder,result.fileTag+"_moment.png"));
end
