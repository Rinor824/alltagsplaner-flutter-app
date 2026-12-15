# FairTask – Shared Flat Task Planner

A cross-platform app that helps flatmates organise shared chores fairly, built with Flutter and Firebase, developed with a full human-centred design process: user research, requirements, prototyping, implementation and UX evaluation.

## Features
- Create or join a shared flat group and see all flatmates
- Create chores with deadline and priority, including recurring tasks
- Assign chores to flatmates and track their status
- Reminders via push notifications with time-zone-aware scheduling
- Cloud sync with Firebase Firestore
- German and English user interface

## Repository structure
- [`app`](app): the Flutter app
- [`docs`](docs): project documentation (user research, personas, prototypes, evaluation), built with MkDocs
- [`Docker`](Docker): Dockerfiles for the Flutter web build and the documentation

## Tech stack
Flutter · Dart · Firebase (Firestore, Cloud Messaging) · Provider · MkDocs · GitLab CI

## Getting started
```bash
cd app
flutter pub get
flutter run
```

---
Team project (5 students) from the course *Human-Computer Interaction* at Darmstadt University of Applied Sciences.
