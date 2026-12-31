function sch = modulverschattung(s, L, neigung, d, N)
%Eingabeüberprüfung
if any([L, d] <= 0)
    error('Modullänge und Reihenabstand müssen positiv sein.');
end

% Eingaben:
% s         - Sonnenvektor
% L         - Modullänge [m]
% neigung   - Modulneigung [Grad]
% d         - Reihenabstand [m]
% N         - Anzahl Modulreihen
% Ausgabe: sch - verschateter Anteil des moduls [%]


% Modulhöhe
H = L * sind(neigung);

% Sonne unter Horizont oder nördlich der Module
if s(3) <= 0 || s(2) >= 0
    sch = 0;
    return
end

% Schattenrichtung nach Norden
k = -s(2) / s(3);


% Verschattete Länge auf dem hinteren Modul
L_schatten = (L*cosd(neigung) + H*k - d) / (cosd(neigung) + k*sind(neigung));

% Begrenzung auf die Modullänge
L_schatten = max(0, min(L, L_schatten));

% Verschatteter Anteil
sch = L_schatten / L;

end