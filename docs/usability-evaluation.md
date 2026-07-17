# Usability Evaluation

## Evaluation Method
Which evaluation methods did you use?
### Heuristic Evaluation
- **Evaluators:** Solo
- **Screens evaluated:** Groupscreen,Mitgliedersscreen,Rankingscreen,Aufgabenscreens(Offene,Zugewiesene,Erledigte),
- **Heuristics applied:** Nielsen's 10 Usability Heuristics


## Test Setup
Describe the test setup.

## Tasks
Which tasks did participants perform?

## Findings

## Findings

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

**Betroffene Issues:** F-03, F-04, F-06, F-10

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
In diesen Teil der Usability Evaluation bekommt der User 2 Aufgaben, die er eigenständig bearbeitet ohne Hilfestellung und Erläuterungen. Ziel von Cognitive Walkthrough ist es, Feedback zu sammeln in Bezug auf User Experience und Usability. 

#### Aufgabe erstellen
* Handlungsschritte
    - Er startet die App und erstellt einen Benutzer
    - In die Navigation klickt er auf den Gruppe Button
    - Er klickt auf den Button für neue Aufgabe
    - In dem Screen für Erstellen einer neuen Aufgabe hat der User die Aufgabe erstellt

* Feedback
    - Die Aufgabe hat er schnell erfüllt 
    - Keine Verständnisprobleme mit Symbolen und Texte
    - Designfarben hat positive Auswirkung auf User Experience
    - Schnelle Orientierung

#### Aufgabe aktualisieren
* Handlungsschritte
    - Den gesuchten Tag in dem Kalender mit Übersicht von Aufgaben einblenden und die Aufgabe anklicken
    - In dem Task Screen mit Informationen klickt er auf den Check Button
    - Er aktualisiert die Aufgabe
    - Informationen werden in Firebase aktualisiert

* Feedback
    - Die Aufgabe hat er schnell erfüllt
    - Keine Verständnisprobleme mit Symbolen und Texte
    - Schnelle Orientierung
    - Kalender auf dem Startbildschirm mit Auflistung der Aufgaben nach Datum verbessert die Usability

#### Verbesserungsvorschläge
Der User will eine Übersicht zu seinen Aufgaben haben.

#### Fazit
Der User fiel die Orientierung in der App leicht und hat die Aufgaben schnell erfüllt. Dies verdeutlicht eine hervorragende App Architektur. Das Verständnis für Symbole und Texte wird hervorragend vermittelt. Das Ergebnis der Evaluation entspricht unseren Erwartungen.

### Bericht
In den Evaluation Bericht werden Ergebnisse aus Heuristische Evaluation, Accessibility Evaluation, Thinking Aloud Test und Cognitive Walkthrough dargestellt. 

### Heuristische Evaluation
Für die heuristische Evaluation wurde unsere App auf Nielsens Heuristiken geprüft. In der Bewertung wurden 6 von 10 Heuristiken eigehalten. 3 von 10 Heuristiken wurden teilweise eingehalten. Nur eine Heuristik wurde nicht eingehalten. 

Für die Einhaltung der Heuristik „Visibility of System Status“ sollten User ein Feedback von System erhalten, nachdem eine Aktion ausgeführt wurde. Das Feedback hilft Usern ihre nächsten Schritte zu planen. Nach der Bewertung hat die App Verbesserungspotenzial. Wenn User Informationen zu einer Aufgabe ändern, bekommen User im Anschluss ein Feedback. Wenn neue User hinzugefügt werden, bekommen User im Anschluss ein Feedback. Allerdings sollten User Feedback bekommen, nachdem sie eine Aufgabe zugewiesen bekommen, Aufgaben erstellt wurden und Aufgaben als erledigt markieren.

Die Heuristik „Match Between System and Real World“ wird eingehalten. Es sollten ausdrucksstarke Begriffe für Konzepte genutzt werden. Der Begriff „Offene Aufgaben“ heißt „nicht zugewiesene Aufgaben“ und bedeutet, das es Aufgaben sind, das noch keinem User zugewiesen wurden. Da der Begriff „Offene Aufgaben“ nicht richtig verstanden wurde, sind alternative Ausdrücke vorteilhaft.

Die Heuristik „User Control and Freedom“ wird nicht eingehalten, da Usern die Bestätigungsmöglichkeiten fehlen. Interaktionen von Usern brauchen Bestätigungen, da kritische Operationen irreversibel sind, zum Beispiel können nach Löschoperationen Aufgaben nicht wiederhergestellt werden. Für viele Operationen ist ein Bestätigungsdialog vorteilhaft.

Die Heuristik „Consistency and Standard“ wird eingehalten, da Bedienelemente, Symbole und Begriffe innerhalb der Anwendung konsistent genutzt werden.

Für die Einhaltung der Heuristik „Error Prevention“ soll die Anwendung Usern vor Ausführung kritischer Aktionen Bestätigungsdialoge anzeigen.

Die Heuristik „Recognition Rather than Recall“ wird eingehalten. Die Anwendung benutzt ausdrucksstarke Begriffe für Konzepte.

Die Heuristik „Flexibility and Efficiency of Use“ wird eingehalten.

Die Heuristik „Aesthetic and Minimalist Design“ wird eingehalten, da in die App relevante Bedienelemente integriert sind. Das App Design wirkt minimalistisch und ästhetisch.

Die Heuristik „Help Users Recognize, Diagnose, and Recover from Errors“ wird eingehalten, da Usern bei Problemen Fehlermeldungen angezeigt werden.

Für die Einhaltung der Heuristik „Help and Documentation“ sollten Usern Hilfetexte angezeigt oder eine Einführung zur optimalen Nutzung der App angezeigt werden.

### Accessiblity Evaluation
Für die Accessiblity Evaluation wurde mit dem Android Accessibility Scanner den Zustand der Anwendung überprüft. Das Ergebnis des Accessiblity Scanners zeigt Probleme, die nachfolgend erklärt werden. 

In der Anwendung sollten interaktive Elemente eindeutige Labels haben. In den Kalender sind Labels, beispeilsweise „Vorheriger Tag“, „Nächster Tag“, „Zurück“, „Aufgabe erstellen“ und „Mitglied hinzufügen“ vorteilhaft. Dies begünstigt die Bedienung der Anwendung mit Screenreader. 

Die Anwendung hat an einem Screen kleine Touch Elemente. Dies hat zur Folge, das für User mit motorischen Einschränkungen shwierig wird auf kleinere Touch Elemente zu klicken. Allerdings ist die Betrachtung, ob Touch Elemente zu klein sind subjektiv. 
Außerdem erfordert die Nutzung von gößeren Touch Elementen die Entwicklung eines neuen Designs.

Für den Screenreader braucht die Anwendung einen Bedienungshilfen-Label für den sichtbaren Text „Open“. Dies begünstigt die Nutzung der Anwendung mit Screenreader.

Der Name des User sollte einen dazugehörigen Bedienungshilfen-Label enthalten. 
Die Technische ID sollte aus Benutzeroberfläche entfernt werden, da dies für User nicht wichtig sind und keine negative Auswirkung auf die User Experience hat.

### Thinking Aloud Test
Für den Thinking Aloud Test durften 2 Personen die Anwendung testen. Die Ergebnisse des Thinking Aloud Tests werden kurz zusammengefasst.

- Verbesserungsvorschläge
    - Mithilfe einer neuen Methode sollen neue Aufgabe auf den Startbildschirm erstellt werden
    - Unterteilung von Aufgaben in Teilaufgaben mit chronologischer Reihenfolge
    - Mehrere Einstellungsmöglichkeiten für den Kalender
        -  Aufgaben für die Kalenderwoche als Auflistung anzeigen und Aufgaben vom nächsten Tag vorher anzeigen
    - Der Begriff „Offene Aufgaben“ sollte durch ausdrucksstarken Begriff ersetzt werden
    - Der User bekommt nach Klick auf den Gruppennamen Informationen zu Status, Mitgliedern und Aufgaben

### Cognitive Walkthrough
In diesen Teil der Usability Evaluation bekommt der User 2 Aufgaben, die er eigenständig bearbeitet ohne Hilfestellung und Erläuterungen. Ziel von Cognitive Walkthrough ist es, Feedback zu sammeln in Bezug auf User Experience und Usability.

Die Ergebnis der Evaluation des Cognitive Walkthrough entpricht den Erwartungen. Für den Test hat der User die Aufgabe bekommen eine Aufgabe zu erstellen und im nächsten Schritt Beschreibung und Titel zu ändern. Dabei fiel ihm die Orientierung in der App leicht, die Aufgaben wurden schnell erfüllt. 

#### Positive Anmerkungen
- Die Testperson lobte das App Design
- Das Konzept vom Kalender

#### Verbesserungsvorschläge
- Screen mit Liste von eigenen Aufgaben


Die Heuristik
## Severity
Which problems are most critical?

## Suggested Improvements
How could the interface be improved?