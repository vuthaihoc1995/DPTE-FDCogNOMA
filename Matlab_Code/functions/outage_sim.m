function [PoT,PoS,PoJ] = outage_sim(PS,par,H)
% Monte Carlo from the completion times and energies, Eqs. (9)-(13), and
% the success events in Eqs. (26), (27), and (32).
% H: unit-mean exponential samples, columns [SR TS SS SD].
PT = par.theta*PS;  rho = par.rho;  s2 = par.sigma2;
X = par.OmegaSR*H(:,1); Y = par.OmegaTS*H(:,2); Z = par.OmegaSS*H(:,3); W = par.OmegaSD*H(:,4);
gR  = (1-rho)*PS*PT*X.*Y./(((1-rho)*PS*X+s2).*(PS*Z+s2)+PT*Y*s2);
gRS = rho*PS*X./((1-rho)*PS*X+s2);
gD  = rho*PS*W./((1-rho)*PS*W+s2);
tauT = par.LT./(par.B*log2(1+gR));
tauR = par.LS./(par.B*log2(1+gRS));
tauS = par.LS./(par.B*log2(1+gD));
tauP = max(tauT,tauR);          % delivery time of the primary packet at R
tauC = max(tauP,tauS);          % duration of the cooperative unit
okT = tauP<=par.Td & PT*tauT<=par.EmT & PS*tauP<=par.EmS;
okS = tauS<=par.Td & PS*tauC<=par.EmS;
PoT = 1-mean(okT);  PoS = 1-mean(okS);  PoJ = 1-mean(okT & okS);
end
