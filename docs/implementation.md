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

## Architekturübersicht

Die Anwendung verwendet eine schichtbasierte Architektur. Die verschiedenen Verantwortlichkeiten sind auf Modelle, States, Repositories, Services, Screens und wiederverwendbare Widgets verteilt.

### Aufbau der Anwendung

* **Screens** stellen die verschiedenen Seiten der Anwendung dar, zum Beispiel den HomeScreen, GroupScreen, SettingsScreen oder TaskScreen.
* **Widgets** enthalten wiederverwendbare UI-Komponenten wie TaskCards, Datumsauswahl oder Aufgabenlisten.
* **States** verwalten den aktuellen Zustand der Anwendung und informieren die Benutzeroberfläche über Änderungen. Für das State Management wird das Provider-Paket verwendet.
* **Models** definieren die wichtigsten Datenstrukturen der Anwendung, zum Beispiel Benutzer, Gruppen und Aufgaben.
* **Repositories** bilden eine Zwischenschicht zwischen dem State und der Datenquelle.
* **Services** kommunizieren direkt mit externen Systemen. Der `FirestoreService` übernimmt dabei die Kommunikation mit Firebase Firestore.

Die Benutzeroberfläche greift nicht direkt auf Firebase zu. Stattdessen verwendet ein Screen oder Widget eine State-Klasse. Diese State-Klasse nutzt ein Repository, welches anschließend über den `FirestoreService` auf Firebase zugreift.

Durch diese Trennung ist die Anwendung übersichtlicher, leichter wartbar und einzelne Bestandteile können einfacher ausgetauscht oder getestet werden.

### Datenfluss

Ein typischer Ablauf beim Laden von Aufgaben sieht so aus:

1. Ein Screen greift über Provider auf den `TaskState` zu.
2. Der `TaskState` fordert die Aufgaben beim `TaskRepository` an.
3. Das `TaskRepository` verwendet den `FirestoreService`.
4. Der `FirestoreService` lädt die Daten aus Firebase Firestore.
5. Die geladenen Daten werden in `Task`-Objekte umgewandelt.
6. Der State informiert die Benutzeroberfläche über die Änderung.
7. Die Aufgabenliste wird automatisch aktualisiert.

### Vereinfachtes UML-Diagramm

```mermaid
classDiagram
    class Screen {
        HomeScreen
        GroupScreen
        TaskScreen
        SettingsScreen
        CreateTaskScreen
    }

    class Widget {
        TaskCard
        HomeTaskList
        DateSelector
    }

    class TaskState {
        List~Task~ tasks
        addTask()
        completeTask()
        tasksForUserAndDate()
        taskById()
    }

    class GroupState {
        Group currentGroup
        createGroup()
        addMember()
    }

    class UserState {
        AppUser user
        List~AppUser~ users
        loadUser()
    }

    class TaskRepository {
        getTasks()
        addTask()
        watchTasksForGroup()
        updateTask()
    }

    class GroupRepository {
        createGroup()
        loadGroup()
    }

    class UserRepository {
        createUser()
        loadUser()
    }

    class FirestoreService {
        createTask()
        getTasksForGroup()
        watchTasksForGroup()
        createUser()
        createGroup()
    }

    class Task {
        String id
        String title
        String description
        String groupId
        String assignedUserId
        DateTime dueDate
        int points
        bool isCompleted
    }

    class Group {
        String id
        String name
        List~String~ memberIds
        Map points
    }

    class AppUser {
        String id
        String name
        int points
    }

    Screen --> Widget : zeigt an
    Screen --> TaskState : verwendet Provider
    Screen --> GroupState : verwendet Provider
    Screen --> UserState : verwendet Provider

    TaskState --> TaskRepository
    GroupState --> GroupRepository
    UserState --> UserRepository

    TaskRepository --> FirestoreService
    GroupRepository --> FirestoreService
    UserRepository --> FirestoreService

    TaskState --> Task
    GroupState --> Group
    UserState --> AppUser

    FirestoreService --> Task : erstellt
    FirestoreService --> Group : erstellt
    FirestoreService --> AppUser : erstellt
```

## Main Features - Michi
Describe the implemented MVP features.
Erkläre was umgesetzt wurde und was nicht

## Umgesetzte Features

Die App hat folgende MVP-Features bereits implementiert:

| # | Feature | Status |
|---|---|---|
| 1 | Anmelden und Benutzerkonten erstellen | ✅ |
| 2 | Aufgaben erstellen und anderen zuweisen | ✅ |
| 3 | Aufgaben abhaken und dafür Punkte bekommen | ✅ |
| 4 | WGs/Gruppen gründen und Leute einladen | ✅ |
| 5 | Ein Ranking sehen (sortiert nach Punkten) | ✅ |
| 6 | Auf der Startseite die täglichen Aufgaben sehen | ✅ |
| 7 | Alle Aufgaben einer Gruppe anschauen (offene, zugewiesene, erledigte) | ✅ |
| 8 | Tägliche sowie individuelle Erinnerungen per Benachrichtigung | ✅ |
| 9 | Deutsch und Englisch als Sprachen | ✅ |
| 10 | Alles wird in der Cloud gespeichert (Firestore) | ✅ |

---

## Noch nicht umgesetzt ❌

Diese Features sind noch nicht in der App enthalten:

| # | Feature | Status |
|---|---|---|
| 1 | Verschiedene Rollen (Admin-Rechte) | ❌ |
| 2 | Kommentare bei Aufgaben | ❌ |
| 3 | Bilder/Dateien hochladen als Beweis | ❌ |
| 4 | Wiederkehrende Aufgaben (z. B. jeden Freitag automatisch) | ❌ |
| 5 | Achievements/Abzeichen zum Sammeln | ❌ |


## Navigation - Rinor
 Mit Powerpoint und Pfeilen, Bild hier rein

## State Management - Michi
Die App hat vier Hauptzustände:

UserState - Speichert, welcher Benutzer gerade angemeldet ist und wie viele Punkte er hat
TaskState - Speichert alle Aufgaben und wer sie bearbeiten soll
GroupState - Speichert die aktuelle Gruppe/WG und ihre Mitglieder
SettingsState - Speichert Einstellungen wie die Sprache

Das Wichtige: Wenn sich irgendwas ändert (z.B. eine Task erledigt wird), bekommt die App das sofort mit und zeigt es allen Benutzern an. Das passiert automatisch - man muss die App nicht neuladen.

## Technical Challenges - Inam
Describe technical challenges and solutions.