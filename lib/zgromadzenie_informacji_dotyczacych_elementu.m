function [ nr_glob_elem , nr_glob_wezlow_elem , wspolrzedne_wezlow , jakobian ] = zgromadzenie_informacji_dotyczacych_elementu(k , WEZLY , ELEMENTY )

    nr_glob_elem = k;
    
    % globalne numery węzłów elementu
    nr_glob_wezlow_elem = ELEMENTY(k,:);
    
    % współrzędne fizyczne
    wspolrzedne_wezlow = WEZLY(nr_glob_wezlow_elem);
    
    x1 = wspolrzedne_wezlow(1);
    x2 = wspolrzedne_wezlow(end);
    
    h = x2 - x1;
    
    % Jakobian przekształcenia <a,b> -> <-1,1>
    jakobian = abs(h/2);

end