function t_auf = sonnenaufgang(tag)

% Berechnung des Sonnenaufgangs mittels Nullstellensuche

% AP1 - Sonnenstand und Taglänge

% Eingabe: tag - Tag des Jahres (1 bis 365)

% Ausgabe:
% t_auf - Zeitpunkt des Sonnenaufgangs in lokaler Sonnenzeit [h]

    % Drfinition der Höhenwinkelfunktion

    f = @(t) hoehenwinkel(tag, t);

    % Suchintervall für Sonnenaufgang

    a = 0;
    b = 12;

    % Numerische Nullstellensuche

    t_auf = fzero(f , [a, b]);
end