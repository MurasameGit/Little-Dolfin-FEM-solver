function A = agregacja_macierzy_lokalnej_w_macierzy_globalnej(A , M , nr_glob_wezlow_elem )
    x = nr_glob_wezlow_elem(1):1:nr_glob_wezlow_elem(end);
    A(x , x) = A(x, x) + M;

end