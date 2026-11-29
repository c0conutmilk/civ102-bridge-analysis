function s = calculateSectionProperties(x,p,design)
%CALCULATESECTIONPROPERTIES Calculates section properties and local
%thin-plate buckling capacities at every position along the bridge.

N = numel(x);
s.ybar = zeros(1,N);
s.I = zeros(1,N);
s.Qcent = zeros(1,N);
s.Qglue = zeros(1,N);
s.ytop = zeros(1,N);
s.b3 = zeros(1,N);
s.bGlue = zeros(1,N);
s.sigmaBuck1 = zeros(1,N);
s.sigmaBuck2 = zeros(1,N);
s.sigmaBuck3 = zeros(1,N);
s.tauBuck = zeros(1,N);
s.nLayers = zeros(1,N);

for i = 1:N
    if design.type == "initial"
        % Design 0: constant cross-section along the bridge.
        rects = [100  p.t  75;
                 2*5  p.t  75-p.t;
                 2*p.t 75-p.t p.t;
                 80   p.t  0];
        H = 75+p.t;
        s.bGlue(i) = 2*(5+p.t);
        tFlange = p.t;
        b1 = 80-p.t;
        b2 = 10+p.t/2;
        webTop = 75+p.t-p.t/2;
        hWeb = 75;
    else
        % Final design: count inner deck layers present at this position.
        n = sum(p.layerStarts <= x(i) & x(i) <= p.L-p.layerStarts);
        s.nLayers(i) = n;

        rects = [100 p.t p.Hfinal-p.t]; % deck
        for k = 1:n
            rects = [rects; p.webSpacing-2*p.t, p.t, ...
                p.Hfinal-(k+1)*p.t]; %#ok<AGROW>
        end
        rects = [rects;
                 2*p.tabWidth p.t p.Hfinal-2*p.t;
                 2*p.t p.Hfinal-2*p.t p.t;
                 p.webSpacing p.t 0];

        H = p.Hfinal;
        s.bGlue(i) = 2*(p.tabWidth+p.t);
        tFlange = (n+1)*p.t;
        b1 = p.webSpacing-p.t;
        b2 = (100-p.webSpacing)/2-p.tabWidth;
        webTop = p.Hfinal-p.t;
        hWeb = p.Hfinal-2*p.t;
    end

    % Composite-section centroid and second moment of area.
    b = rects(:,1);
    h = rects(:,2);
    yb = rects(:,3);
    A = b.*h;
    yc = yb+h/2;

    s.ybar(i) = sum(A.*yc)/sum(A);
    s.I(i) = sum(b.*h.^3/12 + A.*(yc-s.ybar(i)).^2);

    % First moment of area about the neutral axis.
    Qc = 0;
    for r = 1:numel(b)
        bottomEdge = yb(r);
        topEdge = min(yb(r)+h(r),s.ybar(i));
        if topEdge > bottomEdge
            Qc = Qc+b(r)*(topEdge-bottomEdge)* ...
                (s.ybar(i)-(bottomEdge+topEdge)/2);
        end
    end

    s.Qcent(i) = Qc;
    s.Qglue(i) = A(1)*(yc(1)-s.ybar(i));

    % Dimensions used in stress and buckling calculations.
    s.ytop(i) = H-s.ybar(i);
    s.b3(i) = webTop-s.ybar(i);

    % Web panel length between adjacent diaphragms.
    diaPos = design.diaphragmPositions;
    if x(i) >= p.L
        a = p.L-max(diaPos(diaPos < p.L));
    else
        a = min(diaPos(diaPos > x(i)))-max(diaPos(diaPos <= x(i)));
    end

    % Thin-plate buckling capacities.
    s.sigmaBuck1(i) = 4*p.K*(tFlange/b1)^2;
    s.sigmaBuck2(i) = 0.425*p.K*(p.t/b2)^2;
    s.sigmaBuck3(i) = 6*p.K*(p.t/s.b3(i))^2;
    s.tauBuck(i) = 5*p.K*((p.t/hWeb)^2+(p.t/a)^2);
end
end
