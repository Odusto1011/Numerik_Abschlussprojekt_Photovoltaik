function E_jahr = nachfuehrung_zweiachsig(dt)

    % Initialisierung des Jahresertrags
    E_jahr = 0;

    % Schleife, die jeden Tag aufaddiert
    for tag = 1:365
        % Sonnenauf- und -untergang
        t_auf = sonnenaufgang(tag);
        t_unter = sonnenuntergang(tag);

        % Zeitvektor am Tag
        t = t_auf:dt:t_unter;

        % Sonnenvektor für den betreffenden Tag
        s = sonnenvektor(tag, t);

        % Ideale Nachführung
        % Modulnormalvektor entspricht Sonnenvektor
        % Leistung
        P = leistung(s, s);

        % Tagesenergie integrieren und aufeinander addieren
        E_jahr = E_jahr + trapz(t, P);

    end
end