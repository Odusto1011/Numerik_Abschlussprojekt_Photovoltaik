function E_jahr = jahresertrag(neigung, azimut_modul)

    % Jahresenergie berechnen

    % Initialisieren der Gesamtenergie über das Jahr
    E_jahr = 0;

    % Schleife zur Addierung der Tagesenergien von Tag 1 bis 365
    for tag = 1:365
        E_tag = tagesenergie(tag, neigung, azimut_modul);
        E_jahr = E_jahr + E_tag;
    end
end