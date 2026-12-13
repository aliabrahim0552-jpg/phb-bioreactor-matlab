function dy = phb_rhs(~, y, p, F, S01, S02)
%PHB_RHS  Fed-batch model, Eqs. (12)-(17) of Sharma et al. (2021).
%   y = [X; P; S1; S2; V]   biomass (g/L), PHB (g/L), glycerol, nitrogen, volume (L)
%   F = feed rate (L/h);  S01, S02 = glycerol and nitrogen concentration in the feed.
%   A single feed stream carries both nutrients, so F1 = F2 = F in the paper's notation
%   for the feed terms, and dV/dt = F.
    X = y(1);  P = y(2);  S1 = max(y(3), 0);  S2 = max(y(4), 0);  V = y(5);
    mu = p.mumax * S1/(S1 + p.KS1) * S2^p.n/(S2^p.n + p.KS2^p.n) ...
         * max(1 - (S1/p.Sm1)^p.a1, 0) * max(1 - (S2/p.Sm2)^p.a2, 0);
    q  = F / V;                                                     % dilution rate D = F/V
    dX  = mu*X - q*X;                                               % Eq. (14)
    dP  = (p.k1*mu + p.k2)*X - q*P;                                 % Eq. (17)
    dS1 = -(p.invY1*mu + p.m1)*X + q*(S01 - S1);                    % Eq. (15)
    dS2 = -(p.invY2*mu + p.m2)*X + q*(S02 - S2);                    % Eq. (16)
    dy  = [dX; dP; dS1; dS2; F];                                    % Eq. (12)
end
