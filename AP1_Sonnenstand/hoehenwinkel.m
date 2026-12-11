function alpha = hoehenwinkel(tag, uhrzeit)

% Berechnung des Höhenwinkels der Sonne

% AP1 - Sonnenstand und Tageslänge

% % Eingabe: Tag des Jahres (1 bis 365) und Uhrzeit (0 bis 24h)

% Ausgabe: alpha - Höhenwinkel der Sonne [°]

% Die Funktion soll einzelne Werte als auch Vektoren verarbeiten

    % Standortparameter

    s = standort();
    phi = s.breitengrad;

    % Deklination berechnen

    delta = deklination(tag);

    % Stundenwinkel berechnen

    omega = stundenwinkel(uhrzeit);

    % Berechnung des Höhenwinkels

    alpha = asind(sind(phi) .* sind(delta) + ...
        cosd(phi) .* cosd(delta) .* cosd(omega));
end

