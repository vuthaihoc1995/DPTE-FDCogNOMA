%% Table V: sensitivity of the OPs to the modeling assumptions (simulation)
clear; clc;  addpath('functions');
p = default_params();  N = 4e6;  PS = 10;  rng(5);
show = @(s,v) fprintf('%-36s %8.4f %8.4f %8.4f\n',s,v);
[a,b,c] = outage_theory(PS,p);  show('proposed (exact)',[a b c]);
[a,b,c] = outage_theory(PS,p,false);  show('ideal SIC',[a b c]);
u = p;  u.LT = 500;  u.LS = 1500;
[a,b,c] = outage_theory(PS,u);  show('unequal: proposed',[a b c]);
[a,b,c] = outage_theory(PS,u,false);  show('unequal: ideal SIC',[a b c]);
H = -log(rand(N,4));                                       % columns: S-R, T-S, S-S (RSI), S-D
Hn = H;  Hn(:,[1 2 4]) = (H(:,[1 2 4])-log(rand(N,3)))/2;  % Nakagami fading with m = 2
for xi = [0.01 0.05], [a,b,c] = sim_ext(PS,p,H,xi,0);  show(sprintf('residual SIC %.2f',xi),[a b c]); end
for n = [100 200 1000], [a,b,c] = sim_ext(PS,p,H,0,n);  show(sprintf('finite blocklength n = %d',n),[a b c]); end
[a,b,c] = sim_ext(PS,p,Hn,0,0);  show('Nakagami m = 2',[a b c]);
for tp = [1 10]*1e-6, q = p; q.Td = p.Td-tp;  [a,b,c] = outage_theory(PS,q);  show(sprintf('processing delay %g us',tp*1e6),[a b c]); end
q = p;  q.Eav = 20e-3;  q = set_budget(q);  [a,b,c] = outage_theory(PS,q);  show('Eav = 20 mJ (7 mJ RF)',[a b c]);
[Po,v] = best_power(@(s) joint_op(s,q),q.EmS/q.Td);  fprintf('   P* = %.2f dB, joint OP %.4f\n',10*log10(Po),v);
disp('Padding versus termination of the completed component');
for L = [1000 1000;500 1500;1500 500]'
    q = p;  q.LT = L(1);  q.LS = L(2);  [Jp,Jt,s] = sim_term(PS,q,H);
    fprintf('LT %d LS %d: joint OP %.4f (padding) %.4f (termination), mean energy saving %.1f %%\n',L,Jp,Jt,s);
end
