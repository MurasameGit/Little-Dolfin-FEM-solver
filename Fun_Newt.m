%FUNKCJE NEWTONA
function FF = Fun_Newt(xnodes)
% xnodes – wektor węzłów interpolacji
    N = length(xnodes);
    FF{1} = @(x) ones(size(x));
    for k = 2:N
        xn = xnodes(1:k-1);
        FF{k} = @(x) arrayfun(@(xx) prod(xx - xn), x);
    end
end