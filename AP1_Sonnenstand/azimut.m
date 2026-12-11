function A = azimut(tag, uhrzeit, phi)

% Berechnung des Azimutwinkels der Sonne

% AP1 - Sonnenstand und Tageslänge

% Eingabe:
% tag           - Tag des Jahre [1 bis 365]
% uhrzeit       - Lokale Sonnenzeit [0 bis 24 h]
% phi           - Geografischer Breitengrad [0 bis 360 °]

% Ausgabe: A    - Azimutwinkel [°]

% Winkelkonvention:
% 0° = N, 90° = E, 180° = S, 270° = W


    % Standardstandort: Innsburck

    if nargin < 3
        s = standort();
        phi = s.breitengrad;
    end

    % Deklination berechnen

    delta = deklination(tag);

    % Stundenwinkel berechnen

    omega = stundenwinkel(uhrzeit);

    % Horizontale Komponenten der Sonne

    x = -cosd(delta) .* sind(omega);

    y = cosd(phi) .* sind(delta) - sind(phi) .* cosd(delta) .* cosd(omega);

    % Berechnung des Azimutwinkels

    A = atan2d(x, y);

    % umrechnung auf den Bereich 0 bis 360 °

    A = mod(A, 360);

end

