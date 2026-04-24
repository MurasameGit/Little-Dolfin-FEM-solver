%POCHODNE - FUNKCJA LAGRANGE
function [dFF] = Fun_Lagr_deriv(xnodes, deriv)
% xnodes - węzły
% deriv - stopień pochodnej

  n = length(xnodes);     % liczba punktów
  m = n;   % liczba funkcji bazowych
  dFF = cell(1, n);
  
  % Budujemy macierz A
  A = Vandermond(xnodes);
  %generowanie funkcji bazowych
  for i = 1:n
      b = zeros(m,1);
      b(i) = 1;
      p = A\b;

    for k = 1:deriv
        if n-k < 1
            p = 0;   % pochodna stałej to 0
        else
            dp = zeros(1, n-k);
            for j = 1:n-k
                dp(j) = p(j) * (n - j);     % (n-i) - aktualna potęga
            end
             p = dp;   % przejście do kolejnej pochodnej
        end
   end
      dFF{i} = @(x) polyval(p,x);
  end
end