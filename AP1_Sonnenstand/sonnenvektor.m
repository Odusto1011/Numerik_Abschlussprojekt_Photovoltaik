function s = sonnenvektor(tag, uhrzeit)

% Berechnung des Sonnenvektors

% AP1 - Sonnenstand und Tageslänge

% Eingabe:
% tag           - Tag des Jahres (1 bis 365)
% uhrzeit       - Uhrzeit in Stunden (0 bis 24)

% Ausgabe:
% s - Sonnenvektor als Einheitsvektor
% x - Osten
% y - Norden
% z - Oben

    % Höhenwinkel berechnen

    alpha = hoehenwinkel(tag, uhrzeit);

    % Azimutwinkel berechnen

    A = azimut(tag, uhrzeit);

    % Komponenten des Sonnenvektor berechnen

    sx = cosd(alpha) .* sind(A);
    sy = cosd(alpha) .* cosd(A);
    sz = sind(alpha);

    % Sonnenvektor zusammensetzen

    s = [sx(:).'; sy(:).'; sz(:).'];
end