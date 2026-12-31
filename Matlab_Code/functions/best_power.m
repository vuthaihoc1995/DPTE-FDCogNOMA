function [Popt,Pout] = best_power(fun,Ptr)
% Global minimizer of an OP over the power: dense grid, then local refinement.
g = Ptr*10.^linspace(-1.5,1,501);  v = arrayfun(fun,g);
[Pout,i] = min(v);  lo = g(max(i-1,1));  hi = g(min(i+1,501));  Popt = g(i);
[q,vq] = fminbnd(fun,lo,hi,optimset('TolX',1e-9*Ptr));
if vq < Pout, Popt = q; Pout = vq; end
if fun(Ptr) <= Pout, Popt = Ptr; Pout = fun(Ptr); end
end
