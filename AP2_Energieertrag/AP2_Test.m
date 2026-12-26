% Numerik Abschlussprojekt - Photovoltaik
% AP2 - Tages- uind Jahressummen

% Todo: 
% Jahresertrag Dezember relative Abweichung zu groß aufgrund von kurzer Tage


% Testdatei zur Überprüfung der numerischen Berechhnungen

clear;
clc;
close all;


baseDir = fileparts(mfilename('fullpath'));
sonnenstandDir = fullfile(baseDir, '..', 'AP1_Sonnenstand');

if ~isfolder(sonnenstandDir)
    error('Ordner nicht gefunden: %s', sonnenstandDir);
end

addpath(genpath(sonnenstandDir));

% Toleranz definieren
toleranz = 1e-10;

% Zielgenauigkeit der Integration in Prozent
genauigkeit = 0.01; 

%  Stichtage definieren
stichtage = [80, 172, 264, 355];

stichtag_namen = {'21. märz', '21. Juni', '21. September', '21.Dezember'};

% horizontale und vertikale Ausrichtungen definieren.
neigung_horizontal = 0;
neigung_vertikal = 90;
azimut = 180; %feste Ausrichtung nach Süden




%% Tagesenergie mit Integral
E_integral_horizontal = zeros(size(stichtage));
E_integral_vertikal = zeros(size(stichtage));

fprintf('\n Tagesenergie mit Integral für 4 Stichtage:\n\n');

for i = 1:length(stichtage)
    
    % horizontale Ausrichtung
    E_integral_horizontal(i) = tagesenergie(stichtage(i), neigung_horizontal, azimut);
    % vertikale Ausrichtung
    E_integral_vertikal(i) = tagesenergie(stichtage(i), neigung_vertikal, azimut);
    
    % Plausibilitätsprüfung
    assert(E_integral_horizontal(i) > 0 && isfinite(E_integral_horizontal(i)), ...
        'Fehler: ungültige horizontale Tagesenergie mit integral');
    assert(E_integral_vertikal(i) > 0 && isfinite(E_integral_vertikal(i)), ...
        'Fehler: ungültige vertikale Tagesenergie mit integral');

end

% Ergebnistabelle erstellen
ergebnisse_integral = table( ...
    stichtag_namen', ...
    E_integral_horizontal', ...
    E_integral_vertikal', ...
    'VariableNames', { ...
    'Stichtag', ...
    'Horizontal [kWh/m²] ', ...
    'Vertikal [kWh/m²]'});

% Ergebnisse ausgeben
fprintf('\nTagesenergie mit Integral:\n\n');
disp(ergebnisse_integral);




%% Tagesenergie mit trapz

% Integrationsschrittweite
dt = 0.01;

% Speicher reservieren
E_trapz_horizontal = zeros(size(stichtage));
E_trapz_vertikal = zeros(size(stichtage));

% Tagesenergien berechnen
for i = 1:length(stichtage)
    % horizontale Ausrichtung
    E_trapz_horizontal(i) = tagesenergie_trapz(stichtage(i), neigung_horizontal, azimut, dt);
    % vertikale Ausrichtung
    E_trapz_vertikal(i) = tagesenergie_trapz(stichtage(i), neigung_vertikal, azimut, dt);

    % Plausibilitätsprüfung
    assert(E_trapz_horizontal(i) > 0 && isfinite(E_trapz_horizontal(i)), ...
        'Fehler: ungültige horizontale Tagesenergie mit trapz');
    assert(E_trapz_vertikal(i) > 0 && isfinite(E_trapz_vertikal(i)), ...
        'Fehler: ungültige vertikale Tagesenergie mit trapz');
end


% Ergebnistabelle erstellen
Ergebnisse_trapz = table( ...
    stichtag_namen', ...
    E_trapz_horizontal', ...
    E_trapz_vertikal', ...
    'VariableNames', { ...
    'Stichtag', ...
    'Horizontal [kWh/m²]', ...
    'Vertikal [kWh/m²]'});

% Ergebnisse ausgeben
fprintf('\nTagesenergie mit Trapezregel (trapz):\n\n');
disp(Ergebnisse_trapz);

%% Vergleich der beiden Integrationsverfahren

% Modulausrichungen definieren
neigung = 35;
azimut = 180;

% Referenzenergien der 4 Stichtage
E_integral = zeros(size(stichtage));
E_trapz = zeros(size(stichtage));



for i = 1:length(stichtage)

    % Energie mit integral
    E_integral(i) = tagesenergie(stichtage(i), neigung, azimut);

    % Energie mit trapz
    E_trapz(i) = tagesenergie_trapz(stichtage(i), neigung, azimut, dt);
    
    % Absolute Abweichung
    fehler_abs(i) = abs(E_trapz(i) - E_integral(i));

    % Relative Abweichung in Prozentww
    fehler_rel(i) = fehler_abs(i) / abs(E_integral(i)) * 100;

end

% absolute Fehlertoleranz: 0.1% der maximalen Tagesenergie
tol_abs = 0.001 * max(E_integral);

% Automatisierte Überprüfung
assert(all(fehler_abs <= tol_abs), ...
    'Fehler: Absolute Abweichung überschreitet die Toleranz');

% Ergebnistabelle erstellen
Vergleich_Integrationsverfahren = table( ...
    stichtag_namen', ...
    E_integral', ...
    E_trapz', ...
    fehler_abs', ...
    fehler_rel',...
    'VariableNames', { ...
    'Stichtag' ...
    'integral [kWh/m²]', ...
    'Ttbweichung absolut [kWh/m²]', ...
    'Abweichung relativ [%]'});

% Ergebnisse ausgeben
fprintf('\n Vergleich der Integrationsverfahren:\n\n');
disp(Vergleich_Integrationsverfahren);




%% 3. Schrittweitenstudie
fprintf('\nÜberprüfung der Schrittweitenstudie:\n\n')

% Beispiel: Sommertag
ergebnisse = schrittweitenstudie(172, neigung, azimut);

% Überprüfung der Ergebnisse
assert(all(isfinite(ergebnisse.Energie_kWh_m2)), ...
    'Fehler: ungültige Energie');

assert(all(ergebnisse.Fehler_prozent >= 0), ...
    'Fehler: negative Abweichung');

assert(ergebnisse.Fehler_prozent(end) <= genauigkeit, ...
    'Fehler: Schrittweitenstudie erreicht Genauigkeit nicht');

disp('Schrittweitenstudie erfolgreich');





%% Jahresenergie berechnen
fprintf('\nÜberprüfung der Jahresenergie:\n\n')
% Jahresenergie mit Integral
E_jahr = jahresertrag(neigung, azimut);

% Jahresnergie mit trapz
E_jahr_trapz = jahresertrag_trapz(neigung, azimut, dt);

% Relative abweichung trapz - Integral
fehler_jahr = abs(E_jahr_trapz - E_jahr) / abs(E_jahr) .* 100;


% Plausibilitätsprüfungen
assert(E_jahr >= 0, ...
'Fehler: ungültige Jahresenergie');
assert(isfinite(E_jahr), ...
'Fehler: ungültige Jahresenergie');
assert(fehler_jahr <= genauigkeit, ...
'Fehler: Jahresenergie weicht zu stark ab');

% Ausgabe der Ergebnisse
fprintf('\nJahresenergie integral: %.4f kWh/m²\n', E_jahr);
fprintf('Jahresenergie trapz:    %.4f kWh/m²\n', E_jahr_trapz);
fprintf('Relative Abweichung:    %.6f %%\n', fehler_jahr);

fprintf('\nJahresnergietests bestanden');



%% Berechnung und Prüfen feste optimale Ausrichtung
fprintf('\nÜberprüfung und Ausgabe der Optimierung:\n\n')

% Berechnung der optimierten ausrichtung
[neigung_opt, azimut_opt, E_opt] = optimierung_ausrichtung();

% Plausibilitätsprüfungen
assert(neigung_opt >= 0 && neigung_opt <= 90, ...
    'Fehler: ungültige optimierte Neigung');
assert(E_opt > 0, ...
    'Fehler: ungültige optimierte Energie');
assert(isfinite(E_opt), ...
    'Fehler: ungültige optimierte Energie');
    

% Ausgabe der Ergebnisse
fprintf('optimierte Neigung:             %.2f Grad\n', neigung_opt);
fprintf('optimierter Azimut:              %.2f Grad\n', azimut_opt);


%% Vergleich nachfuehrung_einachsig & nachfuehrung_zweiachsig mit horizontaler und optimaler Ausrichtung

% Referenz Neigung, Azimut und daraus resultierender Jahresertrag
neigung_ref = 0;
azimut_ref = 0;
E_ref = jahresertrag(neigung_ref, azimut_ref);

% Schrittweite
dt = 0.1;

% Berechnung der jahreserträge für ein- und zweiachsige Führung
E_jahr_einachsig = nachfuehrung_einachsig(dt);
E_jahr_zweiachsig = nachfuehrung_zweiachsig(dt);


% Plausibilitätsprüfungen
assert(E_jahr_einachsig > 0, ...
    'Fehler: ungültige einachsige Energie');
assert(isfinite(E_jahr_einachsig), ...
    'Fehler: ungültige einachsige Energie');

assert(E_jahr_zweiachsig > 0, ...
    'Fehler: ungültige zweiachsige Energie');
assert(isfinite(E_jahr_zweiachsig), ...
    'Fehler: ungültige zweiachsige Energie');

%Berechnung der Verbesserung von flacher zur optimierten Ausrichtung
verbesserung_opt_ref = (E_opt - E_ref) / E_ref * 100;

%Berechnung der Verbesserung von einachsiger zur flachen und optimierten Ausrichtung
verbesserung_ein_flach = (E_jahr_einachsig - E_ref) / E_ref * 100;
verbesserung_ein_optimiert = (E_jahr_einachsig - E_opt) / E_opt * 100;

%Berechnung der Verbesserung von zweiachsiger zur flachen und optimierten Ausrichtung
verbesserung_zwei_flach = (E_jahr_zweiachsig - E_ref) / E_ref * 100;
verbesserung_zwei_optimiert = (E_jahr_zweiachsig - E_opt) / E_opt * 100;

% Ergebnistabelle
Ausrichtung = {
    'Flach [kWh/m²]';
    'Optimiert [kWh/m²]';
    'Einachsig [kWh/m²]';
    'Zweiachsig [kWh/m²]'
    };

Jahresertrag = [
    E_ref;
    E_opt;
    E_jahr_einachsig;
    E_jahr_zweiachsig
];

Verbesserung_flach = [
    NaN;
    verbesserung_opt_ref;
    verbesserung_ein_flach;
    verbesserung_zwei_flach;
    ];

Verbesserung_optimiert = [
    (E_ref - E_opt) / E_opt * 100;
    NaN;
    verbesserung_ein_optimiert;
    verbesserung_zwei_optimiert;
    ];

Ergebnistabelle = table( ...
    Ausrichtung, ...
    Jahresertrag, ...
    Verbesserung_flach, ...
    Verbesserung_optimiert);

disp(Ergebnistabelle)