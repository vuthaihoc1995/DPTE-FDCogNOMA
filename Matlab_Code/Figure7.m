%% Figure 7: OP over the deadline and energy-budget plane (analysis)
clear; clc;  addpath('functions');
par = default_params();
Td = linspace(0.4,2.5,85);  Em = logspace(log10(1.5),log10(30),90);  M = zeros(90,85,3);
for r = 1:90
    for c = 1:85
        p = par;  p.Td = Td(c)*1e-3;  p.EmS = Em(r)*1e-3;  p.EmT = p.EmS;
        [M(r,c,1),M(r,c,2),M(r,c,3)] = outage_theory(10,p);
    end
end
Ptr = 10*log10(bsxfun(@rdivide,Em',Td));
if ~exist('results','dir'), mkdir('results'); end
save('-v7','results/fig7.mat','Td','Em','M','Ptr');
nm = {'Primary','Secondary','Joint'};
for q = 1:3
    figure;  pcolor(Td,Em,M(:,:,q));  shading flat;  set(gca,'YScale','log');
    clim([0.2 1]);  colormap(flipud(colormap));  colorbar;  hold on;
    [C,h] = contour(Td,Em,Ptr,[0 5 10 15],'k');  clabel(C,h);  title(nm{q});
    xlabel('Deadline, T_d (ms)');  ylabel('Effective energy budget, E_m (mJ)');
end
