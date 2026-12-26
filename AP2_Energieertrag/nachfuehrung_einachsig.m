function E_jahr = nachfuehrung_einachsig(dt)
    % Berechnung der Energie gleich wie tagesenergie_trapz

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
        
        % Normalvektor: Projektion des Sonnenvektors auf die x-z Ebene
        n = [s(1,:); zeros(1, length(t)); s(3,:)];

        % Normalisieren
        n = n ./ vecnorm(n, 2, 1);

        % Leistung
        P = leistung(n, s);

        % Tagesenergie integrieren und aufeinander addieren
        E_jahr = E_jahr + trapz(t, P);

    end
end