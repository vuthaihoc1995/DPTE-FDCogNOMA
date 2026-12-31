%% Figure 9: Impact of equivalent thermal capacitance
clear; clc;  addpath('functions');
par = default_params();
Nmc = 5e5;  rng(9);  H = -log(rand(Nmc,4));
cth = logspace(-3,-1,25);  eta = [0.25 0.5 0.75];
for m = 1:3
    for k = 1:numel(cth), p = par; p.eta = eta(m); p.cth = cth(k); pv{k} = set_budget(p); end
    R{m} = run_case(10,pv,H);  lab{m} = sprintf('$\\eta_i=%.2f$ (sim.)',eta(m));
end
if ~exist('results','dir'), mkdir('results'); end
save('-v7','results/fig9.mat','cth','R');
figure('Position',[100 100 520 380]);  plot_op(cth,R,lab,false);  set(gca,'XScale','log');
xlabel('Equivalent thermal capacitance, c_{th,i} (J/K)');
