# Requirements

!!! abstract "TL;DR"

    This page explains how you translated research into a concrete product concept.

    Include:

    - product vision
    - conceptual model
    - user flows
    - MVP scope

    Cross-reference:[Requirements Engineering](https://hci-trapp.h-da.io/hci-material/theory/requirement_engineering/)

## Product Vision

Unser Gruppenplaner richtet sich an Familien, Freundesgruppen und andere private Gemeinschaften, die Schwierigkeiten haben, Aufgaben fair zu verteilen, Prioritäten zu erkennen und den Überblick über gemeinsame Projekte zu behalten. Als digitale Anwendung zur Gruppenorganisation hilft er dabei, Aufgaben transparent zu verwalten, Fortschritte sichtbar zu machen und die Motivation durch ein Punktesystem zu steigern. Im Gegensatz zu herkömmlichen To-do-Listen kombiniert unser Produkt Priorisierung, transparente Verantwortlichkeiten und spielerische Wettbewerbsmechanismen, um die Zusammenarbeit einfacher, fairer und motivierender zu gestalten.

## Conceptual Model

- Projekt: Die oberste Organisationseinheit, die ein bestimmtes Ziel verfolgt
Es besitzt einen Fortschrittsstatus

- Gruppe / Team: Nutzer, die Zugriff auf das Projekt haben

- Nutzer: Ein Individuum mit einer spezifischen Rolle (Ersteller oder Mitglied)
Der Nutzer hat individuelle Präferenzen für Benachrichtigungen

- Aufgabe: Ein konkretes Arbeitspaket mit einer Deadline und einem Status (z. B. Offen, In Bearbeitung, Erledigt)

- Abhängigkeit: Eine logische Verknüpfung zwischen zwei Aufgaben (Vorgänger/Nachfolger)

- Benachrichtigung: Ein automatisiertes Signal, das den Nutzer über relevante Änderungen informiert

- Kommunikationskanal: Ein integrierter Chat oder Kommentarbereich, der spezifisch an ein Projekt oder eine Aufgabe gekoppelt ist

Beziehungen zwischen den Konzepten (ER-Modellierung) - Ein Projekt beinhaltet mehrere Aufgaben (1:N) und wird von einer Gruppe bearbeitet

- Ein Nutzer erstellt das Projekt (Besitzer) und teilt anderen Nutzern (Mitgliedern) Aufgaben zu (1:1 Zuordnung der Verantwortlichkeit pro Aufgabe)

- Eine Aufgabe kann von einer oder mehreren anderen Aufgaben abhängen (N:M rekursive Beziehung)

- Jede Aufgabe besitzt genau einen Kommunikationskanal

- Der Fortschritt des Projekts berechnet sich aggregiert aus dem Status aller zugehörigen Aufgaben

## User Flows
**Phase 1: Planung & Zuweisung (Akteur: Thomas)**

1. Thomas öffnet die App und befindet sich auf dem Dashboard der Gruppe "Familie".
2. Klick auf den Button **"Neue Aufgabe hinzufügen"**.
3. Thomas trägt den Titel "Wocheneinkauf" ein und weist die Aufgabe sich selbst zu.
4. Klick auf **"Speichern"**. *(Die Aufgabe ist nun in seiner Liste).*
5. Thomas klickt erneut auf **"Neue Aufgabe hinzufügen"**.
6. Er trägt den Titel "Pfand wegbringen" ein und wählt über das Dropdown-Menü den "Sohn" als Verantwortlichen aus.
7. **Entscheidung/Aktion:** Thomas klickt auf die erweiterte Option **"Abhängigkeit hinzufügen"** (oder "Blockiert...").
8. Ein Auswahlfenster öffnet sich. Thomas wählt die bestehende Aufgabe "Wocheneinkauf" aus.
9. Klick auf **"Speichern"**.
    - *System-Feedback:* Die Aufgabe "Wocheneinkauf" erhält das visuelle Tag "Blockiert".

**Phase 2: Ausführung (Akteure: System & Sohn)** 

1. *System:* Sendet sofort eine Push-Benachrichtigung an das Smartphone des Sohnes: *"Neue Aufgabe für dich: Pfand wegbringen"*. 
2. Der Sohn tippt auf die Benachrichtigung. Die App öffnet sich direkt in der Detailansicht dieser Aufgabe. 
3. **Entscheidung:** Hat der Sohn das Pfand weggebracht? * *Nein:* Er schließt die App wieder (Aufgabe bleibt offen). * *Ja:* Er tippt auf den Button **"Als erledigt markieren"**.

**Phase 3: Auflösung & Benachrichtigung (Akteure: System & Thomas)** 

1. *System:* Ändert den Status von "Pfand wegbringen" auf "Erledigt" und blendet einen grünen Haken ein. 
2. *System (Logik-Prüfung):* Die App erkennt im Hintergrund, dass die Bedingung für "Wocheneinkauf" nun erfüllt ist. Der Status "Blockiert" wird entfernt. 
3. *System:* Sendet automatisch eine Push-Benachrichtigung an Thomas: *"Das Pfand wurde weggebracht! Du kannst jetzt mit dem Wocheneinkauf starten."* 
4. Thomas tippt auf die Benachrichtigung, sieht sein entblockiertes Dashboard und kann losfahren.

## MVP Scope
See Index