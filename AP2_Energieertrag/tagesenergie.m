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
    n = normalenvektor(neigung, azimut_modul);
    
    % Leistungsfunktion
    P = @(t) arrayfun(@(ti) leistung(n, sonnenvektor(tag, ti)), t);


    %Numerische Integration
    E = integral(P, 0, 24);

end

