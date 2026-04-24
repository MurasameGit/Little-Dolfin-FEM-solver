function H = obliczenie_lokalnej_macierzy_helmholtza( lokalne_fun_ksztaltu, wspolrzedne_wezlow, beta)
    n_fun = length(lokalne_fun_ksztaltu);
    H = zeros(n_fun);

    x1 = wspolrzedne_wezlow(1);
    x2 = wspolrzedne_wezlow(end);

    % jakobian przeksztalcenia
    J = abs(x2 - x1)/2;

    % kwadratura Gaussa
    [punkty, wagi] = lgwt(30, -1, 1);

    % wspolrzedne fizyczne punktow calkowania
    x = (x1 + x2)/2 + J * punkty;

    % wartosci wspolczynnika beta w punktach calkowania
    beta_vals = beta(x);

    % macierz funkcji ksztaltu
    N = zeros(n_fun, length(punkty));
    for i = 1:n_fun
        N(i,:) = lokalne_fun_ksztaltu{i}(punkty);
    end

    % skladanie macierzy lokalnej
    H = J * (N .* (wagi.' .* beta_vals.')) * N.';

end