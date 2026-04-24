%Interpolacja
function yy = interpolate(a, F, xx)
% a  – wektor współczynników
% F  – komórka z funkcjami bazowymi: {phi_1, phi_2, ..., phi_n}
% xx – wektor punktów, w których liczymy wartość funkcji u(x)
    yy = zeros(size(xx));
    for ii = 1:length(F)
        yy = yy + a(ii) * F{ii}(xx);
    end
end