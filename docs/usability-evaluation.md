# Usability Evaluation

## Evaluation Methoden
### Heuristische Evaluation
- **Evaluators:** Solo
- **Screens evaluated:** Groupscreen,Mitgliedersscreen,Rankingscreen,Aufgabenscreens(Offene,Zugewiesene,Erledigte),
- **Heuristics applied:** Nielsen's 10 Usability Heuristics



## Test Setup

Die Evaluation wurde an der funktionsfähigen Android-Version der App durchgeführt. Für die beiden Thinking-Aloud-Tests wurden zwei Personen außerhalb des Kurses ausgewählt, die zuvor noch nicht mit der Anwendung gearbeitet hatten.

Die Testpersonen erhielten nacheinander mehrere typische Aufgaben. Während der Bearbeitung sollten sie ihre Gedanken, Erwartungen und auftretenden Unsicherheiten laut aussprechen. Es wurden keine inhaltlichen Hilfestellungen gegeben. Beobachtet wurden insbesondere der Aufgabenerfolg, Stockstellen, Fehlklicks, Verständnisprobleme und emotionale Reaktionen.

Die Beobachtungen wurden während der Durchführung schriftlich dokumentiert und anschließend zusammengefasst. Zusätzlich wurden ein Cognitive Walkthrough, eine heuristische Evaluation nach Nielsens zehn Usability-Heuristiken und eine Untersuchung mit dem Android Accessibility Scanner durchgeführt.

## Tasks
Die Testpersonen bearbeiteten typische Nutzungsszenarien der App:

1. In der App orientieren und die aktuelle Gruppe aufrufen.
2. Ein neues Mitglied zur Gruppe hinzufügen.
3. Eine neue Aufgabe erstellen und einem Gruppenmitglied zuweisen.
4. Eine zugewiesene beziehungsweise offene Aufgabe finden.
5. Eine Aufgabe als erledigt markieren.
6. Die Rangliste der Gruppe aufrufen und die Punkte der Mitglieder vergleichen.

Die Aufgaben wurden nur als Ziele formuliert. Konkrete Handlungsschritte oder Hinweise zu den benötigten Bedienelementen wurden nicht vorgegeben.


## Ergebnisse der heuristischen Evaluation

| ID | Issue | Location | Severity |
|---|---|---|---|
| F-01 | Keine Bestätigung nach Erstellen einer Aufgabe | Aufgabe erstellen | 2 – Minor |
| F-02 | Fehlende Bestätigung beim Abhaken in der Übersicht | Zugewiesene Aufgaben (Listen-Übersicht) | 2 – Minor |
| F-03 | Kein Undo beim Erledigen von Aufgaben | Zugewiesene Aufgaben / Task-Detail | 3 – Major |
| F-04 | Eigene Aufgaben nicht löschbar | Zugewiesene Aufgaben / Task-Detail | 2 – Minor |
| F-05 | Begriff "Offene Aufgaben" missverständlich | Offene Aufgaben, Gruppenübersicht | 2 – Minor |
| F-06 | Fremde Aufgaben ohne Bestätigung erledigbar | Zugewiesene Aufgaben | 3 – Major |
| F-07 | Hinzufügen eines Mitglieds nicht rückgängig machbar | Mitgliederscreen | 2 – Minor |
| F-08 | Versehentliches Hinzufügen des falschen Mitglieds möglich | Mitgliederscreen | 2 – Minor |
| F-09 | Keine Hilfe/Erklärung in der App vorhanden | Allgemein | 1 – Cosmetic |
| F-10 | Keine Bestätigung/Undo beim Selbst-Zuweisen | Offene Aufgaben | 2 – Minor |

---

### H1 – Visibility of System Status
**Bewertung:** 🟡 Teilweise eingehalten – Verbesserungspotenzial

**Betroffene Issues:** F-01, F-02, F-10

**Problem:** Feedback ist inkonsistent. Während das Bearbeiten von Aufgaben und das Hinzufügen von Mitgliedern bestätigt werden, fehlen Rückmeldungen bei der Aufgabenerstellung, der Selbstzuweisung und beim Abhaken in der Übersichtsliste.

**Empfehlung:** Konsistente Snackbar-Implementierung für alle erfolgreichen Aktionen sicherstellen.

---

### H2 – Match Between System and Real World
**Bewertung:** 🟢 Überwiegend eingehalten – kleine Abweichung

**Betroffene Issues:** F-05

**Problem:** Der Begriff "Offene Aufgaben" wird von Nutzer:innen unterschiedlich interpretiert und entspricht nicht der Erwartung.

**Empfehlung:** Umbenennung in "Unzugewiesene Aufgaben" oder "Verfügbare Aufgaben".

---

### H3 – User Control and Freedom
**Bewertung:** 🔴 Nicht ausreichend eingehalten – größte Schwachstelle

**Betroffene Issues:** F-03, F-04, F-06, F-07, F-10

**Problem:** Nutzer:innen haben zu wenig Kontrolle über ihre Aktionen. Kritische Operationen (Erledigen, Löschen, Hinzufügen, Zuweisen) sind entweder irreversibel oder es fehlt eine Bestätigungsmöglichkeit. Besonders problematisch: Aufgaben können ohne Undo erledigt werden und fremde Aufgaben ohne Rückfrage abgeschlossen werden.

**Empfehlung:** Undo-Funktionen, Bestätigungsdialoge und Löschoptionen für alle kritischen Aktionen ergänzen.

---

### H4 – Consistency and Standards
**Bewertung:** 🟢 Eingehalten – keine Verstöße

**Betroffene Issues:** Keine

**Begründung:** Die Bedienelemente, Symbole und Begriffe sind innerhalb der Anwendung konsistent.

---

### H5 – Error Prevention
**Bewertung:** 🟡 Teilweise eingehalten – Verbesserungspotenzial

**Betroffene Issues:** F-06, F-08

**Problem:** Fehlende Bestätigungsdialoge vor kritischen Aktionen (fremde Aufgaben erledigen, Mitglied hinzufügen) begünstigen Fehlbedienungen.

**Empfehlung:** Bestätigungsdialoge vor allen kritischen Aktionen einführen.

---

### H6 – Recognition Rather Than Recall
**Bewertung:** 🟢 Überwiegend eingehalten – kleine Abweichung

**Betroffene Issues:** F-05

**Problem:** Die Bedeutung von "Offene Aufgaben" muss erraten werden, statt klar erkennbar zu sein.

**Empfehlung:** Begriff klären oder durch eine eindeutigere Bezeichnung ersetzen.

---

### H7 – Flexibility and Efficiency of Use
**Bewertung:** 🟢 Eingehalten – keine Verstöße

**Betroffene Issues:** Keine

**Begründung:** Die Anwendung bietet keine offensichtlichen Hindernisse für effizientes Arbeiten.

---

### H8 – Aesthetic and Minimalist Design
**Bewertung:** 🟢 Eingehalten – keine Verstöße

**Betroffene Issues:** Keine

**Begründung:** Das Design wird als ästhetisch und aufgeräumt wahrgenommen.

---

### H9 – Help Users Recognize, Diagnose, and Recover from Errors
**Bewertung:** 🟢 Überwiegend eingehalten – offene Frage

**Betroffene Issues:** Keine

**Begründung:** Fehlermeldungen sind vorhanden.


---

### H10 – Help and Documentation
**Bewertung:** 🟡 Teilweise eingehalten – Verbesserungspotenzial

**Betroffene Issues:** F-09

**Problem:** Die Anwendung bietet keinerlei Hilfetexte oder eine Einführung zur Nutzung.

**Empfehlung:** Kurze Einführungstour (Onboarding) oder kontextsensitive Hilfetexte ergänzen.

---

## Übersicht der Heuristik-Bewertungen

| Heuristik | Bewertung | Issues |
|---|---|---|
| H1 – Visibility of System Status | 🟡 Teilweise | F-01, F-02, F-10 |
| H2 – Match Between System and Real World | 🟢 Überwiegend | F-05 |
| H3 – User Control and Freedom | 🔴 Nicht ausreichend | F-03, F-04, F-06, F-07, F-10 |
| H4 – Consistency and Standards | 🟢 Eingehalten | – |
| H5 – Error Prevention | 🟡 Teilweise | F-06, F-08 |
| H6 – Recognition Rather Than Recall | 🟢 Überwiegend | F-05 |
| H7 – Flexibility and Efficiency of Use | 🟢 Eingehalten | – |
| H8 – Aesthetic and Minimalist Design | 🟢 Eingehalten | – |
| H9 – Help Users Recognize, Diagnose, and Recover from Errors | 🟢 Überwiegend | - |
| H10 – Help and Documentation | 🟡 Teilweise | F-09 |

### Thinking-Aloud-Test-Vorbereitung

1. Einführungstext:
Danke, dass du dir die Zeit nimmst. Wir testen unsere App und nicht dich, deswegen mach dir keine Sorgen es wird kein richtig oder falsch geben und du kannst nichts kaputt machen.
FairTask ist ein Aufgabenplaner für eine WG. Du bekommst gleich 2 Aufgaben, die du in der App erledigen sollst. Es ist wichtig, dass du dabei laut aussprichst, was du denkst, z.B. was du suchst oder tun möchtest oder was dich verwirrt. Während du testest werde ich dir nicht helfen, damit ich an den Stellen wo du hängst mir notieren und das verbessern kann. Wenn du nicht weiter weißt sag einfach bescheid. Es wird nur notiert was in der App passiert, keine persönlichen Daten über dich.
2. Testaufgaben:
    - Aufgabe 1: Einstieg und Aufgabe vertreilen:
    Stell dir vor du willst in deiner neuen WG die Hausarbeiten organisieren. Melde dich zuerst in der App an und erstelle eine Gruppe. Füge deine Mitbewohner zur Gruppe hinzu. Lege dann eine erste Aufgabe an, z.B. “Müll rausbringen” mit einem Fälligkeitsdatum und weise es jemanden zu.
    - Aufgabe 2: Aufgabe erledigen und Punktestand prüfen:
    Erstelle diesmal eine Aufgabe und weise sie dir selbst zu. Markiere die Aufgabe dann in der App als erledigt. Finde dann heraus wie viele Punkte du hast und wie du im Vergleich mit den anderen Mitbewohnern stehst.
3. Ablauf:
    
    
    | Schritt | Inhalt | Dauer |
    | --- | --- | --- |
    | 1 | Begrüßung, Einführungstext | 2 min |
    | 2 | Aufgabe 1 | 5-10 min |
    | 3 | Aufgabe 2 | 5-10 min |
    | 4 | Abschlussgespräch (Fragen) | 5-10 min |
    | 5 | Danke und Verabschiedung | 1 min |
4. Beobachtungskriterien:
    - Erfolg: geschafft, mit Umwegen oder abgebrochen?
    - Zeit: wie lange hat es gedauert?
    - Stockstellen: wo überlegt die Person länger?
    - Fehlklicks: was wird angeklickt, das nicht zum Ziel führt?
    - Erwartungsbrüche: wo sagt die Person, sie hätte was anderes erwartet?
    - Verständnis der Begriffe: sind "Zuständigkeit", "Punkte", "Gruppe" klar?
    - Emotionale Reaktion: Frust, Verwirrung, Überraschung?
    - Wörtliche Zitate: was sagt die Person wörtlich?
5. Abschluss:
Danke dass du dir Zeit genommen hast. Sonst noch welche Fragen?

### Thinking-Aloud-Test 1

#### Beobachtungen

* Die Testperson konnte die Funktion zum Erstellen eines neuen Mitglieds nicht finden.
* Beim Versuch, ein Mitglied hinzuzufügen, wurde die Testperson unerwartet aus dem aktuellen Bereich beziehungsweise der Gruppe herausgeleitet.
* Auf der Homepage wurde eine direkte Möglichkeit zum Erstellen einer neuen Aufgabe erwartet.
* Die Testperson schlug vor, Aufgaben mit einer Checkliste beziehungsweise mehreren Teilaufgaben erweitern zu können.
* Es bestand der Wunsch, Aufgaben bereits einen Tag vorher oder gesammelt für eine gesamte Woche anzeigen zu lassen.
* Die Bedeutung beziehungsweise Darstellung der Kategorie „Offene Aufgaben“ war nicht eindeutig.
* Die Testperson erwartete, dass der Gruppenname anklickbar ist und zu weiteren Gruppeninformationen führt.
* Die Rangliste wurde wahrgenommen beziehungsweise aufgerufen.

#### Erfolg

Die meisten Aufgaben konnten nur mit Umwegen durchgeführt werden. Das Hinzufügen eines Mitglieds führte nicht zum erwarteten Ergebnis und wurde daher nicht erfolgreich abgeschlossen.

#### Stockstellen

* Die Testperson überlegte länger, wo ein neues Mitglied erstellt oder hinzugefügt werden kann.
* Sie suchte auf der Homepage nach einer Möglichkeit, eine neue Aufgabe zu erstellen.
* Bei „Offene Aufgaben“ war nicht sofort verständlich, welche Aufgaben dort angezeigt werden.
* Beim Gruppennamen wurde überlegt, ob dieser als Navigationselement verwendet werden kann.

#### Fehlklicks

* Die Testperson klickte beim Hinzufügen eines Mitglieds auf eine Funktion, durch die sie unerwartet aus dem aktuellen Bereich herausgeleitet wurde.
* Der Gruppenname wurde angeklickt beziehungsweise als anklickbar wahrgenommen, führte jedoch nicht zum erwarteten Ziel.
* Auf der Homepage wurden Elemente nach einer Funktion zum Erstellen einer Aufgabe durchsucht, ohne diese direkt zu finden.

#### Erwartungsbrüche

* Die Testperson erwartete einen gut sichtbaren Button zum Erstellen einer Aufgabe auf der Homepage.
* Sie erwartete, dass der Gruppenname anklickbar ist.
* Beim Hinzufügen eines Mitglieds wurde erwartet, dass die Person zur Gruppe hinzugefügt wird. Stattdessen wurde die aktuelle Ansicht verlassen.
* Die Darstellung der offenen Aufgaben entsprach nicht der Erwartung der Testperson.
* Die Testperson erwartete möglicherweise eine umfangreichere Aufgabenplanung, beispielsweise eine Wochenansicht oder Checklisten innerhalb einer Aufgabe.

#### Verständnis der Begriffe

* Der Begriff „Offene Aufgaben“ war nicht eindeutig verständlich.
* Bei den übrigen Begriffen „Zuständigkeit“, „Punkte“ und „Gruppe“ wurden keine eindeutigen Verständnisprobleme beobachtet.
* Die Bedeutung der Rangliste schien grundsätzlich verständlich zu sein.

#### Emotionale Reaktion

* Beim Hinzufügen eines Mitglieds entstand Verwirrung, da die Aktion ein unerwartetes Ergebnis auslöste.
* Die fehlende Möglichkeit zum direkten Erstellen einer Aufgabe auf der Homepage führte zu Unsicherheit.
* Weitere eindeutige emotionale Reaktionen wurden nicht dokumentiert.

### Thinking-Aloud-Test 2

#### Beobachtungen

* Die Testperson fand die Funktion zum Erstellen einer neuen Aufgabe nicht sofort.
* Das Hinzufügen beziehungsweise Verwalten von Mitgliedern funktionierte wie erwartet.
* Der Name einer Aufgabe wurde zunächst als Name einer Person beziehungsweise als eigener Benutzername interpretiert.
* Die Kategorie „Offene Aufgaben“ war auch für diese Testperson nicht eindeutig verständlich.

#### Erfolg

Die Aufgaben konnten grundsätzlich erfolgreich durchgeführt werden. Beim Erstellen einer Aufgabe waren jedoch Umwege notwendig, da die entsprechende Funktion nicht sofort gefunden wurde.

#### Stockstellen

* Die Testperson suchte länger nach der Funktion zum Erstellen einer neuen Aufgabe.
* Bei der Anzeige des Aufgabennamens entstand Unsicherheit darüber, ob es sich um den Namen der Aufgabe oder den Namen einer Person handelt.
* Die Bedeutung der Kategorie „Offene Aufgaben“ musste länger interpretiert werden.

#### Fehlklicks

* Beim Suchen nach der Funktion zum Erstellen einer Aufgabe wurden zunächst andere Bereiche der Anwendung aufgerufen.
* Weitere konkrete Fehlklicks wurden nicht dokumentiert.

#### Erwartungsbrüche

* Die Testperson erwartete, dass die Funktion zum Erstellen einer Aufgabe deutlicher sichtbar oder schneller erreichbar ist.
* Die Darstellung des Aufgabennamens führte zu einer anderen Interpretation als vorgesehen.
* Die Bezeichnung oder Darstellung von „Offene Aufgaben“ entsprach nicht vollständig der Erwartung der Testperson.

#### Verständnis der Begriffe

* Der Begriff „Offene Aufgaben“ war nicht eindeutig verständlich.
* Der Name einer Aufgabe war visuell nicht klar von einem Benutzernamen zu unterscheiden.
* Beim Mitgliederbereich wurden keine Verständnisprobleme festgestellt.
* Zu den Begriffen „Zuständigkeit“, „Punkte“ und „Gruppe“ wurden keine weiteren Probleme dokumentiert.

#### Emotionale Reaktion

* Beim Suchen nach der Aufgabenerstellung entstand leichte Verwirrung.
* Die missverständliche Darstellung des Aufgabennamens führte zu Unsicherheit.
* Starker Frust oder andere deutliche emotionale Reaktionen wurden nicht beobachtet beziehungsweise nicht dokumentiert.


#### Zusammenfassung der Thinking-Aloud-Tests

Beide Tests zeigen, dass insbesondere die Aufgabenerstellung nicht ausreichend sichtbar ist. Eine deutlich erkennbare Schaltfläche auf der Homepage oder im Aufgabenbereich könnte den Einstieg vereinfachen.

Auch die Kategorie „Offene Aufgaben“ war für beide Testpersonen unklar. Die Bezeichnung sollte überprüft oder durch eine kurze Erklärung ergänzt werden. Alternativ könnte eine eindeutigere Bezeichnung wie „Noch zu erledigen“ verwendet werden.

Weitere Probleme betrafen die Mitgliederverwaltung, die Klickbarkeit des Gruppennamens und die visuelle Unterscheidung zwischen Aufgaben- und Benutzernamen. Zusätzlich wurden eine Wochenansicht und Checklisten innerhalb von Aufgaben als mögliche Erweiterungen vorgeschlagen.

### Accessibility Evaluation

#### Vorgehensweise

Die Anwendung wurde mit dem Android Accessibility Scanner untersucht. Dabei wurden zwölf verschiedene Screens beziehungsweise Zustände der Anwendung überprüft.

Der Scanner untersuchte insbesondere:

* fehlende oder unverständliche Labels für Screenreader
* zu kleine Touch-Ziele
* doppelte Objektbeschreibungen
* sichtbare Texte, die nicht vollständig im Accessibility-Label enthalten sind

Die gefundenen Hinweise wurden anschließend zusammengefasst. Wiederkehrende Hinweise wurden nicht für jeden Screen einzeln aufgeführt.

#### Ergebnisse des Accessibility Scanners

| Problem                                      | Betroffene Screens  | Beobachtung                                                                                                                | Mögliche Auswirkung                                                                                                                                                                | Verbesserungsvorschlag                                                                                                                                                                                                  |
| -------------------------------------------- | ------------------- | -------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Fehlende Objektlabels                        | Homepage, Edit Task, Ranking | Mehrere interaktive Elemente besitzen möglicherweise kein für die Sprachausgabe lesbares Label.                            | Personen, die einen Screenreader verwenden, können möglicherweise nicht erkennen, welche Funktion ein Element besitzt.                                                             | Icon-Schaltflächen und andere interaktive Elemente könnten eindeutige Labels wie „Vorheriger Tag“, „Nächster Tag“, „Zurück“ oder „Aufgabe erstellen“ erhalten.                                                          |
| Zu kleine Touch-Ziele                        | Edit Task                  | Ein anklickbares Element besitzt nur eine Höhe von 36 dp. Drei weitere Elemente sind jeweils nur 40 × 40 dp groß.          | Die Elemente können für Personen mit motorischen Einschränkungen schwerer zu treffen sein.                                                                                         | Die anklickbaren Flächen könnten auf mindestens 48 × 48 dp vergrößert werden. Die sichtbaren Icons müssten dafür nicht zwingend größer werden.                                                                          |      |
| Sichtbarer Text fehlt im Accessibility-Label | Task Screen               | Der sichtbare Text „Open“ ist nicht im Bedienungshilfen-Label enthalten.                                                   | Die vorgelesene Beschreibung stimmt nicht vollständig mit dem sichtbaren Inhalt überein. Dies kann besonders bei gemeinsamer Nutzung von Screenreader und Anzeige verwirrend sein. | Das Accessibility-Label könnte den sichtbaren Text enthalten oder durch eine eindeutige deutsche Beschreibung wie „Offene Aufgaben“ ersetzt werden.                                                                     |
| Technische ID im sichtbaren Text             | Gruppen Screen        | Der Scanner erkennt die sichtbare Zeichenfolge „ID: ACX3Uqq7luWWbrpFCHaz“, die nicht im Accessibility-Label enthalten ist. | Eine technische Datenbank-ID ist für Nutzende in der Regel nicht verständlich und kann bei der Sprachausgabe unnötig vorgelesen werden.                                            | Die technische ID könnte in der Benutzeroberfläche ausgeblendet oder durch eine verständliche Gruppenbezeichnung ersetzt werden. Falls sie angezeigt werden muss, sollte das Label den Inhalt verständlich beschreiben. |
| Name fehlt im Accessibility-Label            | Erledigte Aufgaben                  | Der sichtbare Name „Antenin“ ist nicht vollständig im Bedienungshilfen-Label enthalten.                                    | Der sichtbare und der vorgelesene Inhalt stimmen möglicherweise nicht überein.                                                                                                     | Das Label könnte den Namen sowie seine Bedeutung enthalten, beispielsweise „Antenin, Gruppenmitglied“.                                                                                                                  |

#### Fehlende Objektlabels

Der häufigste Hinweis des Accessibility Scanners waren fehlende Objektlabels. Dieser Hinweis trat auf mehreren Screens jeweils an ähnlichen Positionen auf. Es handelt sich dabei um wiederkehrende Icon-Schaltflächen, beispielsweise Pfeile zur Navigation oder Zurück-Schaltflächen.

Ohne ein verständliches Label könnte ein Screenreader nur „Schaltfläche“ oder keine sinnvolle Beschreibung ausgeben. Dadurch wäre nicht erkennbar, welche Aktion durch das Element ausgeführt wird.

Eine mögliche Verbesserung wäre die Verwendung konkreter Beschreibungen wie:

* „Vorheriger Tag“
* „Nächster Tag“
* „Zurück“
* „Aufgabe erstellen“
* „Mitglied hinzufügen“

#### Touch-Zielgrößen

Auf Screen 3 meldete der Scanner vier zu kleine Touch-Ziele. Ein Element besaß lediglich eine Höhe von 36 dp. Drei weitere Elemente hatten eine Größe von jeweils 40 × 40 dp.

Der Scanner empfiehlt für diese Elemente eine Größe von mindestens 48 × 48 dp. Größere anklickbare Flächen könnten die Bedienung für Personen mit eingeschränkter Feinmotorik erleichtern.

#### Sichtbarer und vorgelesener Text

Auf mehreren Screens stellte der Scanner fest, dass sichtbarer Text nicht im Accessibility-Label enthalten war. Dies betraf unter anderem:

* „Open“
* einen Mitgliedsnamen
* eine technische Gruppen-ID

Wenn sichtbarer und vorgelesener Inhalt voneinander abweichen, kann dies zu Verwirrung führen. Die Labels sollten deshalb den sichtbaren Inhalt enthalten oder eine gleichwertige, verständlichere Beschreibung verwenden.

Bei der technischen ID ist zusätzlich zu prüfen, ob diese überhaupt für Nutzende sichtbar sein muss. Eine automatisch erzeugte Datenbank-ID besitzt für die normale Bedienung wahrscheinlich keinen Mehrwert.

#### Zusammenfassung

Der Accessibility Scanner zeigte vor allem Probleme bei der semantischen Beschriftung von Elementen. Viele interaktive Elemente besitzen möglicherweise kein eindeutiges Label oder ihre vorgelesene Beschreibung stimmt nicht vollständig mit dem sichtbaren Text überein.

Zusätzlich wurden auf einem Screen mehrere zu kleine Touch-Ziele erkannt. Wiederkehrende Namen und technische IDs könnten bei der Nutzung eines Screenreaders ebenfalls unverständlich sein.

Die wichtigsten Verbesserungspotenziale sind:

1. Icon-Schaltflächen und interaktive Elemente eindeutig beschriften.
2. Touch-Ziele auf mindestens 48 × 48 dp vergrößern.
3. Gleiche Namen durch zusätzlichen Kontext unterscheidbar machen.
4. Sichtbaren und vorgelesenen Text aufeinander abstimmen.
5. Technische IDs aus der regulären Benutzeroberfläche entfernen oder verständlicher darstellen.

### Cognitive Walkthrough
Beim Cognitive Walkthrough wurden zwei zentrale Nutzungsszenarien der Anwendung schrittweise untersucht. Dabei wurde aus Sicht einer neuen Nutzerin beziehungsweise eines neuen Nutzers geprüft, ob das jeweilige Ziel verständlich ist, die notwendigen Bedienelemente gefunden werden und das System ausreichendes Feedback über den Erfolg einer Aktion gibt.

#### Aufgabe erstellen
* Handlungsschritte
    - Die Anwendung wird gestartet und ein Benutzerkonto erstellt.
    - Über die Navigation wird die Gruppenübersicht geöffnet.
    - Die Schaltfläche zum Erstellen einer neuen Aufgabe wird ausgewählt.
    - Die erforderlichen Informationen werden eingegeben und die Aufgabe wird gespeichert.

* Feedback
    - Die Aufgabe hat er schnell erfüllt 
    - Keine Verständnisprobleme mit Symbolen und Texte
    - Designfarben hat positive Auswirkung auf User Experience
    - Schnelle Orientierung

#### Aufgabe aktualisieren
* Handlungsschritte
    - Auf dem Startbildschirm wird über die Datumsauswahl der entsprechende Tag aufgerufen.
    - Die gewünschte Aufgabe wird aus der Aufgabenliste ausgewählt.
    - In der Detailansicht wird die Aufgabe über die entsprechende Schaltfläche als erledigt markiert.
    - Der Status der Aufgabe wird aktualisiert und in Firebase gespeichert.

* Feedback
    - Die Aufgabe konnte über die Datumsauswahl schnell gefunden werden.
    - Keine Verständnisprobleme mit Symbolen und Texte
    - Schnelle Orientierung
    - Kalender auf dem Startbildschirm mit Auflistung der Aufgaben nach Datum verbessert die Usability

#### Verbesserungsvorschläge
Zusätzlich wurde eine zentrale Übersicht vorgeschlagen, in der Nutzer:innen alle ihnen zugewiesenen Aufgaben unabhängig vom ausgewählten Datum einsehen können. Außerdem sollten erfolgreiche oder folgenreiche Aktionen durch eine Snackbar, einen Bestätigungsdialog oder eine Undo-Funktion deutlicher kommuniziert werden.

#### Fazit
Die untersuchten Abläufe waren grundsätzlich verständlich und konnten ohne größere Schwierigkeiten durchgeführt werden. Besonders die Datumsauswahl und die klare Gestaltung der Bedienelemente unterstützten die Orientierung. Verbesserungspotenzial besteht vor allem bei der Übersicht über die eigenen Aufgaben sowie beim Feedback nach dem Erstellen oder Abschließen einer Aufgabe.

## Severity
Die kritischsten Probleme betreffen die Kontrolle über folgenreiche Aktionen und die Auffindbarkeit zentraler Funktionen.

### Hohe Priorität

* **F-03 – Kein Rückgängigmachen beim Erledigen von Aufgaben:** Eine versehentlich abgeschlossene Aufgabe kann nicht unmittelbar wiederhergestellt werden.
* **F-06 – Fremde Aufgaben ohne Bestätigung erledigbar:** Nutzer:innen können Aufgaben anderer Personen unbeabsichtigt abschließen. Dies kann den Aufgabenstatus und die Punktevergabe verfälschen.
* **Aufgabenerstellung schwer auffindbar:** Beide Thinking-Aloud-Tests zeigten, dass die Funktion zum Erstellen einer Aufgabe nicht sofort gefunden wurde. Da dies eine zentrale Funktion der App ist, sollte sie leichter erreichbar sein.

### Mittlere Priorität

* **Unklare Bezeichnung „Offene Aufgaben“:** Der Begriff wurde von beiden Testpersonen nicht eindeutig verstanden.
* **Fehlende Bestätigungen und Undo-Funktionen:** Mehrere Aktionen geben kein ausreichendes Feedback oder können nicht rückgängig gemacht werden.
* **Probleme bei der Mitgliederverwaltung:** Das Hinzufügen eines Mitglieds führte bei einer Testperson zu einem unerwarteten Ergebnis.
* **Fehlende Accessibility-Labels:** Mehrere interaktive Elemente sind für Screenreader möglicherweise nicht eindeutig verständlich.
* **Zu kleine Touch-Ziele:** Einzelne Bedienelemente unterschreiten die empfohlene Mindestgröße von 48 × 48 dp.

### Niedrige Priorität

* **Fehlende Hilfe und Einführung:** Eine kurze Einführung könnte neuen Nutzer:innen die Orientierung erleichtern.
* **Gruppenname wirkt anklickbar:** Die Darstellung erzeugte bei einer Testperson eine falsche Erwartung.
* **Aufgaben- und Benutzernamen sind nicht immer klar unterscheidbar.**

## Suggested Improvements
Aus den Ergebnissen der verschiedenen Evaluationsmethoden ergeben sich folgende Verbesserungsvorschläge:

1. **Aufgabenerstellung sichtbarer machen:** Eine deutlich erkennbare Schaltfläche sollte direkt auf der Startseite oder zentral im Aufgabenbereich angeboten werden.
2. **„Offene Aufgaben“ umbenennen:** Eine eindeutigere Bezeichnung wie „Unzugewiesene Aufgaben“ oder „Verfügbare Aufgaben“ sollte verwendet werden.
3. **Kritische Aktionen absichern:** Vor dem Abschließen fremder Aufgaben sollte eine Bestätigung erforderlich sein.
4. **Undo-Funktionen ergänzen:** Das Erledigen, Zuweisen oder Löschen einer Aufgabe sowie das Hinzufügen eines Mitglieds sollte unmittelbar rückgängig gemacht werden können.
5. **Mitgliederverwaltung überarbeiten:** Das Hinzufügen eines Mitglieds sollte einen eindeutigen Ablauf besitzen und nicht unerwartet die aktuelle Ansicht verlassen.
6. **Eigene Aufgaben übersichtlicher darstellen:** Eine zentrale Ansicht sollte alle einem Nutzer zugewiesenen Aufgaben unabhängig vom ausgewählten Datum anzeigen.
7. **Accessibility verbessern:** Interaktive Elemente sollten eindeutige semantische Labels und Touch-Ziele von mindestens 48 × 48 dp erhalten.
8. **Technische Informationen ausblenden:** Automatisch erzeugte Datenbank-IDs sollten nicht in der regulären Benutzeroberfläche angezeigt werden und könnten durch selbst erstellte IDs ersetzt werden
9.  **Bezeichnungen visuell unterscheiden:** Aufgabenname, Benutzername und Zuständigkeit sollten durch Beschriftungen oder eine klarere Anordnung unterscheidbar sein.
10. **Kurze Einführung anbieten:** Ein Onboarding oder kontextsensitive Hilfetexte könnten neuen Nutzer:innen die wichtigsten Bereiche erklären.