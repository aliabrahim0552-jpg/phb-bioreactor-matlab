# PHB Production by Cupriavidus necator on Glycerol: a Published Fed-Batch Model in MATLAB

MATLAB implementation of the fed-batch model in:

Sharma K., Srivastava A.K., Sreekrishnan T.R. (2021). Model-based Optimization of Biopolymer Production from Glycerol. Chem. Biochem. Eng. Q. 35(1):65-80. doi:10.15255/CABEQ.2020.1864 (open access, CC BY 4.0)

Strain: Cupriavidus necator DSMZ 545. Process: glycerol to PHB (a biodegradable plastic) in a 7-L reactor with 4 L working volume. Equations (12)-(17) and the Table 6 parameters are used as published. No toolboxes needed (R2016b or newer).

## Files
- phb_params.m - Table 6 parameters and start conditions
- phb_rhs.m - model equations
- phb_run.m - runs a feeding schedule
- phb_sim.m - main script: four panels, saves phb_bioreactor.gif and .png

## Run
Put the four .m files in one folder and run phb_sim.

## How well does it match the paper?
End of run, g/L (biomass / PHB):

| Run | Experiment (paper) | Paper's model | This implementation |
|---|---|---|---|
| Batch, 42 h | 8.88 / 6.76 | not tabulated | 8.33 / 5.14 |
| Constant feed (100 mL/h, 15-35 h) | 18.79 / 11.37 | 18.65 / 10.60 | 18.97 / 10.70 |
| Decreasing feed (75, 55, 35 mL/h) | 17.59 / 10.71 | 20.57 / 11.54 | 20.48 / 11.01 |

Biomass and PHB for the two fed-batch runs agree with the paper's own model to within about 5%. Batch PHB is under-predicted by about 24% compared with the experiment.

## Things I had to infer
1. Nitrogen scale. The paper's figures label nitrogen as "x10". Entering the nitrogen feeds (2.5 and 3.5 g/L) unscaled gives only 5.9 and 6.7 g/L biomass, far from the paper's roughly 19-20 g/L. Entering them on the x10 scale (25 and 35) reproduces the paper's predictions, so the script uses Nscale = 10. This is my inference, not a statement in the paper.
2. Start conditions. Initial glycerol (40 g/L) and volume (4 L) are from the methods. Initial nitrogen (5.8 on the figure scale) was read from the paper's Fig. 3. The initial biomass (0.5 g/L) was not given; it was chosen so the fed-batch end points match the paper's model. No Table 6 parameter was changed.
3. Single feed stream. The paper's experiments feed glycerol and nitrogen together, so the feed terms use one flow rate F.
4. Left out: the pseudo-steady-state strategy, because the nitrogen concentration in its feed is not specified and the result is very sensitive to it.

Panel (d), PHB versus glycerol concentration in the feed, is an extrapolation, not from the paper, and has not been checked against experiments.
