function [ lokalne_fun_ksztaltu , pochodne_lokalnych_fun_ksztaltu ] = definicja_funkcji_ksztaltu(rzad, typ_bazy)

    % rzad - rząd elementu (liczba węzłów na element)
    % lokalne węzły w układzie odniesienia <-1,1>
    xnodes = linspace(-1,1,rzad+1);
    
    if typ_bazy == "L"
        % uchwyty do funkcji 
        lokalne_fun_ksztaltu = Fun_Lagr(xnodes);
        % uchwyty do pierwszych pochodnych
        pochodne_lokalnych_fun_ksztaltu = Fun_Lagr_deriv(xnodes,1);
    end

    if typ_bazy == "P"
        lokalne_fun_ksztaltu = Fun_pot(rzad+1);
        pochodne_lokalnych_fun_ksztaltu = Fun_pot_deriv(rzad+1,1);
    end  
    
     if typ_bazy == "N"
        lokalne_fun_ksztaltu = Fun_Newt(rzad+1);
        pochodne_lokalnych_fun_ksztaltu = Fun_Newt_deriv(rzad+1,1);
    end  
    
end