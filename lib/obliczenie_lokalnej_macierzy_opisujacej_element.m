function M = obliczenie_lokalnej_macierzy_opisujacej_element(pochodne_lokalnych_fun_ksztaltu, jakobian, k )
    n_fun = length(pochodne_lokalnych_fun_ksztaltu);
    M = zeros(n_fun);

    % 30-punktowa kwadratura Gaussa
    [punkty, wagi]=lgwt(30,-1,1);
    
    %punkty = [-1/sqrt(3), 1/sqrt(3)];
    %wagi   = [1, 1];

    %zamiast pętli mnożenie wektorów
    D = zeros(n_fun,length(punkty));
    for i = 1:n_fun
        D(i,:) = pochodne_lokalnych_fun_ksztaltu{i}(punkty);
    end
    
    B = D / jakobian;
    
    % składanie macierzy
    M = jakobian * k.* (B .* wagi.') * B.';

end