function [neigung_opt, d_opt, E_max] = optimierung_modulreihen(azimut, L, B, N, neigung0, d0)

% AP4 - Optimierung von Neigung und Reihenabstand

% Eingaben:
% azimut    - Modulausrichtung [Grad]
% L         - Modullänge [m]
% B         - Modulbreite [m]
% N         - Anzahl der Modulreihen
% neigung0  - Startwert der Modulneigung [Grad]
% d0        - Startwert des Reihenabstands [m]

% Ausgaben:
% neigung_opt - Opt Modulneigung [Grad]
% d_opt       - Opt Reihenabstand [m]
% E_max       - Max Jahresertrag pro Grundfläche [KWh/m2]

% Startwerte/Grenzen
x0 = [neigung0, d0];
lb = [0, 1];
ub = [90, 10];

% Zielfunktion
fun = @(x) -jahresenergie_flaeche(x(1), azimut, L, B, x(2), N);

% Nebenbedingung
% Reihenabstand >= horizontale Modulausdehnung
nonlcon = @(x) deal(L*cosd(x(1)) - x(2), []);

% Optimierung
options = optimoptions('fmincon','Display', 'iter', 'Algorithm', 'sqp');

[x_opt, fval] = fmincon(fun, x0, [], [], [], [], lb, ub, nonlcon, options);

% Ergebnisse
neigung_opt = x_opt(1);
d_opt = x_opt(2);
E_max = -fval;

end