function [WEZLY, ELEMENTY, WAR_BRZEGOWE] = definicja_zmiennych_przechowujacych_informacje_o_geometrii(parametry_geom_i_fiz)

c = parametry_geom_i_fiz.c;
d = parametry_geom_i_fiz.d;
n = parametry_geom_i_fiz.n;
rzad = parametry_geom_i_fiz.rzad;

% losowe n punktów w przedziale [c, d]
%random_points = c + (d - c) * rand(1, n-2);

% sortowanie
%random_points_sorted = sort(random_points);

%disp(random_points)
%disp(random_points_sorted)
%WEZLY = [c, random_points_sorted, d]'

Nel  = n;        % n = liczba elementów, nie węzłów

Nw = Nel * rzad + 1;

WEZLY = linspace(c, d, Nw)';

ELEMENTY = zeros(Nel, rzad+1);

for e = 1:Nel
    start = (e-1)*rzad + 1;
    ELEMENTY(e,:) = start : start + rzad;
end



%WEZLY = linspace(c, d, n*rzad+1)';

%ELEMENTY = zeros(n, 2);
%for i = 1:n
%    ELEMENTY(i,1) = i;
%    ELEMENTY(i,2) = i+1 ;
%end

WAR_BRZEGOWE.lewy.typ  = parametry_geom_i_fiz.l_type;
WAR_BRZEGOWE.lewy.val  = parametry_geom_i_fiz.l_val;

WAR_BRZEGOWE.prawy.typ = parametry_geom_i_fiz.r_type;
WAR_BRZEGOWE.prawy.val = parametry_geom_i_fiz.r_val;

end