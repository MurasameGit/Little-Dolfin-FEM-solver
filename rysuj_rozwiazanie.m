function rysuj_rozwiazanie(WEZLY, ELEMENTY, u,  lokalne_fun_ksztaltu)

n_elem = size(ELEMENTY,1);
n_fun  = length(lokalne_fun_ksztaltu);

X_plot = [];
U_plot = [];

for k = 1:n_elem
    nr_glob_wezlow_elem = ELEMENTY(k,:);
    wspolrzedne_wezlow  = WEZLY(nr_glob_wezlow_elem);
    
    x = nr_glob_wezlow_elem(1):1:nr_glob_wezlow_elem(end);
    u_elem              = u(x);
    
    x1 = wspolrzedne_wezlow(1);
    x2 = wspolrzedne_wezlow(end);
    J  = (x2 - x1)/2;
    
    % punkty lokalne do rysowania (gęstsze niż Gauss)
    ksi_plot = linspace(-1,1,10);
    
    for s = 1:length(ksi_plot)
        
        ksi = ksi_plot(s);
        
        % przekształcenie do x fizycznego
        x = (x1 + x2)/2 + J*ksi;
        
        % rekonstrukcja rozwiązania
        uh = 0;
        for i = 1:n_fun
            N_i = lokalne_fun_ksztaltu{i}(ksi);
            uh = uh + u_elem(i)*N_i;
        end
        
        X_plot = [X_plot ; x];
        U_plot = [U_plot ; uh];
        
    end
end
[X_plot, ~, idx] = unique(X_plot);
U_plot = accumarray(idx, U_plot, [], @mean);
plot(X_plot , U_plot)
xlabel('x')
ylabel('u_h(x)')
grid on
axis auto; drawnow;
end