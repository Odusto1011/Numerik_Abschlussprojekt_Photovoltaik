% Tageslängendiagramm

% AP1 - Sonnenstand und Tageslänge

% Tag des Jahres definieren

Tage = 1:365;

% Stichtage definieren

stichtage = [80, 172, 264, 355];

% Speicher reservieren

T_Tag = zeros(size(Tage));

% Taglänge für jeden Tag berechnen

for i = 1:length(Tage)
    T_Tag(i) = tageslaenge(Tage(i));
end

% Kürzesten und längsten Tag bestimmen

[T_min, tag_min] = min(T_Tag);
[T_max, tag_max] = max(T_Tag);

% Grafisch darstellen

figure('Name','Tageslängendiagramm', 'Color','w');

hold on;

% Tageslänge im Jahresverlauf

plot(Tage, T_Tag, 'b', 'LineWidth',2);

% Stichtage markieren

plot(stichtage, T_Tag(stichtage), 'ro', 'MarkerSize',7,'MarkerFaceColor','r');

% Referenzlinie für tag und nachtgleiche

yline(12, '--k', '12 Stunden','HandleVisibility','off');

% Längsten Tag beschriften

text(tag_max, T_max + 0.4, sprintf('Maximum: %.2f h', T_max), 'HorizontalAlignment','center');

% Kürzesten Tag beschriften

text(tag_min, T_min - 0.4, sprintf('Minimum: %.2f h', T_min), 'HorizontalAlignment','right');

% Achsenbeschriftung

xlabel('Monat');
ylabel('Tageslänge [h]');
title('Tageslänge im Jahresverlauf');

% Achsenskalierung

xlim([1, 365]);
ylim([6, 18]);

yticks(6:2:18);

% Monatsbeschriftung

xticks([1, 32, 60, 91, 121, 152, ...
    182, 213, 244, 274, 305, 335]);

xticklabels({'Jan', 'Feb', 'Mär', 'Apr', ...
    'Mai', 'Jun', 'Jul', 'Aug', ...
    'Sep', 'Okt', 'Nov', 'Dez'});

% Legende

legend('Tageslänge', 'Stichtage', 'Location','best');

grid on;
box on;
hold off;

% Diagramm als PNG exportieren

exportgraphics(gcf, 'Tageslaengendiagramm.png', 'Resolution', 300);

% Diagramm als PDF exportieren

exportgraphics(gcf, 'Tageslaengendiagramm.pdf', 'ContentType', 'vector');