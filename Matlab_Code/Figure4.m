%% Figure 4: OP versus the NOMA power-allocation coefficient
clear; clc;  addpath('functions');
par = default_params();
Nmc = 5e5;  rng(4);  H = -log(rand(Nmc,4));
rho = [0.51 0.55:0.025:0.975 0.99];  Oss = [-30 -10];
for m = 1:2
    for k = 1:numel(rho), p = par; p.OmegaSS = 10^(Oss(m)/10); p.rho = rho(k); pv{k} = p; end
    R{m} = run_case(10,pv,H);
    lab{m} = sprintf('$\\Omega_{\\rm S,S}=%d$ dB (sim.)',Oss(m));
end
if ~exist('results','dir'), mkdir('results'); end
save('-v7','results/fig4.mat','rho','R');
figure('Position',[100 100 520 380]);  plot_op(rho,R,lab,false);
xlabel('NOMA power-allocation coefficient, \rho');
