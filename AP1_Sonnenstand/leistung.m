function P = leistung(n, s)

% Berechnung der isealisierten Leistungsdichte

% AP1 - Sonnenstand und Tageslänge

% Eingabe:
% n - Modulnormalvektor
% s - Sonnenvektor

% Ausgabe:
% P - Leistungsdichte [KW/m²]

    % Maximale Leistungsdichte

    P0 = 1;

    % Skalarprodukte berechnen

    skalarprodukt = sum(n .* s, 1);

    % Negative Leistungswerte verhindern

    P = P0 .* max(0, skalarprodukt);

    % Keine Leistung unterhalb des Horizonts

    P(s(3,:) <= 0) = 0;

end

