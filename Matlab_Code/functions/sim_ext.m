function [PoT,PoS,PoJ] = sim_ext(PS,par,H,xi,n)
% xi: residual fraction of the zS power after SIC. n > 0: normal approximation
% with n channel uses within Td (n = B*Td = 1000 by default) at the same rates.
PT = par.theta*PS;  rho = par.rho;
X = par.OmegaSR*H(:,1); Y = par.OmegaTS*H(:,2); Z = par.OmegaSS*H(:,3); W = par.OmegaSD*H(:,4);
L = PS*Z+1;
gR  = (1-rho)*PS*PT*X.*Y./((1-rho)*PS*X.*L+(PT*Y+L).*(1+xi*rho*PS*X));
gRS = rho*PS*X./((1-rho)*PS*X+1);   gD = rho*PS*W./((1-rho)*PS*W+1);
tS = par.EmS/PS;  t1 = min(par.Td,tS);  t2 = min(t1,par.EmT/PT);
if n == 0
    ok = @(g,L,t) double(par.B*t*log2(1+g) >= L);
else
    s = n/(par.B*par.Td);                                  % scaling of the blocklength
    V = @(g) (1-(1+g).^-2)*log2(exp(1))^2;
    ok = @(g,L,t) 0.5*erfc(-(s*par.B*t*log2(1+g)-s*L+0.5*log2(s*par.B*t))./sqrt(2*s*par.B*t*V(g)));
end
T = ok(gR,par.LT,t2).*ok(gRS,par.LS,t1);  D = ok(gD,par.LS,t1);
PoT = 1-mean(T);  PoJ = 1-mean(T.*D);
PoS = 1-mean(D.*ok(gR,par.LT,tS).*ok(gRS,par.LS,tS));
end
