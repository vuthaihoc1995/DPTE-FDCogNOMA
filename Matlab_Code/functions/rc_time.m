function t = rc_time(P,par,tau)
% Maximum active duration for RF power P: exact first-order RC heating
% P(1-eta)/eta*Rth*(1-exp(-t/tau)) <= tmax, and stored energy.
r = par.Eth/(P*tau);
if r >= 1, th = Inf; else, th = -tau*log(1-r); end
t = min(par.eta*par.Eav/P,th);
end
