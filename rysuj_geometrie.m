function rysuj_geometrie(WEZLY, ELEMENTY, WAR_BRZEGOWE)

figure;
hold on;

% rysowanie elementow
for i = 1:size(ELEMENTY,1)
    x1 = WEZLY(ELEMENTY(i,1));
    x2 = WEZLY(ELEMENTY(i,end));
    plot([x1 x2], [0 0], 'b-');
end

% rysowanie wezlow
plot(WEZLY, zeros(size(WEZLY)), 'ko', 'MarkerFaceColor', 'k');

% numeracja wezlow
for i = 1:length(WEZLY)
    text(WEZLY(i), 0.03, num2str(i), 'HorizontalAlignment', 'center');
end

%% lewy brzeg
if WAR_BRZEGOWE.lewy.typ == 'D'
    plot(WEZLY(1), 0, 's', 'MarkerSize', 8, ...
        'MarkerFaceColor', 'r', 'MarkerEdgeColor', 'r');
    text(WEZLY(1), 0.07, 'D', 'Color', 'r', 'HorizontalAlignment', 'center');

elseif WAR_BRZEGOWE.lewy.typ == 'N'
    plot(WEZLY(1), 0, 's', 'MarkerSize', 8, ...
        'MarkerFaceColor', 'g', 'MarkerEdgeColor', 'g');
    text(WEZLY(1), 0.07, 'N', 'Color', 'g', 'HorizontalAlignment', 'center');
end

%% prawy brzeg
if WAR_BRZEGOWE.prawy.typ == 'D'
    plot(WEZLY(end), 0, 's', 'MarkerSize', 8, ...
        'MarkerFaceColor', 'r', 'MarkerEdgeColor', 'r');
    text(WEZLY(end), 0.07, 'D', 'Color', 'r', 'HorizontalAlignment', 'center');

elseif WAR_BRZEGOWE.prawy.typ == 'N'
    plot(WEZLY(end), 0, 's', 'MarkerSize', 8, ...
        'MarkerFaceColor', 'g', 'MarkerEdgeColor', 'g');
    text(WEZLY(end), 0.07, 'N', 'Color', 'g', 'HorizontalAlignment', 'center');
end

axis equal;
grid on;
hold off;

end