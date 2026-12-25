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

% Modulausrichungen definieren
neigung = 35;
azimut = 180;

%% Tagesenergie mit Integral
E_integral_trapz = zeros(size(stichtage));

fprintf('\n Tagesenergie mit Integral für 4 Stichtage:\n\n');

for i = 1:length(stichtage)
    E_integral_trapz(i) = tagesenergie(stichtage(i), neigung, azimut);

    assert(E_integral_trapz(i) > 0, ...
        'Fehler: Tagesenergie muss positiv sein');
    assert(isfinite(E_integral_trapz(i)), ...
        'Fehler: Ungültiger Energiewert');

    fprintf('%s: %.6f kWh/m² \n', stichtag_namen{i}, E_integral_trapz(i));

end

fprintf('\nAlle Tagesenergietests bestanden\n\n')

%% Tagesenergie mit trapz

dt = 0.01;
E_trapz = zeros(size(stichtage));

fprintf('\n Tagesenergie mit Integral für 4 Stichtage:\n\n');

for i = 1:length(stichtage)
    E_integral_trapz(i) = tagesenergie_trapz(stichtage(i), neigung, azimut, dt);

    assert(E_integral_trapz(i) > 0, ...
        'Fehler: Tagesenergie muss positiv sein');
    assert(isfinite(E_integral_trapz(i)), ...
        'Fehler: Ungültiger Energiewert');

    fprintf('%s: %.6f kWh/m² \n', stichtag_namen{i}, E_integral_trapz(i));

end

fprintf('\nAlle Tagesenergietests mit trapz bestanden\n\n')


%% Vergleich der beiden Integrationsverfahren

% Referenzenergien der 4 Stichtage
E_ref = zeros(size(stichtage));

for i = 1:length(stichtage)
    E_ref(i) = tagesenergie(stichtage(i), neigung, azimut);

end

% absolute Fehlertoleranz: 0.1% der maximalen Tagesenergie
tol_abs = 0.001 * max(E_ref);

fprintf('Vergleich der beiden Integrationsverfahren:\n\n')
for i = 1:length(stichtage)

    % Referenzwert
    E_integral = tagesenergie(stichtage(i), neigung, azimut);

    % Numerischer Wert
    E_trapz = tagesenergie_trapz(stichtage(i), neigung, azimut, dt);
    
    %Absoluter Fehler
    fehler_abs = abs(E_trapz - E_integral);

    % Relativer Fehler
    fehler_rel = abs(E_trapz - E_integral) / abs(E_integral) * 100;


    fprintf('Tag %d:\n', stichtage(i));    
    fprintf('Absoluter Fehler = %.8f kWh/m²\n', fehler_abs);
    fprintf('Relativer Fehler = %.8f kWh/m²\n\n', fehler_rel);

    % Test
    assert(fehler_abs <= tol_abs, ...
        'Vergleich für Tag %d nicht bestanden', stichtage(i));
end

fprintf(' Beide Integrationsverfahren bestanden\n\n');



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

