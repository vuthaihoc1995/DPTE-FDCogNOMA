function f = func_f(a,b,nu)
% Function f(a,b,nu) of Lemma 2, finite sum in Eq. (19) with K = 61 terms.
% For nu = 0, f(a,b,0) is the bivariate H-function H(a,b) in Eq. (18).
K = 61;
delta = 8/(K-1);
f = 0;
for k = 1:K
    sk = -4+(k-1)*delta;
    uk = exp(sk-exp(-sk));
    wk = delta*uk*(1+exp(-sk))*exp(-uk);
    f  = f+wk*(uk+nu)*exp(-a/(uk+nu))/(1+b*(uk+nu));
end
f = exp(-nu)*f;
end
