

function [k] = k_globalnie(wspolrzedne_wezlow, lambda)
    %lambda - funkcja opisująca współczynnika przewodności. Dla problemu jednorodnego @(punkty) 0.*punkty + 1
    punkty = linspace(wspolrzedne_wezlow(1), wspolrzedne_wezlow(end), size(wspolrzedne_wezlow,2));
    
    k = lambda(punkty);
end