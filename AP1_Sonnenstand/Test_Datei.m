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

stichtage = [80, 172, 264, 355];

delta_Stichtage = deklination(stichtage);

% Ausgabe 
fprintf('Sonnendeklination an den Stichtagen:\n');
fprintf('21. März:     %8.4f Grad\n', delta_Stichtage(1));
fprintf('21. Juni:      %8.4f Grad\n', delta_Stichtage(2));
fprintf('21. September: %8.4f Grad\n', delta_Stichtage(3));
fprintf('21. Dezember:  %8.4f Grad\n', delta_Stichtage(4));

% 3. Grafische Ausgabe

figure('Name','Sonnendeklination', 'Color', 'w')

plot(Tage, delta, 'b', 'LineWidth', 2);

hold on;

% Stichtage markieren
plot(stichtage, delta_Stichtage, 'ro', 'MarkerSize', 7, 'MarkerFaceColor', 'r');

yline(0, '--k');
yline(23.45, ':k');
yline(-23.45, ':k');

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
assert(all(abs(delta) <= 23.45 + toleranz), 'Fehler: Grenze Überschritten');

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

%% 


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


%% 


 % Höhenwinkel im Tagesverlauf

alpha_frueling = hoehenwinkel(stichtage(1), uhrzeit);
alpha_sommer = hoehenwinkel(stichtage(2), uhrzeit);
alpha_herbst = hoehenwinkel(stichtage(3), uhrzeit);
alpha_winter = hoehenwinkel(stichtage(4), uhrzeit);

% Graphische Darstellung

figure('Name', 'Höhenwinkel', 'Color', 'w');

hold on;

plot(uhrzeit, alpha_frueling, 'g', 'LineWidth', 2);
plot(uhrzeit, alpha_sommer, 'r', 'LineWidth', 2);
plot(uhrzeit, alpha_herbst, 'm', 'LineWidth', 2);
plot(uhrzeit, alpha_winter, 'b', 'LineWidth', 2);

% Horitont und Mittag markieren

yline(0, '--k', 'Horizont');
xline(12, '--k', 'Mittag');

% Achsenbeschriftung

xlabel('Sonnenzeit [h]');
ylabel('Höhenwinkel [°]');
title('Höhenwinkel im Tagesverlauf');

% Achsengrenzen

xlim([0, 24]);
ylim([-90, 90]);

xticks(0:3:24);
yticks(-90:15:90);

legend('21. März', '21. Juni', ...
    '21. September', '21. Dezember', ...
    'Location', 'best');

grid on;
box on;
hold off;

% Numerische Überprüfung

s = standort();

alpha_ref = 90 - s.breitengrad + deklination(172);

assert(abs(hoehenwinkel(172, 12) - alpha_ref) < toleranz);

% Überprüfung der phisikalischen Grenzen

assert(all(abs(alpha_sommer) <= 90 + toleranz));
assert(all(abs(alpha_winter) <= 90 + toleranz));

% Im Sommer muss die Sonne höher stehen als im Winter

assert(hoehenwinkel(172,12) > hoehenwinkel(355, 12));

% Um Mitternacht muss die Sonne unter dem Horizont stehen

assert(hoehenwinkel(172, 0) < 0);

% Sammetrie um Sonnenmittag

assert(abs(hoehenwinkel(172, 9) - hoehenwinkel(172, 15)) < toleranz);

disp('Alle Höhenwinkeltests bestanden');


%% Azimutwinkel im Tagesverlauf


% Berechnung der Azimutwinkel

A_frueling = azimut(stichtage(1), uhrzeit);
A_sommer = azimut(stichtage(2), uhrzeit);
A_herbst = azimut(stichtage(3), uhrzeit);
A_winter = azimut(stichtage(4), uhrzeit);

% Grafische Darstellung

figure('Name', 'Azimutwinkel', 'Color', 'w');

hold on;

plot(uhrzeit, A_frueling, 'g', 'LineWidth', 2);
plot(uhrzeit, A_sommer, 'r', 'LineWidth', 2);
plot(uhrzeit, A_herbst, 'm', 'LineWidth', 2);
plot(uhrzeit, A_winter, 'b', 'LineWidth', 2);

% Himmelsrichtungen markieren

yline(90, '--k', 'Osten');
yline(180, '--k', 'Süden');
yline(270, '--k', 'Westen');
yline(360, '--k', 'Norden');

xline(12, '--k', 'Mittag');

% Achsenbeschriftung

xlabel('Sonnenzeit [h]');
ylabel('Azimutwinkel [°]');
title('Azimutwinkel im Tagesverlauf');

xlim([0, 24]);
ylim([0, 360]);

xticks(0:3:24);
yticks(0:45:360);

legend('21. März', '21. Juni', ...
    '21. September', '21. Dezember', ...
    'Location', 'best');

grid on;
box on;
hold off;

% Numerische Überprüfung

% Sonnenmittag

assert(abs(azimut(172, 12) - 180) < toleranz);
assert(abs(azimut(355, 12) - 180) < toleranz);

% Tag und Nacht gleiche

assert(abs(azimut(81, 6) - 90) < toleranz);
assert(abs(azimut(81, 18) - 270) < toleranz);

% Überprüfung des Wertebereichs

assert(all(A_sommer >= 0 & A_sommer <= 360));
assert(all(A_winter >= 0 & A_winter <= 360));

% Symmetrie um Sonnenmittag

assert(abs(azimut(172, 9) + azimut(172, 15) - 360) < toleranz);

disp('Alle Azimuttests bestanden');

%% Sonnenaufgang im Jahresverlauf

% Speicher für die Ergebnisse speichern

t_auf = zeros(size(Tage));

% Sonnenaufgang für jeden Tag berechnen

for i = 1:length(Tage)
    t_auf(i) = sonnenaufgang(Tage(i));
end

% Grafische Darstellung

figure('Name', 'Sonnenaufgang', 'Color', 'w');

plot(Tage, t_auf, 'b', 'LineWidth', 2);

hold on;

plot(stichtage, t_auf(stichtage), 'ro', 'MarkerSize', 7, 'MarkerFaceColor', 'r');

% Referenzlinie für die Tag und Nacht gleiche

yline(6, '--k', '06:00');

% Achsenbeschriftung

xlabel('Tag des Jahres');
ylabel('Sonnenaufgang [h]');
title('Sonnenaufgang im Jahresverlauf');

xlim([1, 365]);
ylim([3, 9]);

yticks([3:9]);

grid on;
box on;
hold off;

% Frühester und spätester Sonnenaufgang

[t_min, tag_min] = min(t_auf);
[t_max, tag_max] = max(t_auf);

fprintf('Frühester Sonnenaufgang: %.4f h an Tag %d\n', ...
    t_min, tag_min);

fprintf('Spätester Sonnenaufgang: %.4f h an Tag %d\n', ...
    t_max, tag_max);

% Numerische Überprüfung

assert(abs(sonnenaufgang(81) - 6) < toleranz);

% Sonnenaufgang früher im Sommer als im Winter

assert(sonnenaufgang(172) < sonnenaufgang(355));

% Überprüfung des Zeitintervalls

assert(all(t_auf > 0 & t_auf < 12));

% Berechnung aller Sonnenaufgänge der 365 Tage

abweichung_sonnenaufgang = abs(hoehenwinkel(Tage, t_auf));

% Spätesten Sonnenaufgang berechnen

max_abweichung_sonnenaufgang = max(abweichung_sonnenaufgang);

assert(max_abweichung_sonnenaufgang < toleranz);

fprintf('Maximale Abweichung des Sonnenaufgangs: %.4e Grad\n', max_abweichung_sonnenaufgang);

disp('Alle Sonnenaufgangstests bestanden.');

%% Sonnenuntergang im Jahresverlauf


% Speicher für die Ergebnisse speichern

t_unten = zeros(size(Tage));

% Sonnenaufgang für jeden Tag berechnen

for i = 1:length(Tage)
    t_unten(i) = sonnenuntergang(Tage(i));
end

% Grafische Darstellung

figure('Name', 'Sonnenuntergang', 'Color', 'w');

plot(Tage, t_unten, 'b', 'LineWidth', 2);

hold on;

plot(stichtage, t_unten(stichtage), 'ro', 'MarkerSize', 7, 'MarkerFaceColor', 'r');

% Referenzlinie für die Tag und Nacht gleiche

yline(18, '--k', '18:00');

% Achsenbeschriftung

xlabel('Tag des Jahres');
ylabel('Sonnenuntergang [h]');
title('Sonnenuntergang im Jahresverlauf');

xlim([1, 365]);
ylim([15, 21]);

yticks([15:21]);

grid on;
box on;
hold off;

% Frühester und spätester Sonnenaufgang

[t_min_unter, tag_min_unter] = min(t_unten);
[t_max_unter, tag_max_unter] = max(t_unten);

fprintf('Frühester Sonnenuntergang: %.4f h an Tag %d\n', ...
    t_min_unter, tag_min_unter);

fprintf('Spätester Sonnenuntergang: %.4f h an Tag %d\n', ...
    t_max_unter, tag_max_unter);

% Numerische Überprüfung

assert(abs(sonnenuntergang(81) - 18) < toleranz);

% Sonnenaufgang früher im Sommer als im Winter

assert(sonnenuntergang(172) > sonnenuntergang(355));

% Überprüfung des Zeitintervalls

assert(all(t_unten > 12 & t_unten < 24));

% Berechnung aller Sonnenaufgänge der 365 Tage

abweichung_sonnenuntergang = abs(hoehenwinkel(Tage, t_unten));

% Spätesten Sonnenaufgang berechnen

max_abweichung_sonnenuntergang = max(abweichung_sonnenuntergang);

assert(max_abweichung_sonnenuntergang < toleranz);

fprintf('Maximale Abweichung des Sonnenuntergangs: %.4e Grad\n', max_abweichung_sonnenuntergang);

disp('Alle Sonnenuntergangstests bestanden.');

assert(all(abs(t_auf + t_unten -24) < toleranz));

disp('Symmetrieprüfung bestanden');

%% Taglänge im Jahresverlauf

% Tageslänge für alle 365 Tage

t_tag = t_unten - t_auf;

% Grafische Darstellung

figure('Name', 'Taglänge', 'Color', 'w')

plot(Tage, t_tag, 'b', 'LineWidth', 2);

hold on;

% Stichtage markieren

plot(stichtage, t_tag(stichtage), 'ro', 'MarkerSize', 7, 'MarkerFaceColor', 'r');

% Referenzlinie für die Tagnachtgleiche

yline(12, '--k', '12 Stunden');

% Achsenbeschriftung

xlabel('Tag des Jahres');
ylabel('Taglänge [h]');
title('Taglänge im Jahresverlauf');

xlim([0, 365]);
ylim([6, 18]);

grid on;
box on;
hold off;

% Kürzesten und längstentag bestimmen

[t_min_tageslaenge, tag_min_tageslaenge] = min(t_tag);
[t_max_tageslaenge, tag_max_tageslaenge] = max(t_tag);

fprintf('Kürzester Tag: %.4f h an Tag %d\n', t_min_tageslaenge, tag_min_tageslaenge);

fprintf('Längster Tag: %.4f h an Tag %d\n', t_max_tageslaenge, tag_max_tageslaenge);

% Gemeinsame Darstellung der Sonnenzeiten

figure('Name', 'Sonnenzeiten', 'Color', 'w');

hold on;

% Fläche zwischen Sonnenauf- und  Sonnenuntergang

fill([Tage, fliplr(Tage)], [t_auf, fliplr(t_unten)], 'y', 'FaceAlpha', 0.2, 'EdgeColor','none');

% Sonnenauf und Sonnenuntergang

plot(Tage, t_auf, 'Color', [0.85, 0.4, 0], 'LineWidth',2);

plot(Tage, t_unten, 'b', 'LineWidth', 2);

% Sonnenmittag

yline(12, '--k', 'Sonnenmittag');

xlabel('Tag des Jahres');
ylabel('Sonnenzeit [h]');
title('Sonnenzeiten im Jahresverlauf');

legend('Tageslicht', 'Sonnenaufgang', 'Sonnenuntergang', 'Location', 'best');

xlim([1, 365]);
ylim([0, 24]);

yticks(0:2:24);

grid on;
box on;
hold off;

% Numerische Überprüfung der Taglänge

assert(abs(tageslaenge(81) - 12) < toleranz);

assert(tageslaenge(172) > tageslaenge(355));

assert(all(t_tag > 0 & t_tag < 24));

% Überprüfung der Funktion an den Stichtagen

for i = 1:length(stichtage)

    assert(abs(tageslaenge(stichtage(i)) - t_tag(stichtage(i))) < toleranz);

end

disp('Alle Taglängentests bestanden.');

%% Sonnenvektor im Tagesverlauf

% Sonnenvektoren für die Stichtage berechnen

s_fruehling = sonnenvektor(stichtage(1), uhrzeit);
s_sommer = sonnenvektor(stichtage(2), uhrzeit);
s_herbst = sonnenvektor(stichtage(3), uhrzeit);
s_winter = sonnenvektor(stichtage(4), uhrzeit);

% Grafische Darstellung

figure('Name', 'Sonnenvektor', 'Color', 'w');

hold on;

% Sonnenbahnen oberhalb des Horizonts darstellen

idx = s_fruehling(3,:) >= 0;

plot3(s_fruehling(1, idx), s_fruehling(2, idx), s_fruehling(3, idx), 'g', 'LineWidth', 2);

idx = s_sommer(3,:) >= 0;

plot3(s_sommer(1, idx), s_sommer(2, idx), s_sommer(3, idx), 'r', 'LineWidth', 2);

idx = s_herbst(3,:) >= 0;

plot3(s_herbst(1, idx), s_herbst(2, idx), s_herbst(3, idx), 'm', 'LineWidth', 2);

idx = s_winter(3,:) >= 0;

plot3(s_winter(1, idx), s_winter(2, idx), s_winter(3, idx), 'b', 'LineWidth', 2);

% Horitont als Einheitskreis darstellen

winkel = 0:1:360;

plot3(cosd(winkel), sind(winkel), zeros(size(winkel)), '--k');

% Achsenbeschriftung

xlabel('x - Osten');
ylabel('y - Nord');
zlabel('z - Oben');

title('Sonnenbahn');

legend('21. März', '21.Juni', '21.September', '21. Dezember', ...
    'Horizont', 'Location', 'best');

% Achsenskalierung

axis equal;

xlim([-1, 1]);
ylim([-1, 1]);
zlim([0, 1]);

view(3);

grid on;
box on;
hold off;

% Numerische Überprüfung des Sonnenvektors

% Sonnevektor muss ein Einheitsvektor sein

assert(abs(norm(sonnenvektor(172, 12)) - 1) < toleranz);

% Länge aller Sonnenvektoren überprüfen

laengen = vecnorm(s_sommer, 2, 1);

assert(all(abs(laengen - 1) < toleranz));

% Sonnenaufgang im Osten bei Tagundnachtgleiche

assert(norm(sonnenvektor(81, 6) - [1; 0; 0]) < toleranz);

% Sonnenuntergang im Westen bei Tagundnachtgleiche

assert(norm(sonnenvektor(81, 18) - [-1; 0; 0]) < toleranz);

% Sonne mittags im Süden

s_mittag = sonnenvektor(172, 12);

assert(abs(s_mittag(1)) < toleranz);

assert(s_mittag(2) < 0);

assert(s_mittag(3) > 0);

% Sonne um Mitternacht unterhalb des Horizonts

s_nacht = sonnenvektor(172, 0);

assert(s_nacht(3) < 0);

% Max Abweichung von der Einheitslänge

max_abweichung = max(abs(laengen - 1));

fprintf('Maximale Abweichung: %.4e\n', max_abweichung);

disp('Alle Sonnenvektortests bestanden');

%% Modulnormalenvektor

% Verschiedene Modulausrichtung definieren

n_horizontal = normalenvektor(0,180);
n_sued = normalenvektor(35, 180);
n_ost = normalenvektor(35, 90);
n_west = normalenvektor(35, 270);
n_vertikal = normalenvektor(90, 180);

% Grafische Darstellung

figure('Name', 'Modulnormalenvektor', 'Color', 'w');

hold on;

% Horizontales Modul

quiver3(0, 0, 0, n_horizontal(1), n_horizontal(2), n_horizontal(3), 0, 'k', 'LineWidth', 2);

% Modul Richtung Süd

quiver3(0, 0, 0, n_sued(1), n_sued(2), n_sued(3), 0, 'r', 'LineWidth', 2);

% Modul Richtung Osten

quiver3(0, 0, 0, n_ost(1), n_ost(2), n_ost(3), 0, 'g', 'LineWidth', 2);

% Modul Richtung Westen

quiver3(0, 0, 0, n_west(1), n_west(2), n_west(3), 0, 'b', 'LineWidth', 2);

% Vertikales Modul Richtung Süden

quiver3(0, 0, 0, n_vertikal(1), n_vertikal(2), n_vertikal(3), 0, 'm', 'LineWidth', 2);

% Achsenbeschriftung

xlabel('x - Osten');
ylabel('y - Norden');
zlabel('z - Oben');
title('Modulnormalenvektoren');

legend('Horizontal', '35 Grad Süd', '35 Grad Ost', '35 Grad West', ...
    'Vertikal Süd', 'Location', 'best');

% Achsenskalierung

axis equal;

xlim([-1, 1]);
ylim([-1, 1]);
zlim([0, 1]);

view(3);

grid on;
box on;
hold off;

% Numerische Überprüfung des Modulnormalvektors

% Horizontales Modul

assert(norm(normalenvektor(0, 180) - [0; 0; 1]) < toleranz);

% Vertikales Modul Süden

assert(norm(normalenvektor(90, 180) - [0; -1; 0]) < toleranz);

% Vertikales Modul Osten

assert(norm(normalenvektor(90, 90) - [1; 0; 0]) < toleranz);

% Vertikales Modul Westen

assert(norm(normalenvektor(90, 270) - [-1; 0; 0]) < toleranz);

% Azimutunabhängigkeit bei horizontalem Modul

assert(norm(normalenvektor(0, 90) - normalenvektor(0, 180)) < toleranz);

% Verschiedene Modulneigungen überprüfen

Neigungen = 0:90;

n_test = normalenvektor(Neigungen, 180);

% Länge aller Normalenvektoren berechnen

laengen_n = vecnorm(n_test, 2, 1);

assert(all(abs(laengen_n - 1) < toleranz));

% Maximale Abweichung von der Einheitslänge

max_abweichung_n = max(abs(laengen_n - 1));

fprintf('Maximale Abweichung: %.4e\n', max_abweichung_n);

% Überprüfung mehrerer Azimutwinkel

n_test_azimut = normalenvektor(35, 0:360);

assert(isequal(size(n_test_azimut), [3, 361]));

assert(all(abs(vecnorm(n_test_azimut, 2, 1) - 1) < toleranz));

disp('Alle Modulnormalenvektortests bestanden');

%% Leistungsdichte im Tagesverlauf

% Modulausrichtung definieren

n_modul = normalenvektor(35, 180);

% Leistungsdichte für die vier Stichtage berechnen

P_fruehling = leistung(n_modul, s_fruehling);
P_sommer = leistung(n_modul, s_sommer);
P_winter = leistung(n_modul, s_winter);
P_herbst = leistung(n_modul, s_herbst);

% Grafische Darstellung

figure('Name', 'Leistungsdichte im Tagesverlauf', 'Color', 'w');

hold on;

plot(uhrzeit, P_fruehling, 'g', 'LineWidth', 2);

plot(uhrzeit, P_sommer, 'r', 'LineWidth', 2);

plot(uhrzeit, P_herbst, 'm', 'LineWidth', 2);

plot(uhrzeit, P_winter, 'b', 'LineWidth', 2);

% Max Leistungsdichte

yline(1, 'k--', 'Maximalleistung', 'HandleVisibility','off');

xline(12, '--k', 'Sonnenmittag', 'HandleVisibility','off');

% Achsenbeschriftung

xlabel('Sonnenzeit [h]');
ylabel('Leistungsdichte [kW/m²]');

title('Leistungsdichte eines PV-Moduls');

% Achsenskalierung

xlim([0, 24]);
ylim([0, 1.1]);

xticks(0:3:24);
yticks(0:0.2:1);

% Legende

legend('21. März', '21. Juni', '21. September', '21. Dezember', ...
    'Location', 'best');

grid on;
box on;
hold off;

% Numerische Überprüfung der Leistungsfunktion

% Optimale Ausrichtung

assert(abs(leistung([0; 0; 1], [0; 0; 1]) - 1) < toleranz);

% Einfallswinkel von 45°

assert(abs(leistung([0; 0; 1], [0; sind(45); cosd(45)]) - cosd(45)) < toleranz);

% Einfallswinkel von 90°

assert(abs(leistung([1; 0; 0], [0; 0; 1])) < toleranz);

% Sonne auf Modulrückseite

assert(leistung([0; -1; 0], [0; cosd(30); sind(30)]) == 0);

% Keine Leistung unterhalb des Horizonts

assert(leistung([0; -1; 0], [0; -cosd(30); -sind(30)]) == 0);

% Keine Leistung um Mitternacht

assert(leistung(n_modul, sonnenvektor(172, 0)) == 0);

% Physikalischen Wertebereich überprüfen

P_gesamt = [P_herbst, P_winter, P_sommer, P_fruehling];

assert(all(P_gesamt >= 0 & P_gesamt <= 1 + toleranz));

% Dimension der Ausgabe überprüfen

assert(isequal(size(P_sommer), [1, numel(uhrzeit)]));

% Optimale Nachführung überprüfen

s_test = sonnenvektor(172, 12);

assert(abs(leistung(s_test, s_test) - 1) < toleranz);

% Vergleich mit analytischer Lösung für ein horizontales Modul

n_horizontal = normalenvektor(0, 180);
P_horizontal = leistung(n_horizontal, s_sommer);
P_ref = max(0, sind( ...
    hoehenwinkel(172, uhrzeit)));
max_fehler_P = max(abs(P_horizontal - P_ref));
assert(max_fehler_P < toleranz);

fprintf('Maximaler Leistungsfehler: %.4e kW/m²\n', max_fehler_P);
disp('Alle Leistungsfunktionstests bestanden');

% Automatischer Dateiexport

% Zielordner definieren

ordner = "AP1_Sonnenstand_Diagramme";

% Alle geöffneten Diagramme erstellen

figuren = findall(groot, 'Type', 'figure');

% Diagramme exportieren

for i = 1:numel(figuren)
    dateiname = fullfile(ordner, figuren(i).Name + ".png");
    exportgraphics(figuren(i), dateiname, 'Resolution', 300);
end

disp("Alle Diagramme wurden erstellt");