function b = obliczanie_elementow_wektora_prawej_strony(b , nr_glob_wezlow_elem , wspolrzedne_wezlow , lokalne_fun_ksztaltu , f )

    n_fun = length(lokalne_fun_ksztaltu);
    f_lokalny = zeros(n_fun,1);

    % długość elementu i jakobian
    x1 = wspolrzedne_wezlow(1);
    x2 = wspolrzedne_wezlow(end);
    J = abs(x2 - x1)/2;

    % kwadratura Gaussa
    [punkty, wagi]=lgwt(2,-1,1);
    %punkty = [-1/sqrt(3), 1/sqrt(3)];
    %wagi   = [1, 1];
    
    % współrzędne fizyczne punktów Gaussa
    x = (x1+x2)/2 + J*punkty;
    
    % wartości funkcji źródłowej na siatce
    f_vals = f(x);
    
    % macierz funkcji kształtu
    N = zeros(n_fun,length(punkty));
    for i = 1:n_fun
        N(i,:) = lokalne_fun_ksztaltu{i}(punkty);
    end
    
    % wektor lokalny
    f_lokalny = J * N * (wagi .* f_vals);

    % agregacja
    idx = nr_glob_wezlow_elem(1):nr_glob_wezlow_elem(end);
    b(idx) = b(idx) + f_lokalny;

end