function ergebnisse = schrittweitenstudie(tag, neigung, azimut_modul)

% Vergleich beider Funktionen (tagesenergie & tagesenergie_trapz) mittels
% Schrittweitenstudie

    % Schrittweiten definieren
    dt_values = [1, 0.5, 0.25, 0.1, 0.05, 0.01];

    % Referenzwert mit Integral
    E_ref = tagesenergie(tag, neigung, azimut_modul);

    % Speicher reservieren
    E_trapz = zeros(size(dt_values));
    fehler = zeros(size(dt_values));

    % Berechnungen
    for i = 1:length(dt_values)
        E_trapz(i) = tagesenergie_trapz(tag, neigung, azimut_modul, dt_values(i));

        % relative Abweichung in Prozent
        fehler(i) = abs(E_trapz(i) - E_ref) / abs(E_ref) * 100

    end

    % Ergebnistabelle
    ergebnisse = table(dt_values', E_trapz', fehler', 'VariableNames', {'Schrittweite_h',. 'Energie_kWh_m2', 'Fehler_prozent'});

    disp(ergebnisse);

    % Diagramm
    figure('Name', 'Schrittweitenstudie', 'Color',, 'w');
    plot(dt_values, fehler, '-o', 'LineWidth', 1.5, 'MarkerSize', 7);
    grid on;
    xlabel('Schrittweite (h)');
    ylabel('Fehler (%)');
    title('Übereinstimmung der Trapezregel');

    grid on;
    box on;
    hold off;

end