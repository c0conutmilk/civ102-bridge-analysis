function printAnalysisReport(result,p)
%PRINTANALYSISREPORT Prints loading, section, and failure-mode results.

x = p.x;
V = result.V;
M = result.M;
s = result.section;
a = result.analysis;

fprintf("\n================================================================\n");
fprintf("%s  (train = %.0f N)\n",result.name,result.load);
fprintf("================================================================\n");

[Vmax,iV] = max(V);
[Mmax,iM] = max(M);
fprintf("V_max = %.2f N at x = %.0f mm\n",Vmax,x(iV));
fprintf("M_max = %.0f N*mm at x = %.0f mm\n",Mmax,x(iM));

fprintf(["Section at support (x = 0): ybar = %.2f mm, I = %.0f mm^4, " ...
    "Q_cent = %.0f mm^3, Q_glue = %.0f mm^3\n"], ...
    s.ybar(1),s.I(1),s.Qcent(1),s.Qglue(1));

mid = find(x == p.L/2,1);
fprintf(["Section at midspan (x = %.0f): ybar = %.2f mm, I = %.0f mm^4, " ...
    "Q_cent = %.0f mm^3, Q_glue = %.0f mm^3\n"], ...
    x(mid),s.ybar(mid),s.I(mid),s.Qcent(mid),s.Qglue(mid));

fprintf(["Capacities (MPa) at midspan: buck1 = %.2f, buck2 = %.2f, " ...
    "buck3 = %.2f, tau_buck = %.3f\n"], ...
    s.sigmaBuck1(mid),s.sigmaBuck2(mid),s.sigmaBuck3(mid),s.tauBuck(mid));

fprintf("\n%-30s %8s %10s\n","Failure mode","min FOS","at x (mm)");
for k = 1:numel(a.modeNames)
    fprintf("%-30s %8.3f %10.0f\n",a.modeNames(k), ...
        a.minFOS(k),x(a.minPosition(k)));
end

fprintf("\nGoverning: %s, FOS = %.3f -> predicted failure load = %.0f N\n", ...
    a.modeNames(a.governingMode),a.governingFOS,a.governingFOS*result.load);
end
