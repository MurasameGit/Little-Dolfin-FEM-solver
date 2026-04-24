% rozwiazanie FEM

% dane
f = @(x) 1 + 0*x;
kfunction = @(x) 0.*x +1;

parametry_geom_i_fiz = definicja_parametrow_geom_i_fiz(0, 1, 40, f, 'D', 0, 'D', 0, 6);

% generowanie siatki
[WEZLY, ELEMENTY, WAR_BRZEGOWE] = definicja_zmiennych_przechowujacych_informacje_o_geometrii(parametry_geom_i_fiz);

%rysuj_geometrie(WEZLY, ELEMENTY, WAR_BRZEGOWE);

% alokacja pamieci
[A, b] = alokacja_pamieci_na_zmienne_globalne(size(WEZLY,1));

n_wezlow = size(WEZLY,1);
n_elem   = size(ELEMENTY,1);

% definicja funkcji ksztaltu
[lokalne_fun_ksztaltu, pochodne_lokalnych_fun_ksztaltu] = definicja_funkcji_ksztaltu(parametry_geom_i_fiz.rzad, "L");

% petla po elementach
for k = 1:n_elem

    [nr_glob_elem, nr_glob_wezlow_elem, wspolrzedne_wezlow, jakobian] = zgromadzenie_informacji_dotyczacych_elementu(k, WEZLY, ELEMENTY);
    
    k = k_globalnie(wspolrzedne_wezlow, kfunction);
    
    % lokalna macierz elementu
    M = obliczenie_lokalnej_macierzy_opisujacej_element( ...
        pochodne_lokalnych_fun_ksztaltu, jakobian, k);

    % agregacja do macierzy globalnej
    A = agregacja_macierzy_lokalnej_w_macierzy_globalnej( ...
        A, M, nr_glob_wezlow_elem);

    % agregacja do wektora prawej strony
    b = obliczanie_elementow_wektora_prawej_strony( ...
        b, nr_glob_wezlow_elem, wspolrzedne_wezlow, ...
        lokalne_fun_ksztaltu, f);
end

% uwzglednienie warunkow brzegowych
[A, b] = uwzglednienie_warunkow_brzegowych(WAR_BRZEGOWE, A, b);

% rozwiazanie ukladu
a = A \ b;

% rysowanie rozwiazania
figure(1);
rysuj_rozwiazanie(WEZLY, ELEMENTY, a, lokalne_fun_ksztaltu);
