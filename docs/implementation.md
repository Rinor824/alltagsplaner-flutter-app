# Implementation

## Code Freeze
 Code Freeze ist am 13.07.2026

## Firestore Datenstruktur
Für die App werden drei grundlegende Firestore Collections geplant: users, groups und tasks. Diese Struktur soll Nutzerprofile, WG-Gruppen und Aufgaben abbilden.

### Collection: users

Die Collection users speichert die Nutzerprofile der App.

Geplante Felder:

- name: Profilname des Nutzers
- points: Punkte des Nutzers für das Ranking
- groupIds: Liste der Gruppen, in denen der Nutzer Mitglied ist
- createdAt: Zeitpunkt der Erstellung des Nutzers

Ein Nutzer kann Mitglied in einer oder mehreren Gruppen sein. Die Verbindung zu Gruppen wird über die gespeicherten Gruppen-IDs hergestellt.

### Collection: groups

Die Collection groups speichert die Gruppen bzw. WGs.

Geplante Felder:

- name: Name der Gruppe
- memberIds: Liste der Nutzer-IDs, die Mitglied der Gruppe sind
- joinCode: Code, über den neue Nutzer der Gruppe beitreten können
- createdAt: Zeitpunkt der Erstellung der Gruppe

Eine Gruppe kann mehrere Nutzer enthalten. Die Mitglieder werden über ihre Nutzer-IDs in memberIds referenziert.

### Collection: tasks

Die Collection tasks speichert die Aufgaben der Gruppen.

Geplante Felder:

- title: Titel der Aufgabe
- description: Beschreibung der Aufgabe
- groupId: ID der Gruppe, zu der die Aufgabe gehört
- assignedUserId: ID des Nutzers, dem die Aufgabe zugewiesen ist
- createdByUserId: ID des Nutzers, der die Aufgabe erstellt hat
- isCompleted: Status, ob die Aufgabe erledigt wurde
- dueDate: Deadline der Aufgabe
- points: Punkte, die für die Aufgabe vergeben werden
- repeatType: Wiederholungsart der Aufgabe, z. B. none, daily, weekly oder monthly
- createdAt: Zeitpunkt der Erstellung der Aufgabe
- completedAt: Zeitpunkt der Erledigung, falls die Aufgabe abgeschlossen wurde

Eine Aufgabe gehört genau zu einer Gruppe und kann einem Nutzer zugewiesen werden. Nach Abschluss der Aufgabe können die Punkte dem zugewiesenen Nutzer für das Ranking gutgeschrieben werden.

### Beziehungen

Firestore verwendet keine klassischen relationalen Tabellen. Beziehungen werden deshalb über IDs abgebildet.

Ein Nutzer kann über groupIds mit Gruppen verbunden werden. Eine Gruppe speichert ihre Mitglieder über memberIds. Aufgaben werden über groupId einer Gruppe zugeordnet und über assignedUserId einem Nutzer zugewiesen.

Aufgaben-IDs werden nicht zusätzlich in Nutzern oder Gruppen gespeichert, da Aufgaben über ihre Felder groupId und assignedUserId gesucht werden können. Dadurch wird vermieden, dass dieselben Beziehungen doppelt gepflegt werden müssen.

## Architecture Overview - Daniel
Explain the structure of the app.
grobes Uml diagramm nicht perfekt

## Main Features - Michi
Describe the implemented MVP features.
Erkläre was umgesetzt wurde und was nicht

## Navigation - Rinor
 Mit Powerpoint und Pfeilen, Bild hier rein

## State Management - Michi
Explain how state is handled.

## Technical Challenges - Inam
Describe technical challenges and solutions.