function [x_opt, E_opt] = optimierung_ausrichtung()

%Startwerte
x0 = [35, 180];

% Zielfunktion
ziel = @(x) -jahresertrag(x(1), x(2));

% Optimierungseinstellungen
options = optimset('Display', 'iter', 'TolX', 1e-4, 'Tolfun', 1e-4);

% Optimierung durchführen
x_opt = fminsearch(ziel, x0, options);

% Optimalen Jahresertrag berechnen
E_opt = jahresertrag(x_opt(1), x_opt(2));

% Ausgabe Ergebnisse
fprintf('\n Optimale Modulausrichtung: \n');
fprintf('Neigung: %.2f Grad \n');
fprintf('Azimut: %.2f Grad \n', x_opt(2));
fprintf('Jahresertrag: %.2f kWh/m^2 \n', E_opt);

end

