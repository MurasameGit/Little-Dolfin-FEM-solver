function [A, b] = uwzglednienie_warunkow_brzegowych(WAR_BRZEGOWE, A, b)

    n = size(A,1);
    alpha = 1e10;   % parametr dla Dirichleta

    % nie dopuszczamy Neumanna na obu brzegach jednoczesnie
    if WAR_BRZEGOWE.lewy.typ == 'N' && WAR_BRZEGOWE.prawy.typ == 'N'
        error('Nie mozna zadac warunku Neumanna na obu brzegach jednoczesnie.');
    end

    %% LEWY BRZEG
    if WAR_BRZEGOWE.lewy.typ == 'D'
        A(1,1) = A(1,1) + alpha;
        b(1)   = b(1)   + alpha * WAR_BRZEGOWE.lewy.val;

    elseif WAR_BRZEGOWE.lewy.typ == 'N'
        b(1) = b(1) + WAR_BRZEGOWE.lewy.val;

    else
        error('Lewy warunek brzegowy musi miec typ ''D'' albo ''N''.');
    end

    %% PRAWY BRZEG
    if WAR_BRZEGOWE.prawy.typ == 'D'
        A(n,n) = A(n,n) + alpha;
        b(n)   = b(n)   + alpha * WAR_BRZEGOWE.prawy.val;

    elseif WAR_BRZEGOWE.prawy.typ == 'N'
        b(n) = b(n) - WAR_BRZEGOWE.prawy.val;

    else
        error('Prawy warunek brzegowy musi miec typ ''D'' albo ''N''.');
    end

end
