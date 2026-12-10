% Numerik Abschlussprojekt - Photovoltaik
% AP1 - Sonnenstand und Tageslänge
% Berechnung und Überprüfung der Deklination

clear;
clc;
close all;

% 1. Berechnung der Deklination

% Alle Tage des Jahres
Tage = 1:365;

% Berechnung der Deklination
delta = deklination(Tage);

% 2. Berechnung an ausgewählten Stichtagen

Stichtage = [80, 160, 240, 320];

delta_Stichtage = deklination(Stichtage);

% Ausgabe 
fprintf('Sonnendeklination an den Stichtagen:\n');
fprintf('21. März:     %8.4f Grad\n', delta_Stichtage(1));
fprintf('09. Juni:      %8.4f Grad\n', delta_Stichtage(2));
fprintf('28. August: %8.4f Grad\n', delta_Stichtage(3));
fprintf('16. November:  %8.4f Grad\n', delta_Stichtage(4));

% 3. Grafische Ausgabe

figure('Name','Sonnendeklination', 'Color', 'w')

plot(Tage, delta, 'b', 'LineWidth', 2);

hold on;

% Stichtage markieren
plot(Stichtage, delta_Stichtage, 'ro', 'MarkerSize', 7, 'MarkerFaceColor', 'r');

yline(0, '--k');
yline(23.44, ':k');
yline(-23.44, ':k');

% Achsenbeschriftung
xlabel('Tage des Jahres');
ylabel('Deklination [°]');
title('Sonnendeklination im Jahresverlauf');

% Achsengrenzen
xlim([1, 365]);
ylim([-27, 27]);

xticks([1 32 60 91 121 152 182 213 244 274 305 335]);

xticklabels({'Jan', 'Feb', 'Mrz', 'Apr', ...
    'Mai', 'Jun', 'Jul', 'Aug', ...
    'Sep', 'Okt', 'Nov', 'Dez'});

legend('Deklination', 'Stichtage', 'Location','best');

grid on;
box on;
hold off;

% 4. Numerische Plausibilität

toleranz = 1e-10;

% Grenze
assert(all(abs(delta) <= 23.44 + toleranz), 'Fehler: Grenze Überschritten');

% Nulldurchgang im Frühling
assert(abs(deklination(81)) < toleranz, 'Fehler: Nulldurchgang im Frühling');

% Positive Daklination im Sommer
assert(deklination(172) > 0, 'Fehler: Dekliantion im Sommer');

% Negative Deklination im Winter
assert(deklination(355) < 0, 'Fehler: Dekliantion im Winter');

% Anzahl der berechneten Werte
assert(numel(delta) == 365, 'Fehler: Anzahl berechneter Tage');

[delta_max, tag_max] = max(delta);
[delta_min, tag_min] = min(delta);

fprintf('\nAuswertung der Sonnendeklination:\n');
fprintf('Maximum: %.4f Grad an Tag %d\n', delta_max, tag_max);
fprintf('Minimum: %.4f Grad an Tag %d\n', delta_min, tag_min);
fprintf('\nAlle Deklinationstests bestanden.\n');

 % ===================================================================

 % Stundenwinkel im Tagesverlauf

 % Zeitverktor mit einer Auflösung von 5 min
 uhrzeit = 0:5/60:24;

 % Berechnung des Stundenwinkels
 omega = stundenwinkel(uhrzeit);	
    
 % Grafisch darstellen 
 figure('Name', 'Stundenwinkel', 'Color', 'w');

 plot(uhrzeit, omega, 'b', 'LineWidth', 2);

 hold on;

 % Ausgewählte Uhrzeiten
 zeitpunkte = [0, 6, 12, 18, 24];

 plot(zeitpunkte, stundenwinkel(zeitpunkte), 'ro', 'MarkerSize', 7, 'MarkerFaceColor', 'r');

 % Nulllinie und Mittagslinie

 yline(0, '--k');
 xline(12, '--k');

 % Achsenbeschriftung
 xlabel('Sonnenzeit [h]');
 ylabel('Stundenwinkel [°]');
 title('Stundenwinkel im Tagesverlauf');

 % Achsengrenzen
 xlim([0, 24]);
 ylim([-180, 180]);

 xticks(0:3:24);
 yticks(-180:45:180);

 grid on;
 box on;
 hold off;

 % Numerisch überprüfen Stundenwinkel

 assert(abs(stundenwinkel(12))< toleranz);
 assert(abs(stundenwinkel(6) + 90) < toleranz);
 assert(abs(stundenwinkel(18) - 90) < toleranz);

 assert(all(abs(omega) <= 180 + toleranz));
 
 disp('Alle Stundenwinkeltests bestanden');
