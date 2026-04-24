function parametry_geom_i_fiz = definicja_parametrow_geom_i_fiz(c, d, n, f, l_type, l_val, r_type, r_val, rzad)

parametry_geom_i_fiz.c = c; %Początek przedziału
parametry_geom_i_fiz.d = d; %Koniec przedziału

parametry_geom_i_fiz.n = n; %liczba elementów

parametry_geom_i_fiz.f = f; %funckja prawej strony

parametry_geom_i_fiz.l_type = l_type; %wartość w lewym warunku brzegowym
parametry_geom_i_fiz.l_val  = l_val;  %wartość w prawym warunku brzegowym

parametry_geom_i_fiz.r_type = r_type; %typ prawego warunku brzegowego
parametry_geom_i_fiz.r_val  = r_val; %typ lewego warunku brzegowego
parametry_geom_i_fiz.rzad  = rzad; %rząd elementów

end