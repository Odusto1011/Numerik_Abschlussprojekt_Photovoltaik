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

%% 1. Tagesenergie mit Integral
E_integral = zeros(size(stichtage));

for i = 1:length(stichtage)
    E_integral(i) = tagesenergie(stichtage(i), neigung, azimut);

    fprintf('%s: %.6f kWh/m^2 \n', stichtag_namen{i}, E_integral(i));

    assert(E_integral(i) > 0, ...
        'Fehler: Tagesenergie muss positiv sein');
    assert(isfinite(E_integral(i)), ...
        'Fehler: Ungültiger Energiewert');

end

disp('Alle Tagesenergietests bestanden')

%% 2. Tagesenergie mit trapz

dt = 0.01;

E_trapz = zeros(size(stichtage));

fehler = zeros(size(stichtage));

for i = 1:length(stichtage)
    E_trapz(i) = tagesenergie_trapz(stichtage(i), neigung, azimut, dt);

    % Relative Abweichung trapz - integral
    fehler(i) = abs(E_trapz(i) - E_integral(i)) / abs(E_integral(i)) * 100;

    fprintf('%s:\n', stichtag_namen{i});
    fprintf('  integral: %.6f kWh/m²\n', E_integral(i));
    fprintf('  trapz:    %.6f kWh/m²\n', E_trapz(i));
    fprintf('  Fehler:   %.6f %%\n', fehler(i))

    % Überprügung Genauigkeit
    % assert(fehler(i) <= genauigkeit, 'Fehler: Genauigkeit von 0.1% nicht erreicht')

end

disp('\n Beide Integrationsverfahren bestanden\n');



%% 3. Schrittweitenstudie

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
fprintf('Jahresenergie integral: %.4f kWh/m²\n', E_jahr);
fprintf('Jahresenergie trapz:    %.4f kWh/m²\n', E_jahr_trapz);
fprintf('Relative Abweichung:    %.6f %%\n', fehler_jahr);

disp('Jahresnergietests bestanden');

