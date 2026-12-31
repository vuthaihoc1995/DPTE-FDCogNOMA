%% Figure 10: Unequal packet sizes and the SIC decoding condition
clear; clc;  addpath('functions');
par = default_params();
Nmc = 5e5;  rng(10);  H = -log(rand(Nmc,4));
LS = 200:100:1900;  LT = [500 1000];
for m = 1:2
    for k = 1:numel(LS), p = par; p.LT = LT(m); p.LS = LS(k); pv{k} = p; end
    R{m} = run_case(10,pv,H);  lab{m} = sprintf('$L_{\\rm T}=%d$ bits (sim.)',LT(m));
    for k = 1:numel(LS), [I(m,k),~,IJ(m,k)] = outage_theory(10,pv{k},false); end
    Th = 2^(LT(m)/(par.B*par.Td))-1;               % 10 dB lies below the transition power
    LSc(m) = par.B*par.Td*log2(1+par.rho*Th/((1-par.rho)*(1+Th)));
end
if ~exist('results','dir'), mkdir('results'); end
save('-v7','results/fig10.mat','LS','R','I','IJ','LSc');
figure('Position',[100 100 520 380]);  plot_op(LS,R,lab,false);
plot(LS,I(1,:),'k:',LS,I(2,:),'k:','HandleVisibility','off');            % ideal SIC
for m = 1:2, plot(LSc(m)*[1 1],[0 1],'k--','HandleVisibility','off'); end   % SIC condition, Eq. (25)
xlim([200 1900]);  xlabel('Secondary packet size, L_S (bits)');
