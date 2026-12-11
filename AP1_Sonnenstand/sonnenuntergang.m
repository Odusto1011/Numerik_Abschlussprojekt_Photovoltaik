function t_unter = sonnenuntergang(tag)

% Berechnung des Sonnenuntergang mittels Nullstellensuche

% AP1 - Sonnenstand und Taglänge

% Eingabe: tag - Tag des Jahres (1 bis 365)

% Ausgabe:
% t_unter - Zeitpunkt des Sonnenuntergangs in lokaler Sonnenzeit [h]

% Drfinition der Höhenwinkelfunktion

f = @(t) hoehenwinkel(tag, t);

% Suchintervall für Sonnenaufgang

a = 12;
b = 24;

% Numerische Nullstellensuche

t_unter = fzero(f , [a, b]);
end