function [A] = Vandermond(xnodes)
% xnodes – wektor węzłów
n = length(xnodes);
A = zeros(n, n);
    % Wypełnianie macierzy Vandermonde'a
    for i = 1:n
      for j = 1:n
          A(i, j) = xnodes(i)^(n-j);
      end
    end
end