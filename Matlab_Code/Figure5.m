%% Figure 5: Relay placement and power ratio
clear; clc;  addpath('functions');
par = default_params();
Nmc = 5e5;  rng(5);  H = -log(rand(Nmc,4));
xi = [0.01 0.05:0.05:0.95 0.99];  th = [0.5 1 2];
for m = 1:3
    for k = 1:numel(xi)
        p = par;  p.theta = th(m);
        p.OmegaTS = p.C0*(10*xi(k))^(-p.beta);  p.OmegaSR = p.C0*(10*(1-xi(k)))^(-p.beta);
        pv{k} = p;
    end
    Ra{m} = run_case(10,pv,H);  la{m} = sprintf('$\\theta=%.1f$ (sim.)',th(m));
    xf = 0.01:0.001:0.99;  f = zeros(3,numel(xf));
    for k = 1:numel(xf)
        p.OmegaTS = p.C0*(10*xf(k))^(-p.beta);  p.OmegaSR = p.C0*(10*(1-xf(k)))^(-p.beta);
        [f(1,k),f(2,k),f(3,k)] = outage_theory(10,p);
    end
    [~,i] = min(f,[],2);  xopt(m,:) = xf(i);
end
clear pv;  theta = 0.5:0.1:2.5;  Oss = [-30 -20 -10];
for m = 1:3
    for k = 1:numel(theta), p = par; p.OmegaSS = 10^(Oss(m)/10); p.theta = theta(k); pv{k} = p; end
    Rb{m} = run_case(10,pv,H);  lb{m} = sprintf('$\\Omega_{\\rm S,S}=%d$ dB (sim.)',Oss(m));
end
disp('Outage-minimizing positions (rows: theta; columns: primary, secondary, joint)'); disp(xopt);
if ~exist('results','dir'), mkdir('results'); end
save('-v7','results/fig5.mat','xi','Ra','theta','Rb','xopt');
figure('Position',[100 100 520 380]);  plot_op(xi,Ra,la,false);  set(gca,'YScale','log'); ylim([1e-2 1]);
xlabel('Normalized relay position, d_{T,S}/d_{T,R}');
figure('Position',[650 100 520 380]);  plot_op(theta,Rb,lb,false);  xlabel('Power ratio, \theta');
