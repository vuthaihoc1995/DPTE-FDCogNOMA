function G = G_exact(x,y,PS,par,sic)
% Exact joint CCDF G(x,y) = Pr{gamma_R >= x, gamma_RS >= y}, Lemma 3, Eq. (23)
% sic = false: ideal SIC, i.e., G(x,0)
if nargin < 5, sic = true; end
if ~sic, y = 0; end
if y >= par.rho/(1-par.rho), G = 0; return; end
gs = PS/par.sigma2;                % gamma_s
gp = par.theta*PS/par.sigma2;      % gamma_p
Delta = x*(1+x)/(par.OmegaSR*par.OmegaTS*(1-par.rho));
a  = Delta/(gs*gp);
b  = gs*x/(Delta*par.OmegaTS)+gp/(Delta*par.OmegaSS);
nu = func_nu(x,y,PS,par);
G  = gp/(par.OmegaSS*Delta) ...
    *exp(-x/(par.OmegaSR*(1-par.rho)*gs)-x/(par.OmegaTS*gp)) ...
    *func_f(a,b,nu);
end
