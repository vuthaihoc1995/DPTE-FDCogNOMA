%% Table IV: short-duration approximation versus the first-order RC response
clear; clc;  addpath('functions');
p = default_params();  Ptr = p.EmS/p.Td;
fprintf('%-28s %8s %8s %8s | %8s %8s\n','model','P 10 dB','S 10 dB','J 10 dB','P* (dB)','J(P*)');
[a,b,c] = outage_theory(10,p);  [Po,v] = best_power(@(q) joint_op(q,p),Ptr);
fprintf('%-28s %8.4f %8.4f %8.4f | %8.2f %8.4f\n','approximation',a,b,c,10*log10(Po),v);
for tau = [2.5 5 17.3 25 50 145]*1e-3
    t = @(P) rc_time(P,p,tau);                              % exact RC heating
    [a,b,c] = outage_theory(10,p,true,t(10),t(10*p.theta));
    [Po,v] = best_power(@(q) joint_op(q,p,true,t(q),t(q*p.theta)),Ptr);
    fprintf('RC, tau_th = %6.1f ms        %8.4f %8.4f %8.4f | %8.2f %8.4f  jointOP(12dB) %.4f vs %.4f\n',tau*1e3,a,b,c,10*log10(Po),v, ...
        joint_op(10^1.2,p,true,t(10^1.2),t(10^1.2*p.theta)),joint_op(10^1.2,p));
end
for Tp = [25 50 100 200]*1e-3                                % repeated packets, tau_th = 25 ms
    q = p;  k = 1-exp(-Tp/25e-3);  q.EmS = min(p.eta*p.Eav,k*p.Eth);  q.EmT = q.EmS;
    [a,b,c] = outage_theory(10,q);  [Po,v] = best_power(@(s) joint_op(s,q),q.EmS/q.Td);
    fprintf('period %4.0f ms, Eth %5.2f mJ    %8.4f %8.4f %8.4f | %8.2f %8.4f\n',Tp*1e3,k*p.Eth*1e3,a,b,c,10*log10(Po),v);
end
