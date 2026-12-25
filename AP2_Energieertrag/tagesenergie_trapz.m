function E = tagesenergie_trapz(tag, neigung, azimut_modul, dt)

% Tagesenergie mit der Trapezregel berechnen

% dt - Integrationsschrittweite

    %Modulnormalvektor
    n = normalenvektor(neigung, azimut_modul);

    % Sonnenaufgang und Sonnenuntergang
    t_auf = sonnenaufgang(tag);
    t_unter = sonnenuntergang(tag);

    % Zeitvektor am Tag
    t = t_auf:dt:t_unter;

    % falls Sonnenuntergang nicht der letzte Eintrag ist, ersetzen
    if t(end) < t_unter
        t = [t, t_unter];
    end


    % Sonnenvektoren berechnen
    s = sonnenvektor(tag, t);

    % Leistungsdichte berechnen
    P = leistung(n, s);

    % Integration mit Trapezregel
    E = trapz(t, P);

end

