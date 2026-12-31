function [PoT,PoS,PoJ] = outage_approx(PS,par)
% Approximate OPs: Eq. (37) is used in Eqs. (31) and (34)
[PsiS,ThetaT,PsiST,PsiSR] = thresholds(PS,par,par.EmS/PS,par.EmT/(par.theta*PS));
FD  = cdf_gammaD(PsiS,PS,par);
PoT = 1-G_approx(ThetaT,PsiS,PS,par);                 % Eq. (31), i = T
PoS = 1-(1-FD)*G_approx(PsiST,PsiSR,PS,par);          % Eq. (31), i = S
PoJ = 1-(1-FD)*G_approx(ThetaT,PsiS,PS,par);          % Eq. (34)
end
