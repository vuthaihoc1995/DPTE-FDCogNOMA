function R = run_case(PSv,parv,H)
% Exact (rows 1-3), simulated (4-6), and approximate (7-9) OPs of the
% primary, secondary, and joint transmissions for matched lists of cases.
n = max(numel(PSv),numel(parv));  R = zeros(9,n);
for k = 1:n
    PS = PSv(min(k,numel(PSv)));  par = parv{min(k,numel(parv))};
    [R(1,k),R(2,k),R(3,k)] = outage_theory(PS,par);
    [R(4,k),R(5,k),R(6,k)] = outage_sim(PS,par,H);
    [R(7,k),R(8,k),R(9,k)] = outage_approx(PS,par);
end
end
