function a = calculateFactorOfSafety(V,M,s,p)
%CALCULATEFACTOROFSAFETY Calculates applied stresses and FOS for each mode.

e = p.epsilon;

% Applied stresses.
a.sigmaTop = M.*s.ytop./s.I;
a.sigmaBot = M.*s.ybar./s.I;
a.sigmaWeb = M.*s.b3./s.I;
a.tauCent = V.*s.Qcent./(s.I*2*p.t);
a.tauGlue = V.*s.Qglue./(s.I.*s.bGlue);

% Rows correspond to failure modes; columns correspond to bridge positions.
a.FOS = [p.sigT./(a.sigmaBot+e);
         p.sigC./(a.sigmaTop+e);
         s.sigmaBuck1./(a.sigmaTop+e);
         s.sigmaBuck2./(a.sigmaTop+e);
         s.sigmaBuck3./(a.sigmaWeb+e);
         p.tauM./(a.tauCent+e);
         p.tauG./(a.tauGlue+e);
         s.tauBuck./(a.tauCent+e)];

a.modeNames = ["Flexural tension", "Flexural compression", ...
    "Deck buckling, between webs", "Deck buckling, tips", ...
    "Web buckling", "Matboard shear", "Glue shear", "Shear buckling"];

[a.minFOS,a.minPosition] = min(a.FOS,[],2);
[a.governingFOS,a.governingMode] = min(a.minFOS);
end
