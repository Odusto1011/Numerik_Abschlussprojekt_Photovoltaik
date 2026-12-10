function omega = stundenwinkel(uhrzeit)

% Berechnung des Stundenwinkels der Sonne

% AP1 - Sonnenstand und Tageslänge

% Eingabe -> Tageszeit von 0 bis 24 in Dezimalstunden

% Ausgabe -> Omega (Stundenwinkel [°])

% Die Funktion soll sowohl einzelne Werte, als auch Vektoren mit mehreren
% Uhrzeiten verarbeiten

    % Konstanten
    T = 24;          % Stunden pro Tag [h]
    t0 = 12;         % Sonnenhochpunkt [h]
    U = 360;            % Erdrotation pro tag [°]

    omega = (U / T) .* (uhrzeit - t0);

end

