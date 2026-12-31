%% Figure 8: Impact of RF-chain efficiency
clear; clc;  addpath('functions');
par = default_params();
Nmc = 5e5;  rng(8);  H = -log(rand(Nmc,4));
eta = [0.01 0.025:0.025:0.975 0.99];  Eav = [20 30 40]*1e-3;
for m = 1:3
    for k = 1:numel(eta), p = par; p.eta = eta(k); p.Eav = Eav(m); pv{k} = set_budget(p); end
    R{m} = run_case(10,pv,H);  lab{m} = sprintf('$E_{\\rm av}=%d$ mJ (sim.)',Eav(m)*1e3);
end
if ~exist('results','dir'), mkdir('results'); end
save('-v7','results/fig8.mat','eta','R');
figure('Position',[100 100 520 380]);  plot_op(eta,R,lab,false);  xlabel('RF-chain efficiency, \eta_i');
