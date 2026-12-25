function E_jahr_trapz = jahresertrag_trapz(neigung, azimut_modul, dt)

% Jahresenergie mit trapz berechnen

% Initialisieren der Gesamtenergie über das Jahr
E_jahr_trapz = 0;

% Schleife zur Addierung der Tagesenergien von Tag 1 bis 365
for tag = 1:365
    E_tag = tagesenergie_trapz(tag, neigung, azimut_modul, dt);
    E_jahr_trapz = E_jahr_trapz + E_tag;
end
end