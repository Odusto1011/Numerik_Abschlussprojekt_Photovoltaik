function delta = deklination(tag)

% Berechnung des Sonnenwinkels zur Erde

% AP1 - Sonnenstand und Tageslänge

% Eingabe: Tag des Jahre (1 = 1. Jänner, 365 = 31. Dezember)

% Ausgabe: delta (Sonnenwinkel zur Erde in Grad)

% Die Funktion soll sowohl einzelne, als auch Vektoren mit mehreren Tagen
% verarbeiten

    % Konstanten

    epsilon = 23.44;    % Neigung der Erdachse [Grad]
    T = 365;            % Tage im Jahr
    d0 = 81;            % Phasenverschiebung [Tage]

    % Näherungsformel
    delta = epsilon .* sind((360 / T) .* (tag - d0));

end

