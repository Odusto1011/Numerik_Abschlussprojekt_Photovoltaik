function E = tagesenergie(tag, neigung, azimut_modul)

% Tagesenergie eines PV-Moduls berechnen
    
% AP2 - Tagesenergie 

% Eingabe: 
% tag           - Tag des Jahres [1 bis 365]
% neigung       - Modulneigung [Grad]
% azimut_modul  - Modulausrichtung [Grad]
%
% Ausgabe:
% E             - Tagesenergie [kWh/m^2]

    % Modulnormalvektor
    n = modulnormale(neigung, azimut_modul);
    
    % Sonnenaufgang und Sonnenuntergang
    t_auf = sonnenaufgang(tag);
    t_unter = sonnenuntergang(tag);

    % Leistungsfunktion
    P = @(t) leistung(n, sonnenvektor(tag, ti));


    %Numerische Integration
    E = integral(P, 0, 24)

end

