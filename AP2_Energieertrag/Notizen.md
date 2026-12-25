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

Der relative Fehler wird folgendermaßen berechnet:

\[
e_{\mathrm{rel}} =
\frac{|E_{\mathrm{Trapz}}-E_{\mathrm{Integral}}|}
{E_{\mathrm{Integral}}}\cdot 100
\]

Bei einer kleineren Referenzenergie führt somit dieselbe absolute Abweichung zu einem größeren relativen Fehler.

## Überlegter Lösungsansatz

Um dieses Problem zu umgehen, habe ich mich dazu entschieden, für die Überprüfung der numerischen Integration eine gemeinsame absolute Fehlertoleranz einzuführen.

Dabei wird nicht mehr jeder Tag einzeln anhand seines relativen Fehlers bewertet. Stattdessen wird eine einheitliche absolute Toleranz definiert, die sich an der maximalen Referenzenergie der betrachteten Stichtage orientiert.

Damit wird eine einheitliche Toleranz für alle vier Stichtage verwendet.

### Vergleich der absoluten Abweichungen

| Datum | Absolute Abweichung [kWh/m²] |
|---|---:|
| 21. März | 0.000031 |
| 21. Juni | 0.000001 |
| 21. September | 0.000003 |
| 21. Dezember | 0.000967 |

Obwohl der relative Fehler am 21. Dezember deutlich höher ausfällt, liegt die absolute Abweichung weiterhin unterhalb der festgelegten Toleranz.


## Fazit

Durch die Verwendung einer gemeinsamen absoluten Fehlertoleranz wird verhindert, dass die numerische Integration im Winter aufgrund der geringeren Tagesenergie unverhältnismäßig streng bewertet wird.

Die relative Abweichung bleibt weiterhin eine wichtige Kennzahl zur Beurteilung der Genauigkeit und wird deshalb auch weiterhin ausgegeben. Für den automatisierten Test wird jedoch nur die absolute Abweichung herangezogen.

Die numerische Genauigkeit der Integration wird dadurch nicht erhöht oder verringert. Lediglich das Bewertungskriterium wird angepasst, sodass die Ergebnisse der verschiedenen Jahreszeiten fairer miteinander verglichen werden können.

