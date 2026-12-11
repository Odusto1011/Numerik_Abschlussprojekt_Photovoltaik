function t_tag = tageslaenge(tag)

% Berechnung der Tageslänge

% AP1 - Sonnenstand und Tageslänge

% Eingabe: tag - Tag des Jahres (1 bis 365)

% Ausgabe: t_tag - Taglänge [h]

    % Sonnenaufgang berechnen

    t_auf = sonnenaufgang(tag);

    % Sonnenuntergang berechnen

    t_unter = sonnenuntergang(tag);

    % Taglänge berechnen

    t_tag = t_unter - t_auf;
end