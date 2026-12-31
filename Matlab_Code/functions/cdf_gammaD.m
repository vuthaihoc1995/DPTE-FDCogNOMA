function F = cdf_gammaD(x,PS,par)
% CDF of gamma_D, Lemma 1, Eq. (14)
if par.rho-(1-par.rho)*x <= 0
    F = 1;
else
    F = 1-exp(-par.sigma2*x/(par.OmegaSD*PS*(par.rho-(1-par.rho)*x)));
end
end
