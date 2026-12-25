function [neigung_opt, azimut_opt, E_opt] = optimierung_ausrichtung()

% Schrittweite während der Optimierung
dt_optimierung = 0.25; 

%Startwerte
startwerte = [
    35, 180;    % Süden, mittlere Neigung
    20, 180;    % Süden, flach
    50, 180;    % Süden, steil
    70, 180;    % Süden, sehr steil
    35, 90;     % Osten
    35, 270;    % Westen
    10, 0;      % Norden, flach
    ];


% Optimierungseinstellungen
options = optimset('Display', 'iter', 'MaxIter', 500, 'MaxFunEvals', 1500, 'TolX', 1e-3, 'TolFun', 1e-5);

% Zielfunktion mit Begrenzung auf 0 bis 90 Grad
ziel = @(x) -jahresertrag_trapz(min(max(x(1), 0), 90), mod(x(2), 360), dt_optimierung);


% Initialisierung der optimisierten Werte
E_min = Inf;
x_opt = [];

% Optimierung durchführen
for i = 1:size(startwerte, 1)
    fprintf('Optimierung mit Startwert [%g, %g]\n', startwerte(i, 1), startwerte(i, 2));
    
    [x, E] = fminsearch(ziel, startwerte(i,:), options);
    
    % Nur Lösungen innerhalb des zulässigen Neigungsbereichs übernehmen
    if x(1) > 0 && x(1) <= 90 && isfinite(E) && E < E_min
    E_min = E;
    x_opt= x;
    end
end

if isempty(x_opt)
    error('Kein gültiges Optimierungsergebnis gefunden.');
end

neigung_opt = x_opt(1);
azimut_opt = mod(x_opt(2), 360);

E_opt = jahresertrag(neigung_opt, azimut_opt);

end

