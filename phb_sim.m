%% PHB production by Cupriavidus necator DSMZ 545 on glycerol: published fed-batch model
%  Implements Eqs. (12)-(17) of Sharma, Srivastava & Sreekrishnan (2021), Chem. Biochem. Eng. Q.
%  35(1):65-80, doi:10.15255/CABEQ.2020.1864, with the paper's Table 6 parameters.
%  (a),(b) the paper's two feeding protocols, compared with its experiments and its own model
%  (c) PHB at the end of each run: experiment vs paper's model vs this script
%  (d) EXTRAPOLATION (not in the paper): PHB vs glycerol concentration of the feed
%  Needs phb_params.m, phb_rhs.m, phb_run.m in the same folder. No toolboxes.

clear; clc; close all;

p = phb_params();
y0 = [p.X0; 0; p.S10; p.S20; p.V0];
T  = 48;
Nscale = 10;       % the paper's figures show nitrogen x10 (see README); feeds 2.5 and 3.5 g/L -> 25 and 35
saveGif = true;  gifName = 'phb_bioreactor.gif';  nFrames = 80;  frameDelay = 0.06;

% Published numbers (Tables 7 and 8 of the paper): biomass X and PHB P at the end, g/L
exp_batch = [8.88 6.76];   exp_const = [18.79 11.37];   exp_decr = [17.59 10.71];
mod_const = [18.65 10.60]; mod_decr  = [20.57 11.54];

%% Feeding protocols from the paper's methods
sched_const = [15 35 0.100 175 2.5*Nscale];                       % 100 mL/h from 15 to 35 h
sched_decr  = [16 24 0.075 200 3.5*Nscale; ...                    % 75, 55, 35 mL/h
               24 32 0.055 200 3.5*Nscale; ...
               32 48 0.035 200 3.5*Nscale];

[tb, Yb] = phb_run(p, y0, zeros(0, 5), 42);                       % batch, 42 h
[tc, Yc] = phb_run(p, y0, sched_const, T);
[td, Yd] = phb_run(p, y0, sched_decr,  T);

%% (d) extrapolation: glycerol concentration in the feed
S01grid = linspace(50, 450, 41);
Pend = zeros(size(S01grid));
for j = 1:numel(S01grid)
    [~, Ys] = phb_run(p, y0, [15 35 0.100 S01grid(j) 2.5*Nscale], T);
    Pend(j) = Ys(end, 2);
end

%% Figure
fig = figure('Color', 'w', 'Position', [60 60 1150 820]);
green = [0.15 0.65 0.45];  blue = [0.20 0.45 0.85];  red = [0.85 0.20 0.25];

ax1 = subplot(2, 2, 1);  hold(ax1, 'on');  grid(ax1, 'on');
fill(ax1, [15 35 35 15], [0 0 45 45], [0.93 0.93 0.93], 'EdgeColor', 'none');
hX1 = plot(ax1, nan, nan, 'LineWidth', 2.5, 'Color', green);
hP1 = plot(ax1, nan, nan, 'LineWidth', 2.5, 'Color', blue);
hS1 = plot(ax1, nan, nan, 'LineWidth', 2.5, 'Color', red);
plot(ax1, 48, exp_const(1), 's', 'MarkerFaceColor', green, 'MarkerEdgeColor', 'k', 'MarkerSize', 9);
plot(ax1, 48, exp_const(2), 's', 'MarkerFaceColor', blue,  'MarkerEdgeColor', 'k', 'MarkerSize', 9);
plot(ax1, 48, mod_const(1), 'x', 'Color', 'k', 'MarkerSize', 10, 'LineWidth', 2);
plot(ax1, 48, mod_const(2), 'x', 'Color', 'k', 'MarkerSize', 10, 'LineWidth', 2);
xlim(ax1, [0 T]);  ylim(ax1, [0 45]);  xlabel(ax1, 'Hours');  ylabel(ax1, 'g/L');
title(ax1, '(a) Constant feed (100 mL/h, 15-35 h)', 'FontSize', 12);
legend(ax1, {'Feeding', 'Biomass', 'PHB', 'Glycerol', 'Experiment (paper)', '', 'Paper model', ''}, ...
       'Location', 'northwest', 'FontSize', 7);

ax2 = subplot(2, 2, 2);  hold(ax2, 'on');  grid(ax2, 'on');
fill(ax2, [16 48 48 16], [0 0 45 45], [0.93 0.93 0.93], 'EdgeColor', 'none');
hX2 = plot(ax2, nan, nan, 'LineWidth', 2.5, 'Color', green);
hP2 = plot(ax2, nan, nan, 'LineWidth', 2.5, 'Color', blue);
hS2 = plot(ax2, nan, nan, 'LineWidth', 2.5, 'Color', red);
plot(ax2, 48, exp_decr(1), 's', 'MarkerFaceColor', green, 'MarkerEdgeColor', 'k', 'MarkerSize', 9);
plot(ax2, 48, exp_decr(2), 's', 'MarkerFaceColor', blue,  'MarkerEdgeColor', 'k', 'MarkerSize', 9);
plot(ax2, 48, mod_decr(1), 'x', 'Color', 'k', 'MarkerSize', 10, 'LineWidth', 2);
plot(ax2, 48, mod_decr(2), 'x', 'Color', 'k', 'MarkerSize', 10, 'LineWidth', 2);
xlim(ax2, [0 T]);  ylim(ax2, [0 45]);  xlabel(ax2, 'Hours');  ylabel(ax2, 'g/L');
title(ax2, '(b) Decreasing feed (75 -> 55 -> 35 mL/h)', 'FontSize', 12);

ax3 = subplot(2, 2, 3);
Pscript = [Yb(end, 2); Yc(end, 2); Yd(end, 2)];
bars = [exp_batch(2) NaN Pscript(1); exp_const(2) mod_const(2) Pscript(2); exp_decr(2) mod_decr(2) Pscript(3)];
bar(ax3, bars);  grid(ax3, 'on');
set(ax3, 'XTickLabel', {'Batch (42 h)', 'Constant feed', 'Decreasing feed'});
ylabel(ax3, 'PHB at end (g/L)');
legend(ax3, {'Experiment (paper)', 'Paper model', 'This script'}, 'Location', 'northwest', 'FontSize', 8);
title(ax3, '(c) PHB: experiment vs model', 'FontSize', 12);

ax4 = subplot(2, 2, 4);  hold(ax4, 'on');  grid(ax4, 'on');
plot(ax4, S01grid, Pend, '-', 'LineWidth', 2.5, 'Color', [0.95 0.60 0.10]);
[~, ib] = max(Pend);
plot(ax4, S01grid(ib), Pend(ib), 'p', 'MarkerSize', 16, 'MarkerFaceColor', 'y', 'MarkerEdgeColor', 'k');
xlabel(ax4, 'Glycerol in the feed (g/L)');  ylabel(ax4, 'PHB at 48 h (g/L)');
title(ax4, '(d) Model extrapolation (not validated)', 'FontSize', 12);

%% Animate + GIF
i1 = round(linspace(1, numel(tc), nFrames));
i2 = round(linspace(1, numel(td), nFrames));
for f = 1:nFrames
    k = i1(f);  m = i2(f);
    set(hX1, 'XData', tc(1:k), 'YData', Yc(1:k, 1));
    set(hP1, 'XData', tc(1:k), 'YData', Yc(1:k, 2));
    set(hS1, 'XData', tc(1:k), 'YData', Yc(1:k, 3));
    set(hX2, 'XData', td(1:m), 'YData', Yd(1:m, 1));
    set(hP2, 'XData', td(1:m), 'YData', Yd(1:m, 2));
    set(hS2, 'XData', td(1:m), 'YData', Yd(1:m, 3));
    drawnow;
    if saveGif
        im = frame2im(getframe(fig));
        [A, map] = rgb2ind(im, 256);
        if f == 1
            imwrite(A, map, gifName, 'gif', 'LoopCount', Inf, 'DelayTime', frameDelay);
        else
            imwrite(A, map, gifName, 'gif', 'WriteMode', 'append', 'DelayTime', frameDelay);
        end
    end
end
print(fig, 'phb_bioreactor.png', '-dpng', '-r150');

fprintf('Batch 42 h : biomass %.2f, PHB %.2f g/L   (experiment %.2f / %.2f)\n', Yb(end,1), Yb(end,2), exp_batch);
fprintf('Constant   : biomass %.2f, PHB %.2f g/L   (paper model %.2f / %.2f, experiment %.2f / %.2f)\n', Yc(end,1), Yc(end,2), mod_const, exp_const);
fprintf('Decreasing : biomass %.2f, PHB %.2f g/L   (paper model %.2f / %.2f, experiment %.2f / %.2f)\n', Yd(end,1), Yd(end,2), mod_decr, exp_decr);
fprintf('Extrapolation: best feed glycerol %.0f g/L -> %.2f g/L PHB\n', S01grid(ib), Pend(ib));
if saveGif, fprintf('Saved animation: %s\n', gifName); end
