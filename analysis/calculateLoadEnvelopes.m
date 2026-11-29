function [Venv, Menv] = calculateLoadEnvelopes(p)
%CALCULATELOADENVELOPES Finds maximum absolute shear and maximum moment
% at every position for each train load case and both travel directions.

Venv = zeros(size(p.allLoads,1),p.N);
Menv = zeros(size(p.allLoads,1),p.N);

for k = 1:size(p.allLoads,1)
    P = p.allLoads(k,:);

    for front = 0:(p.L+p.trainLength)
        for direction = 1:2
            if direction == 1
                axleX = front-p.axleOffsets;       % left to right
            else
                axleX = (p.L-front)+p.axleOffsets; % right to left
            end

            onBridge = axleX >= 0 & axleX <= p.L;
            Pon = P(onBridge);
            xOn = axleX(onBridge);

            RB = sum(Pon.*xOn)/p.L;
            RA = sum(Pon)-RB;

            V = RA*ones(1,p.N);
            M = RA*p.x;

            for i = 1:numel(xOn)
                V = V-Pon(i)*(p.x > xOn(i));
                M = M-Pon(i)*max(p.x-xOn(i),0);
            end

            Venv(k,:) = max(Venv(k,:),abs(V));
            Menv(k,:) = max(Menv(k,:),M);
        end
    end
end
end
