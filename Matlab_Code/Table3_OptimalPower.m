%% Table III: transition power and exact joint-OP minimizer
clear; clc;  addpath('functions');
d = default_params();
name = {'default','RSI -30 dB','RSI -10 dB','Td 0.75 ms','Td 2 ms','rho 0.65','rho 0.85','LT 500, LS 1500','LT 1500, LS 500','LT = LS = 300','EmT 5 mJ','theta 2'};
f = {'OmegaSS',1;'OmegaSS',1e-3;'OmegaSS',1e-1;'Td',0.75e-3;'Td',2e-3;'rho',0.65;'rho',0.85};
for k = 1:12
    p = d;
    if k>1 && k<=7, p.(f{k,1}) = f{k,2}; end
    if k==8, p.LT = 500; p.LS = 1500; elseif k==9, p.LT = 1500; p.LS = 500; elseif k==10, p.LT = 300; p.LS = 300;
    elseif k==11, p.EmT = 5e-3; elseif k==12, p.theta = 2; end
    Eeq = min(p.EmS,p.EmT/p.theta);  Ptr = Eeq/p.Td;
    z = fzero(@(z) z./(1-exp(-z))-2,[1 2]);
    Pub = max(p.EmS/p.Td,z/log(2)*p.B*Eeq/p.LT);           % Theorem 1
    Pce = p.B*p.EmS/p.LS*log2(1/(1-p.rho));                % SINR ceiling
    J = @(q) joint_op(q,p);  [Po,v] = best_power(J,Ptr);
    fprintf('%-18s Ptr %6.2f  P* %6.2f  ub %6.2f ceil %6.2f dB | OP: Ptr/2 %.4f  Ptr %.4f  2Ptr %.4f  P* %.4f\n',name{k}, ...
        10*log10(Ptr),10*log10(Po),10*log10(Pub),10*log10(Pce),J(Ptr/2),J(Ptr),J(2*Ptr),v);
end
