# Bioreactor Simulation in MATLAB: Chemostat Washout and Fed-Batch Feeding

Monod growth, product formation (Luedeking-Piret), chemostat washout, and a search for the best
feeding strategy in a fed-batch culture. No toolboxes needed (R2016b or newer).

## Files
- `growth_rate.m` - Monod growth with optional substrate inhibition (Haldane)
- `chemostat_rhs.m`, `fedbatch_rhs.m` - model equations
- `fedbatch_run.m` - runs a fed-batch with constant or exponential feeding
- `bioreactor_sim.m` - main script: four panels, saves `bioreactor.gif` and `bioreactor.png`

## Run
Put all five files in one folder and run `bioreactor_sim`. Takes under a minute to compute.

## What the four panels show
- (a) A chemostat reaches steady state; raising the dilution rate above the critical value
  `D_crit = mumax*Sf/(Ks+Sf)` washes the culture out.
- (b) Steady states vs dilution rate: exact formulas (curves) agree with simulation (dots).
- (c) Fed-batch product vs constant feed rate: too little feed limits growth, too much
  causes substrate inhibition. The best rate sits close to the cliff.
- (d) Product over time for overfeeding, the best constant feed, and an exponential ramp.

## Model
```
mu = mumax*S / (Ks + S + S^2/Ki)
dX/dt = (mu - F/V)*X
dS/dt = (F/V)*(Sf - S) - mu*X/Yxs
dP/dt = (alpha*mu + beta)*X - (F/V)*P
dV/dt = F
```
Parameters are illustrative, not fitted to any organism or process. The exponential ramp is a
simple heuristic and is not optimized. Real bioreactors also involve oxygen transfer, pH,
overflow metabolism and measurement noise that this model ignores.
