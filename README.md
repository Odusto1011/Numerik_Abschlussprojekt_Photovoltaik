# ☀️ Numerik-Abschlussprojekt – Photovoltaik

**MCI Innsbruck | 3. Semester | Numerik | WS 2026/27**

## 1. Projektbeschreibung

Ziel dieses Projekts ist die numerische Modellierung und Optimierung einer Photovoltaikanlage am Standort Innsbruck mithilfe von MATLAB.

Untersucht wird, welche Ausrichtung und Neigung einer Photovoltaikanlage den maximalen Energieertrag ermöglicht. Neben dem Sonnenstand werden reale Einflussfaktoren wie Bergverschattung, Bewölkung und die gegenseitige Verschattung mehrerer Modulreihen berücksichtigt.

Im Rahmen des Projekts werden verschiedene numerische Verfahren implementiert, analysiert und hinsichtlich ihrer Genauigkeit untersucht.

## 2. Projektziele

- Berechnung des Sonnenstands und der Taglänge über ein vollständiges Jahr
- Berechnung der momentanen Leistung sowie der Tages- und Jahresenergie
- Optimierung der Modulneigung und des Azimutwinkels
- Vergleich fest ausgerichteter Anlagen mit ein- und zweiachsiger Nachführung
- Berücksichtigung der geografischen Horizontlinie und des Bergschattens
- Statistische Untersuchung des Einflusses von Bewölkung
- Optimierung von Reihenabstand und Modulneigung bei begrenzter Grundfläche
- Anpassung des Modells an ein gemessenes oder veröffentlichtes Tagesprofil
- Untersuchung numerischer Fehler und Modellgrenzen

## 3. Arbeitspakete

### AP 1 – Sonnenstand und Taglänge

**Verantwortlich:** Noch einzutragen

- Berechnung von Deklination, Stundenwinkel, Höhenwinkel und Azimut
- Bestimmung von Sonnenaufgang und Sonnenuntergang mittels `fzero`
- Berechnung der Taglänge für alle Tage des Jahres
- Implementierung des Sonnenvektors und der Leistungsfunktion
- Validierung anhand von Referenzwerten für Innsbruck

**Mindestziel:** Berechnung des Sonnenstands und Darstellung der Taglänge über ein Jahr.

### AP 2 – Tages- und Jahressummen

**Verantwortlich:** Noch einzutragen

- Numerische Integration der Leistung mittels `integral` und `trapz`
- Berechnung der Tagesenergie an vier ausgewählten Stichtagen
- Schrittweitenstudie mit einer Zielgenauigkeit von 0,1 %
- Optimierung der festen Modulausrichtung mittels `fminsearch`
- Vergleich horizontaler, optimal ausgerichteter und nachgeführter Module

**Mindestziel:** Tagessummen horizontaler und vertikaler Module an den vier Stichtagen sowie optimale feste Jahresausrichtung.

### AP 3 – Bergschatten und Bewölkung

**Verantwortlich:** Noch einzutragen

- Beschaffung einer standortbezogenen Horizontlinie in 10°-Schritten
- Implementierung der Bergverschattung
- Vergleich der Jahreserträge mit und ohne Bergschatten
- Beschaffung monatlicher Bewölkungswahrscheinlichkeiten
- Monte-Carlo-Simulation von 500 Jahren
- Untersuchung des Einflusses auf die optimale Ausrichtung und Nachführung

**Mindestziel:** Integration der Horizontlinie und Vergleich des Jahresertrags sowie der optimalen Ausrichtung mit und ohne Bergschatten.

### AP 4 – Mehrere Modulreihen

**Verantwortlich:** Noch einzutragen

- Modellierung der gegenseitigen Verschattung von Modulreihen
- Berechnung des Energieertrags pro Grundfläche
- Untersuchung des Einflusses des Reihenabstands
- Gemeinsame Optimierung von Modulneigung und Reihenabstand mittels `fmincon`
- Modellanpassung an ein gemessenes Tagesprofil mittels `lsqcurvefit`

**Mindestziel:** Modellierung zweier Modulreihen bei fester Neigung und Darstellung des Ertrags pro Grundfläche in Abhängigkeit vom Reihenabstand.

## 4. Repository-Struktur

| Datei / Ordner       | Beschreibung                                            |
| -------------------- | ------------------------------------------------------- |
| `main.m`             | Zentrales Hauptskript zur Ausführung des Gesamtprojekts |
| `AP1_Sonnenstand/`   | Sonnenstand, Sonnenvektor und Taglänge                  |
| `AP2_Energieertrag/` | Numerische Integration und Ertragsoptimierung           |
| `AP3_Bergschatten/`  | Horizontlinie, Bergschatten und Bewölkung               |
| `AP4_Modulreihen/`   | Reihenverschattung und Anlagenoptimierung               |
| `Daten/`             | Horizontdaten, Klimadaten und Messdaten                 |
| `Ergebnisse/`        | Erzeugte Diagramme, Tabellen und Auswertungen           |
| `Dokumentation/`     | Projektbericht und Präsentation                         |
| `README.md`          | Projektübersicht und Dokumentation                      |

## 5. Numerische Methoden

| Verfahren                       | MATLAB-Funktion     | Arbeitspaket |
| ------------------------------- | ------------------- | ------------ |
| Nullstellensuche                | `fzero`             | AP 1         |
| Numerische Integration          | `integral`, `trapz` | AP 2         |
| Konvergenzanalyse               | Schrittweitenstudie | AP 2         |
| Unbeschränkte Optimierung       | `fminsearch`        | AP 2, AP 3   |
| Interpolation                   | `interp1`           | AP 3         |
| Monte-Carlo-Simulation          | `rand`              | AP 3         |
| Beschränkte Optimierung         | `fmincon`           | AP 4         |
| Nichtlineare Ausgleichsrechnung | `lsqcurvefit`       | AP 4         |

## 6. Schnittstellen zwischen den Arbeitspaketen

Die Arbeitspakete bauen aufeinander auf. Gemeinsame Funktionen sollen mehrfach verwendbar sein und nicht in verschiedenen Arbeitspaketen erneut implementiert werden.

| Funktion                                  | Bereitgestellt durch | Benötigt von |
| ----------------------------------------- | -------------------- | ------------ |
| `sonnenvektor(tag, uhrzeit)`              | AP 1                 | AP 2–4       |
| `leistung(n, s)`                          | AP 1                 | AP 2–4       |
| `jahresertrag(neigung, azimut, optionen)` | AP 2                 | AP 3–4       |
| `horizont(azimut)`                        | AP 3                 | AP 4         |

### Vorgeschlagene gemeinsame Konventionen

Die folgenden Konventionen werden beim Gruppentreffen gemeinsam abgestimmt.

| Größe                    | Einheit / Definition                          |
| ------------------------ | --------------------------------------------- |
| Winkel                   | Grad                                          |
| Modulneigung             | 0° horizontal, 90° vertikal                   |
| Azimut                   | Norden 0°, Osten 90°, Süden 180°, Westen 270° |
| Koordinatensystem        | x = Ost, y = Nord, z = oben                   |
| Uhrzeit                  | Dezimalstunden in Sonnenzeit                  |
| Tag des Jahres           | 1–365                                         |
| Leistung pro Modulfläche | kW/m²                                         |
| Energie pro Modulfläche  | kWh/m²                                        |
| Modullänge               | m                                             |
| Reihenabstand            | m, Vorderkante zu Vorderkante                 |
| Grundfläche              | m²                                            |

## 7. Voraussetzungen und Ausführung

### Software

- MATLAB
- MATLAB Optimization Toolbox
- Git
- GitHub

### Ausführung

Nach Fertigstellung des Projekts erfolgt die Ausführung über das zentrale Hauptskript `main.m`.

Dieses soll sämtliche benötigten Funktionen aufrufen, die Berechnungen durchführen und die relevanten Diagramme und Ergebnisse erzeugen.

Alle Dateipfade werden relativ zum Projektordner definiert, damit das Projekt auf unterschiedlichen Computern ohne Anpassung absoluter Dateipfade ausgeführt werden kann.

## 8. Zusammenarbeit und Versionsverwaltung

Die gemeinsame Entwicklung erfolgt über dieses GitHub-Repository.

### Grundregeln

- Vor Arbeitsbeginn den aktuellen Stand vom Repository herunterladen.
- Hauptsächlich im Ordner des eigenen Arbeitspakets arbeiten.
- Änderungen an gemeinsamen Funktionen und Schnittstellen absprechen.
- Verständliche Commit-Nachrichten verwenden.
- MATLAB-Funktionen und komplexe Berechnungen kommentieren.
- Keine absoluten, computerspezifischen Dateipfade verwenden.
- Nur getesteten Code in den Hauptbranch übernehmen.
- Datenquellen nachvollziehbar dokumentieren.

### Wichtige Git-Befehle

Die folgenden Befehle können direkt im MATLAB Command Window ausgeführt werden.

| Befehl                          | Beschreibung                         |
| ------------------------------- | ------------------------------------ |
| `!git pull`                     | Aktuellen Stand herunterladen        |
| `!git status`                   | Lokale Änderungen anzeigen           |
| `!git add .`                    | Änderungen zur Speicherung vormerken |
| `!git commit -m "Beschreibung"` | Änderungen lokal speichern           |
| `!git push`                     | Änderungen auf GitHub hochladen      |
| `!git branch`                   | Vorhandene Branches anzeigen         |
| `!git log --oneline`            | Commit-Verlauf anzeigen              |

## 9. Projektzeitplan

| Datum      | Meilenstein                                                   |
| ---------- | ------------------------------------------------------------- |
| 09.12.2026 | Gruppeneinteilung und Verteilung der Arbeitspakete            |
| 15.12.2026 | Schnittstellen definiert und Datenbeschaffung geklärt         |
| 07.01.2027 | Lauffähiger Kern aller Arbeitspakete und erste Ergebnisse     |
| 12.01.2027 | Alle Mindestziele erreicht, gemeinsames Hauptskript lauffähig |
| 25.01.2027 | Upload der Präsentation bis 18:00 Uhr                         |
| 26.01.2027 | Abschlusspräsentation und Projektabgabe                       |

## 10. Projektfortschritt

- [ ] Arbeitspakete verteilt
- [ ] Schnittstellen definiert
- [ ] Datenquellen festgelegt
- [ ] **AP 1 – Sonnenstand und Taglänge**
  - [x] Deklination berechnen
  - [x] Stundenwinkel berechnen
  - [x] Standortparameter für Innsbruck definieren
  - [x] Höhenwinkel berechnen
  - [X] Azimutwinkel berechnen
  - [X] Sonnenaufgang mittels `fzero` bestimmen
  - [X] Sonnenuntergang mittels `fzero` bestimmen
  - [X] Taglänge im Jahresverlauf berechnen
  - [X] Sonnenvektor erstellen
  - [X] Modulnormalenvektor erstellen
  - [X] Leistungsfunktion implementieren
  - [ ] Diagramme erstellen
  - [ ] Ergebnisse mit Referenzwerten vergleichen
  - [ ] Funktionen vollständig testen und dokumentieren

- [ ] **AP 2 – Tages- und Jahressummen**
  - [ ] Numerische Integration mittels `integral` und `trapz`
  - [ ] Tagesenergie horizontaler Module berechnen
  - [ ] Tagesenergie vertikaler Südmodule berechnen
  - [ ] Tagesenergie an den vier Stichtagen vergleichen
  - [ ] Schrittweitenstudie durchführen (Genauigkeit 0,1 %)
  - [ ] Jahresenergie berechnen
  - [ ] Modulneigung und Azimut mittels `fminsearch` optimieren
  - [ ] Einachsige Nachführung implementieren
  - [ ] Zweiachsige Nachführung implementieren
  - [ ] Erträge verschiedener Ausrichtungen vergleichen
  - [ ] Diagramme erstellen
  - [ ] Funktionen vollständig testen und dokumentieren

- [ ] **AP 3 – Bergschatten und Bewölkung**
  - [ ] Genauen Anlagenstandort festlegen
  - [ ] Horizontdaten für Innsbruck beschaffen
  - [ ] Horizontprofil in 10°-Schritten erstellen
  - [ ] Horizontprofil interpolieren
  - [ ] Bergverschattung implementieren
  - [ ] Jahresertrag mit und ohne Bergverschattung vergleichen
  - [ ] Monatliche Bewölkungswahrscheinlichkeiten beschaffen
  - [ ] Statistisches Bewölkungsmodell implementieren
  - [ ] Monte-Carlo-Simulation mit 500 Jahren durchführen
  - [ ] Simulationsergebnisse statistisch auswerten
  - [ ] Modulausrichtung unter realistischen Bedingungen optimieren
  - [ ] Einfluss auf die Nachführung untersuchen
  - [ ] Diagramme erstellen
  - [ ] Funktionen vollständig testen und dokumentieren

- [ ] **AP 4 – Mehrere Modulreihen**
  - [ ] Geometrisches Modell der Modulreihen erstellen
  - [ ] Modulabmessungen und Reihenabstände definieren
  - [ ] Gegenseitige Reihenverschattung berechnen
  - [ ] Verschattungsmodell implementieren
  - [ ] Energieertrag pro Modulfläche berechnen
  - [ ] Energieertrag pro Grundfläche berechnen
  - [ ] Einfluss des Reihenabstands untersuchen
  - [ ] Nebenbedingungen der Optimierung definieren
  - [ ] Modulneigung und Reihenabstand mittels `fmincon` optimieren
  - [ ] Gemessenes oder veröffentlichtes Tagesprofil beschaffen
  - [ ] Modellanpassung mittels `lsqcurvefit` durchführen
  - [ ] Modell mit Messdaten vergleichen
  - [ ] Diagramme erstellen
  - [ ] Funktionen vollständig testen und dokumentieren
- [ ] Gemeinsames Hauptskript lauffähig
- [ ] Alle Arbeitspakete vollständig umgesetzt
- [ ] Numerische Fehleranalyse abgeschlossen
- [ ] Ergebnisse validiert
- [ ] Projektbericht fertiggestellt
- [ ] Präsentation fertiggestellt
- [ ] Projekt abgegeben

## 11. Abgabe und Bewertung

### Abgabeumfang

- Lauffähiger und kommentierter MATLAB-Code
- Zentrales Hauptskript `main.m`
- Projektbericht mit 10–15 Seiten
- Präsentation mit ca. 8–10 Folien
- 10 Minuten Vortrag und 4 Minuten Fragen
- Gemeinsame, unterschriebene Beitragserklärung

### Bewertungskriterien

| Kriterium                 | Gewichtung |
| ------------------------- | ---------: |
| Korrektheit und Umsetzung |       35 % |
| Numerische Analyse        |       20 % |
| Bericht                   |       25 % |
| Präsentation und Fragen   |       20 % |
| **Gesamt**                |  **100 %** |

## 12. Datenquellen und Referenzen

Die verwendeten Datenquellen werden im Laufe des Projekts ergänzt.

| Daten                          | Quelle                                                   | Status     |
| ------------------------------ | -------------------------------------------------------- | ---------- |
| Sonnenstandsformeln            | Originalaufgabe zur Ausrichtung einer Photovoltaikanlage | Vorgegeben |
| Horizontlinie                  | Noch festzulegen                                         | Offen      |
| Bewölkungswahrscheinlichkeiten | Dokument vorgegeben von Herrn Schwarzmann                | Offen      |
| Gemessenes Tagesprofil         | Noch festzulegen                                         | Offen      |

Grundlage des Projekts ist das Dokument **„Projekt 10 – Photovoltaik: Aufgabenstellung“**.

## 13. Projektteam

| Mitglied   | Verantwortungsbereich             |
| ---------- | --------------------------------- |
| Tobias Schranzhofer | AP 1 – Sonnenstand und Tageslänge   |
| Mitglied 2 | AP 2 – Tages- und Jahressummen    |
| Mitglied 3 | AP 3 – Bergschatten und Bewölkung |
| Mitglied 4 | AP 4 – Mehrere Modulreihen        |

Der vorgesehene Arbeitsaufwand beträgt ca. 50 Stunden pro Person. Alle Gruppenmitglieder sind gemeinsam für das Gesamtergebnis verantwortlich.

---

**MCI Innsbruck – Numerik-Abschlussprojekt 2026/27**

Projektstatus: In Bearbeitung
