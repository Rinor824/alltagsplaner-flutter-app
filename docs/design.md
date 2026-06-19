# Design

## Schrift

 Für unsere Projekt App eignet sich Roboto sehr gut, da Roboto modern wirkt und außerdem auf dem Smartphone Display eine hohe Lesbarkeit aufweist. 


## Schriftfarbe

Für den Hellmodus

   - Haupttext / Überschriften: Ein dunkles Anthrazit

   - Fließtext / Details: Ein mittleres Dunkelgrau, um visuelle Hierarchie zu schaffen

   - Hintergrund: Ein sanftes Off-White

Für den Dunkelmodus

   - Haupttext: Ein weiches, helles Grau

   - Hintergrund: Ein tiefes Dunkelgrau, kein reines Schwarz

Akzentfarben für deine Kernkonzepte

   - Fortschritt/Erledigt: Ein ruhiges, gedecktes Grün, signalisiert Erfolg

   - Wichtig / Deadline droht: Orange, das erinnert, ohne Panik auszulösen

   - Abhängigkeiten: Ein klares, fokussiertes Blau, das für den Kommunikationskanal und neue Aufgabenbereitschaft genutzt wird

## Paper Prototypes

### Prototyp 1

![Paperprototyp 1](PP1.jpg) 

In diesem ersten Entwurf liegt der Fokus auf der Aufteilung in eine Gruppenübersicht und eine zeitlich sortierte To-do-Liste. Hier haben wir bereits mit einklappbaren Drop-down-Menüs für die Gruppen gearbeitet, während neue Aufgaben über ein detailliertes Formular mit einem Punktesystem angelegt werden.

---

### Prototyp 2

![Paperprototyp 2](PP2-1.png)
![Paperprototype 2.1](PP2-2.png)

Dieser separate Ansatz wurde speziell für den WG-Alltag entworfen und führt eine feste, dreiteilige Navigation am unteren Bildschirmrand ein. Die Aufgaben werden hier nicht nach Tagen, sondern nach Kategorien wie „Dringend & Fokus“ oder „Quick Wins“ sortiert. Zudem gibt es eine Kalenderleiste am oberen Rand sowie eine Fairness-Statistik für die Gruppenmitglieder.

---

### Paperprototyp Final

![Paperprototype Final](PPFScreens.jpg)
![Paperprototype Final2](PPF1.jpg)
![Paperprototype Final3](PPF2.jpg)
![Paperprototype Final1](PPF.png)

Für das finale Design haben wir Elemente aus beiden Konzepten kombiniert. Die App übernimmt die strukturierte Bottom-Navigation und die Kalenderübersicht aus dem zweiten Entwurf. Gleichzeitig sorgen die einklappbaren Drop-down-Listen aus dem ersten Konzept dafür, dass die Aufgaben und Rankings übersichtlich bleiben. Ergänzt wurde das Ganze durch eine Fortschrittsanzeige und ein Einstellungsmenü.

> **Designentscheidung:** Wir haben uns für diese Kombination entschieden, weil der Mix aus der dreiteiligen Navigation und den einklappbaren Menüs die beste Balance zwischen einer schnellen Bedienung und einer aufgeräumten Benutzeroberfläche bietet.
### Tasks

#### Aufgabe 1: Wiederkehrende WG-Aufgabe organisieren
In eurer WG soll der Müll rausgebracht werden. Lege diese Aufgabe so an das für die WG klar ist, wer aktuell dafür verantwortlich ist.

#### Aufgabe 2: Aktuellen Stand der WG-Aufgaben prüfen
Du möchtest wissen, welche WG-Aufgaben diese Woche noch offen sind und welche bereits erledigt wurden. Verschaffe dir einen Überblick über den aktuellen Aufgabenstand in der WG.

#### Aufgabe 3: Ranking und Beteiligung vergleichen
In deiner WG gibt es Diskussionen darüber, ob sich alle ungefähr gleich viel beteiligen. Prüfe anhand der App, wie die Aufgaben aktuell verteilt sind und wie die einzelnen WG-Mitglieder im Ranking abschneiden.

## Prototype Evaluation

### Prototypen
2 ganz verschiedene Prototypes unserer App mit unterschiedlichem Layout. Beide Prototypen wurden mit Stift gezeichnet. Für beide Prototypen wurden alle Screens gezeichnet.

### Testdurchführung & Abläufe
Unser App-Tester hat 3 Aufgaben bekommen, das unsere Prototypen auf Usability prüft. Die Aufgabe an unsere App-Tester war, mit möglichst wenigen Klicks die Aufgabe zu erfüllen. Die erste Aufgabe war es, eine Aufgabe in unserer App zu erstellen. Die zweite Aufgabe sich einen Überblick zu bekommen, wie viele Aufgaben bereits in einer WG abgeschlossen wurden und welche noch offen sind. Die dritte Aufgabe war, das Ranking aller Mitglieder der WG anzugucken. Das Ranking richtet sich an den erledigten Aufgaben und den dadurch vergebenen Punkten.

### Ergebnisse & Beobachtungen
Die Ergebnisse sind erwartungsgemäß sehr positiv. Beide Prototype waren intuitiv. Aufgaben wurden in wenigen Klicks gelöst. Es gab keine Schwierigkeiten sich in der App zurecht zufinden. Alle Konzepte wurden verstanden.

### Verbesserungsideen
In unserem finalen Prototypen haben Shortcuts implementiert, so können User direkt zum Ziel ohne unnötige Navigationswege, zum Beispiel von Home Screen aus, kann der User direkt zu Screen mit den Aufgaben mit nur einem Klick.

## Figma Prototype
![Prototypen und Flüsse](image-2.png) ![Komponenten](image-1.png)

## Design Decisions
Für das Design wurde ein klarer, ruhiger und alltagstauglicher Stil gewählt, da die App regelmäßig im WG-Alltag genutzt werden soll. Die Oberfläche soll nicht überladen wirken, sondern schnell verständlich machen, welche Aufgaben offen, erledigt oder dringend sind.

Als Schriftart wurde Roboto gewählt, da sie auf Smartphone-Displays gut lesbar ist und modern wirkt. Für den Hellmodus wird ein sanfter Off-White-Hintergrund verwendet, damit die App weniger hart wirkt als bei einem rein weißen Hintergrund. Haupttexte und Überschriften werden in dunklem Anthrazit dargestellt, während Details und Zusatzinformationen in einem mittleren Dunkelgrau erscheinen. Dadurch entsteht eine klare visuelle Hierarchie.

Die Akzentfarben wurden bewusst nach Bedeutung ausgewählt. Grün steht für erledigte Aufgaben und Fortschritt. Orange wird für wichtige Aufgaben oder nahende Deadlines verwendet. Blau wird für Informationen, Abhängigkeiten und kommunikative Elemente genutzt. Dadurch können Nutzer den Status einer Aufgabe schneller erkennen.

Viele Inhalte werden als Karten dargestellt, zum Beispiel Gruppen, Aufgaben oder Ranking-Einträge. Diese Entscheidung wurde getroffen, weil Karten auf mobilen Geräten übersichtlich sind und einzelne Inhalte klar voneinander trennen. Die Bottom Navigation bleibt auf den Hauptseiten gleich, damit Nutzer schnell zwischen Startseite, Gruppen und Einstellungen wechseln können.

Das Ranking wurde als eigenes wichtiges Element gestaltet, da es ein zentrales Merkmal der App ist. Dabei liegt der Fokus nicht darauf, einzelne Personen negativ darzustellen, sondern die Beteiligung innerhalb der WG sichtbar und vergleichbar zu machen.

## HCI Principles
Bei der Gestaltung des Prototyps wurden mehrere HCI-Prinzipien berücksichtigt.

Ein wichtiges Prinzip ist Konsistenz. Wiederkehrende Elemente wie Navigation, Buttons, Karten und Eingabefelder sehen auf allen Screens ähnlich aus. Dadurch müssen Nutzer nicht auf jeder Seite neu lernen, wie die App funktioniert.

Außerdem wurde auf Sichtbarkeit des Systemstatus geachtet. Aufgaben werden klar als offen, erledigt oder dringend dargestellt. Durch Farben und Statusanzeigen können Nutzer schnell erkennen, welche Aufgaben noch ausstehen und welche bereits abgeschlossen wurden.

Auch Wiedererkennung statt Erinnerung spielt eine Rolle. Nutzer müssen sich nicht merken, wer für welche Aufgabe zuständig ist oder welche Aufgaben offen sind, da diese Informationen direkt in der Aufgabenübersicht, Gruppenansicht und Ranking-Ansicht sichtbar gemacht werden.

Das Prinzip der Fehlervermeidung wurde bei Formularen wie „Neue Aufgabe“ und „Neue Gruppe“ berücksichtigt. Eingabefelder, Auswahlmöglichkeiten und klare Aktionen sollen verhindern, dass Nutzer wichtige Informationen vergessen oder Aufgaben unklar angelegt werden.

Zusätzlich wurde auf eine klare visuelle Hierarchie geachtet. Wichtige Informationen wie Aufgabentitel, Verantwortliche, Status und Deadlines werden stärker hervorgehoben als Detailinformationen. Dadurch können Nutzer die wichtigsten Inhalte schneller erfassen.

Die App unterstützt außerdem Effizienz der Nutzung. Häufige Aktionen wie das Anzeigen offener Aufgaben, das Erstellen neuer Aufgaben und das Prüfen der Beteiligung sind über wenige Schritte erreichbar. Das ist besonders wichtig, da die App im Alltag schnell und unkompliziert genutzt werden soll.