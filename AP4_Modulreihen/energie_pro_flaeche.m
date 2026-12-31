function en_gr = energie_pro_flaeche( tag, neigung, azimut, L, B, d, N)
%Eingabeüberprüfung
if ~isscalar(N) || ~isnumeric(N) || ~isreal(N) || ~isfinite(N) || N < 1 || mod(N, 1) ~= 0
    error('Die Anzahl der Modulreihen muss eine positive Ganzzahl sein (N >= 1).');
end

if ~isscalar(B) || ~isnumeric(B) || ~isreal(B) || ~isfinite(B) || B < 0
    error('Die Breite der Modulreihen muss eine positive Zahl sein (B >= 0).');
end

% Eingaben:
% azimut    - Modulausrichtung [Grad]
% L         - Modullänge [m]
% B         - Modulbreite [m]
% N         - Anzahl der Modulreihen
% neigung  - Modulneigung [Grad]
% d        - Reihenabstands [m]

%Ausgabe: en_gr - energieertrag pro fläche an einem tag [KWh/m2]

% Modulnormalenvektor
n = normalenvektor(neigung, azimut);

% Leistungsdichte [kW/m^2]
P = @(t) arrayfun(@(ti) leistung(n, sonnenvektor(tag, ti)), t);

% Verschattungsanteil [0 bis 1]
f = @(t) arrayfun(@(ti) modulverschattung(sonnenvektor(tag, ti), L, neigung, d), t);

% Modulfläche [m^2]
A_modul = L * B;

% Gesamtleistung aller Modulreihen [kW]
P_gesamt = @(t) A_modul .* P(t) .* (N - (N-1).*f(t));

%P_gesamt = @(t) arrayfun(@(ti) leistung(n, sonnenvektor(tag, ti)) * A_modul * sum(1 - modulverschattung( sonnenvektor(tag, ti), L, neigung, d, N)), t);

% Tagesenergie [kWh]
E_gesamt = integral(P_gesamt, 0, 24);

% Grundfläche [m^2]
A_grund = ((N-1)*d + L*cosd(neigung)) * B;

% Energieertrag pro Grundfläche [kWh/m^2]
en_gr = E_gesamt / A_grund;

end