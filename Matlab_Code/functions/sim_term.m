function [Jp,Jt,save_pc] = sim_term(PS,par,H)
% Joint OP with padding and with termination of the completed component.
PT = par.theta*PS;  r = par.rho;  B = par.B;
X = par.OmegaSR*H(:,1); Y = par.OmegaTS*H(:,2); Z = par.OmegaSS*H(:,3); W = par.OmegaSD*H(:,4);
gR = (1-r)*PS*PT*X.*Y./(((1-r)*PS*X+1).*(PS*Z+1)+PT*Y);
c1 = @(G) B*log2(1+r*PS*G./((1-r)*PS*G+1));                 % zS rate with the relay component
c2 = @(G) B*log2(1+r*PS*G);                                 % zS rate after its termination
tT = par.LT./(B*log2(1+gR));  G = min(X,W);                 % both D and R must decode zS
tz = par.LS./c1(G);  A = tz <= tT;                          % zS completed first
tz2 = tT+max(par.LS-tT.*c1(G),0)./c2(G);
tc = max(tz,tT);  Ep = PS*tc;
tn = tT;  tn(~A) = tz2(~A);
En = PS*tz+(1-r)*PS*(tT-tz);  e2 = PS*tT+r*PS*(tz2-tT);  En(~A) = e2(~A);
ok = tc<=par.Td & PT*tT<=par.EmT & Ep<=par.EmS;
on = tn<=par.Td & PT*tT<=par.EmT & En<=par.EmS;
Jp = 1-mean(ok);  Jt = 1-mean(on);  save_pc = 100*(1-mean(En(ok))/mean(Ep(ok)));
end
