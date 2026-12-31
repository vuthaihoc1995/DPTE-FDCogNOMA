function par = default_params()
% Default parameters (Table II). Powers are normalized so that
% sigma2 = 1 and C0/sigma2 = 30 dB; see README for the SNR-to-power mapping.
par.B      = 1e6;              % Bandwidth [Hz]
par.LS     = 1000;             % Secondary packet size [bits]
par.LT     = 1000;             % Primary packet size [bits]
par.Td     = 1e-3;             % Common deadline [s]
par.rho    = 0.75;             % NOMA power-allocation coefficient
par.theta  = 0.9;              % Power ratio, PT = theta*PS
par.sigma2 = 1;                % Normalized noise power
par.beta   = 3;                % Path-loss exponent
par.C0     = 10^(30/10);       % Reference gain over noise at 1 m
par.OmegaSD = par.C0*10^(-par.beta);
par.OmegaTS = par.C0*10^(-par.beta);
par.OmegaSR = par.C0*8^(-par.beta);
par.OmegaSS = 10^(-20/10);     % Residual self-interference
par.eta    = 0.35;             % Drain-to-RF efficiency
par.cth    = 2e-2;             % Equivalent thermal capacitance [J/K]
par.tmax   = 1;                % Maximum temperature rise [K]
par.Eav    = 40e-3;            % Stored (DC) energy [J]
par = set_budget(par);
end
