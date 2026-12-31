function en_gr_jahr = jahresenergie_flaeche(neigung, azimut, L, B, d, N)

% Eingaben:
% azimut    - Modulausrichtung [Grad]
% L         - Modullänge [m]
% B         - Modulbreite [m]
% N         - Anzahl der Modulreihen
% neigung  - Modulneigung [Grad]
% d        - Reihenabstands [m]
% Ausgabe: en_gr_jahr  -Jahresenergie pro Grundfläche [KWh/m2]

en_gr_jahr = 0;

for tag = 1:365
    en_gr_jahr = en_gr_jahr + energie_pro_flaeche(tag, neigung, azimut, L, B, d, N);
end

end