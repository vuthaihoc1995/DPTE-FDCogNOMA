function [PoT,PoS,PoJ] = outage_theory(PS,par,sic,tS,tT)
% Exact primary, secondary, and joint OPs, Eqs. (31) and (34)
% tS, tT (optional, Table IV): maximum active durations of S and T
if nargin < 3, sic = true; end
if nargin < 4, tS = par.EmS/PS;  tT = par.EmT/(par.theta*PS); end
[PsiS,ThetaT,PsiST,PsiSR] = thresholds(PS,par,tS,tT);
FD  = cdf_gammaD(PsiS,PS,par);
PoT = 1-G_exact(ThetaT,PsiS,PS,par,sic);              % Eq. (31), i = T
PoS = 1-(1-FD)*G_exact(PsiST,PsiSR,PS,par,sic);       % Eq. (31), i = S
PoJ = 1-(1-FD)*G_exact(ThetaT,PsiS,PS,par,sic);       % Eq. (34)
end
