function G = G_approx(x,y,PS,par)
% High-SNR approximation of G(x,y), Eq. (37)
if y >= par.rho/(1-par.rho), G = 0; return; end
gs = PS/par.sigma2;                % gamma_s
gp = par.theta*PS/par.sigma2;      % gamma_p
G  = exp(-func_nu(x,y,PS,par)-x/(par.OmegaSR*(1-par.rho)*gs)-x/(par.OmegaTS*gp));
end
