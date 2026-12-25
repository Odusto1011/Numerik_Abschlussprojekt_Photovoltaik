# Analyse der relativen Abweichung bei der Jahresenergie

Bei der Berechnung der Jahresenergie tritt der Umstand auf, dass die relative Abweichung im Dezember ansteigt. Dies lässt sich dadurch erklären, dass die Tage im Dezember kürzer sind und somit weniger Sonnenstunden zur Verfügung stehen.

Ursprünglich habe ich ausschließlich die relative Abweichung berechnet und anhand dieser die Genauigkeit der numerischen Integration überprüft.

## Ergebnisse der relativen Abweichung

| Datum | Integral [kWh/m²] | Trapz [kWh/m²] | Fehler [%] |
|---|---:|---:|---:|
| 21. März | 7.446645 | 7.446614 | 0.000419 |
| 21. Juni | 7.893744 | 7.893743 | 0.000010 |
| 21. September | 7.455866 | 7.455863 | 0.000041 |
| 21. Dezember | 5.347341 | 5.346374 | 0.018086 |

## Überlegungen zur Fehlerberechnung

Die Ergebnisse zeigen, dass die relative Abweichung am 21. Dezember deutlich höher ausfällt als an den anderen betrachteten Tagen.

Dies liegt insbesondere daran, dass die täglich verfügbare Sonnenenergie im Dezember geringer ist. Dadurch wirkt sich eine vergleichsweise kleine absolute Abweichung stärker auf die relative Abweichung aus.

## Überlegter Lösungsansatz

Folgend habe ich mir daher folgende Lösung überlegt:
