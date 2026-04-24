%FUNKCJE LAGRANGEA
function FF = Fun_Lagr(xnodes)
% xnodes – wektor węzłów interpolacji
    N = length(xnodes);
    for i = 1:N
        xi = xnodes(i);
        others = xnodes([1:i-1, i+1:N]);
        denom = prod(xi - others);
        FF{i} = @(x) arrayfun(@(xx) prod(xx - others) / denom, x);
    end
end