function n = normalenvektor(neigung, azimut_modul)

% Berechnung des Modulnormalenvektors

% AP1 - Sonnenstand und Tageslänge

% Eingabe:
% neigung           - Neigung des Moduls [°]
% azimut_modul      - Azimut des Moduls [°]

% Ausgabe:
% n - Modulnormalenvektor als Einheitsvektor
% x - Osten
% y - Norden
% z - Oben

    % Komponenten des Normalvektors berechnen

    nx = sind(neigung) .* sind(azimut_modul);

    ny = sind(neigung) .* cosd(azimut_modul);

    nz = cosd(neigung) + zeros(size(nx));

    % Normalvektor zusammensetzen

    n = [nx(:).'; ny(:).'; nz(:).'];
end

