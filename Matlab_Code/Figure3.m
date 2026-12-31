%% Figure 3: Impact of RSI and relative error of the approximation
clear; clc;  addpath('functions');
par = default_params();
Nmc = 5e5;  rng(3);  H = -log(rand(Nmc,4));
Oss = -45:5:-5;  SNR = [7.5 12.5];
for k = 1:numel(Oss), p = par; p.OmegaSS = 10^(Oss(k)/10); pv{k} = p; end
for m = 1:2
    R{m} = run_case(10^(SNR(m)/10),pv,H);
    lab{m} = sprintf('SNR = %.1f dB (sim.)',SNR(m));
    Err{m} = 100*abs(R{m}(1:3,:)-R{m}(7:9,:))./R{m}(1:3,:);
end
if ~exist('results','dir'), mkdir('results'); end
save('-v7','results/fig3.mat','Oss','R','Err');
figure('Position',[100 100 520 380]);  plot_op(Oss,R,lab,true);
xlabel('Residual self-interference, \Omega_{S,S} (dB)');
xlim([-45 -5]);
figure('Position',[650 100 520 380]);  hold on; box on; grid on;
for m = 1:2, plot(Oss,Err{m}(1,:),'-o',Oss,Err{m}(2,:),'--s',Oss,Err{m}(3,:),'-.^'); end
xlabel('Residual self-interference, \Omega_{S,S} (dB)'); xlim([-45 -5]);  ylabel('Relative approximation error (%)');
legend('Primary, 7.5 dB','Secondary, 7.5 dB','Joint, 7.5 dB','Primary, 12.5 dB','Secondary, 12.5 dB','Joint, 12.5 dB','Location','best');
