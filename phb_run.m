function [t, Y] = phb_run(p, y0, sched, T, dtOut)
%PHB_RUN  Simulate a feeding schedule.
%   sched: rows [t0 t1 F S01 S02]  (h, h, L/h, g/L, g/L); outside the windows F = 0 (batch).
%   Returns t and Y = [X P S1 S2 V] on a grid with spacing about dtOut hours.
    if nargin < 5, dtOut = 0.25; end
    bp = unique([0; T; sched(:,1); sched(:,2)]);
    bp = bp(bp >= 0 & bp <= T);
    opt = odeset('RelTol', 1e-8, 'AbsTol', 1e-10);
    t = 0;  Y = y0(:)';  y = y0(:);
    for k = 1:numel(bp)-1
        a = bp(k);  b = bp(k+1);
        F = 0;  S01 = 0;  S02 = 0;
        r = find(sched(:,1) <= a & a < sched(:,2), 1);
        if ~isempty(r), F = sched(r,3);  S01 = sched(r,4);  S02 = sched(r,5); end
        n = max(ceil((b - a)/dtOut), 2);
        [tt, yy] = ode45(@(t, y) phb_rhs(t, y, p, F, S01, S02), linspace(a, b, n+1), y, opt);
        t = [t; tt(2:end)];  Y = [Y; yy(2:end, :)];
        y = yy(end, :)';
    end
end
