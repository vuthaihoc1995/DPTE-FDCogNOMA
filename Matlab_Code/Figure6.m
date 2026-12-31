%% Figure 6: OP versus average SNR for different deadlines
clear; clc;  addpath('functions');
par = default_params();
Nmc = 5e5;  rng(6);  H = -log(rand(Nmc,4));
SNR = -5:1:20;  PS = 10.^(SNR/10);  Td = [0.75 1 2]*1e-3;
for m = 1:3
    p = par;  p.Td = Td(m);  R{m} = run_case(PS,{p},H);
    lab{m} = sprintf('$T_d=%.2f$ ms (sim.)',Td(m)*1e3);
    Ptr(m) = 10*log10(min(p.EmS,p.EmT/p.theta)/p.Td);
end
if ~exist('results','dir'), mkdir('results'); end
save('-v7','results/fig6.mat','SNR','R','Ptr');
figure('Position',[100 100 520 380]);  plot_op(SNR,R,lab,true);  xlabel('Average SNR (dB)');
