function nu = func_nu(x,y,PS,par)
% Function nu(x,y), Eq. (24)
gs = PS/par.sigma2;
nu = 1/(par.OmegaSR*gs)*max(0,y/(par.rho-(1-par.rho)*y)-x/(1-par.rho));
end
