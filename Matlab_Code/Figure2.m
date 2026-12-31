%% Figure 2: OP versus average SNR for two RSI levels
clear; clc;  addpath('functions');
par = default_params();
Nmc = 5e5;  rng(2);  H = -log(rand(Nmc,4));
SNR = -5:1:20;  PS = 10.^(SNR/10);  Oss = [-30 -10];
for m = 1:2
    p = par;  p.OmegaSS = 10^(Oss(m)/10);
    R{m} = run_case(PS,{p},H);
    lab{m} = sprintf('$\\Omega_{\\rm S,S}=%d$ dB (sim.)',Oss(m));
end
Ptr = 10*log10(min(par.EmS,par.EmT/par.theta)/par.Td);
if ~exist('results','dir'), mkdir('results'); end
save('-v7','results/fig2.mat','SNR','R','Ptr');
figure('Position',[100 100 520 380]);  plot_op(SNR,R,lab,true);
plot([Ptr Ptr],[0 1],'k:','HandleVisibility','off');  xlabel('Average SNR (dB)');
