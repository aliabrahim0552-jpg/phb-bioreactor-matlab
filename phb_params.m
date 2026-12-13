function p = phb_params()
%PHB_PARAMS  Model parameters for PHB production by Cupriavidus necator DSMZ 545 on glycerol.
%   Source: Sharma K, Srivastava AK, Sreekrishnan TR (2021) Model-based Optimization of
%   Biopolymer Production from Glycerol. Chem. Biochem. Eng. Q. 35(1):65-80,
%   doi:10.15255/CABEQ.2020.1864 (CC BY 4.0).  Values below are the paper's Table 6.
%   S1 = glycerol (g/L).  S2 = nitrogen on the paper's figure scale (see README).
    p.mumax = 0.16;   p.KS1 = 3.14;   p.KS2 = 2.6;   p.n = 3.49;
    p.invY1 = 4.11;   p.m1  = 0.002;                    % g glycerol per g biomass, g/g/h
    p.invY2 = 0.61;   p.m2  = 0.00;                     % nitrogen per g biomass
    p.k1 = 0.14;      p.k2  = 0.02;                     % growth / non-growth PHB formation
    p.Sm1 = 95.58;    p.a1  = 3.07;                     % glycerol inhibition (Luong)
    p.Sm2 = 13.0;     p.a2  = 2.85;                     % nitrogen inhibition (Luong)

    % Start of the run. S10 and V0 are from the paper's methods (40 g/L glycerol, 4 L).
    % S20 is read from the paper's Fig. 3 (about 5.8 on the figure scale), X0 was chosen
    % so the fed-batch end points match the paper's model (see README).
    p.X0 = 0.5;   p.S10 = 40;   p.S20 = 5.8;   p.V0 = 4;
end
