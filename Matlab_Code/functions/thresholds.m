function [PsiS,ThetaT,PsiST,PsiSR] = thresholds(PS,par,tS,tT)
% SINR thresholds defined below Eqs. (29) and (30)
% tS = EmS/PS and tT = EmT/PT: maximum active durations of S and T
% (the exponent is limited to 60 to avoid numerical overflow)
psi    = @(L,t) 2^min(L/(par.B*t),60)-1;
PsiS   = psi(par.LS,min(par.Td,tS));
ThetaT = psi(par.LT,min([par.Td,tT,tS]));
PsiST  = psi(par.LT,tS);
PsiSR  = psi(par.LS,tS);
end
