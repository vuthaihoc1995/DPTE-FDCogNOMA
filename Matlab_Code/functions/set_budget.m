function par = set_budget(par)
% Effective RF transmit-energy budget, Eq. (1): stored energy times eta,
% and thermally permissible RF energy.
par.Eth = par.eta*par.cth*par.tmax/(1-par.eta);
par.EmS = min(par.eta*par.Eav, par.Eth);
par.EmT = par.EmS;
end
