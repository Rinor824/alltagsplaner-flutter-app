// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get home => 'Home';

  @override
  String get group => 'Gruppe';

  @override
  String get settings => 'Einstellungen';

  @override
  String get today => 'Heute';

  @override
  String get monday => 'Mo';

  @override
  String get tuesday => 'Di';

  @override
  String get wednesday => 'Mi';

  @override
  String get thursday => 'Do';

  @override
  String get friday => 'Fr';

  @override
  String get saturday => 'Sa';

  @override
  String get sunday => 'So';

  @override
  String get taskAt => 'Aufgaben am';

  @override
  String get noTask => 'Keine Aufgabe';

  @override
  String get newGroup => 'Neue Gruppe';

  @override
  String get groupName => 'Gruppenname';

  @override
  String get name => 'Name';

  @override
  String get ranking => 'Rangliste';

  @override
  String get rank => 'Rang';

  @override
  String get points => 'Punkte';

  @override
  String get members => 'Mitglieder';

  @override
  String get openTasks => 'Offene Aufgaben';

  @override
  String get noOpenTask => 'Keine offenen Aufgaben';

  @override
  String get assignedTasks => 'Zugewiesene Aufgaben';

  @override
  String get noAssignedTask => 'Keine zugewiesenen Aufgaben';

  @override
  String get closedTasks => 'Erledigte Aufgaben';

  @override
  String get noClosedTask => 'Keine erledigten Aufgaben';

  @override
  String get newTask => 'Neue Aufgabe';

  @override
  String get description => 'Beschreibung';

  @override
  String get deadline => 'Deadline';

  @override
  String get responsibility => 'Zuständigkeit';

  @override
  String get nobody => 'Niemand';

  @override
  String get taskCreated => 'Aufgabe erstellt';

  @override
  String get language => 'Sprache';

  @override
  String get german => 'Deutsch';

  @override
  String get english => 'Englisch';

  @override
  String get groupNameRequired => 'Bitte einen Gruppennamen eingeben';

  @override
  String get groupCreated => 'Gruppe erstellt ✓';

  @override
  String get taskNameRequired => 'Bitte einen Namen eingeben';

  @override
  String get groupNotFound => 'Keine Gruppe gefunden';

  @override
  String get taskCreatedConfirmation => 'Aufgabe erstellt ✓';

  @override
  String get task => 'Aufgabe';

  @override
  String get frequency => 'Häufigkeit';

  @override
  String get noTasksForSelectedDate => 'Für diesen Tag gibt es keine Aufgaben.';

  @override
  String get taskUnassigned => 'Aufgabe nicht zugewiesen';

  @override
  String get noDescriptionAvailable => 'Keine Beschreibung vorhanden';

  @override
  String get status => 'Status';

  @override
  String get completed => 'Erledigt';

  @override
  String get open => 'Offen';

  @override
  String get taskAlreadyCompleted => 'Aufgabe bereits erledigt';

  @override
  String get markTaskAsCompleted => 'Als erledigt markieren';

  @override
  String get taskHasNoValidId => 'Die Aufgabe hat keine gültige ID.';

  @override
  String get taskNotAssignedToUser =>
      'Die Aufgabe ist keinem Nutzer zugewiesen.';

  @override
  String taskCompletedPointsAwarded(int points) {
    return 'Aufgabe erledigt. $points Punkte wurden gutgeschrieben.';
  }

  @override
  String taskCompletionFailed(String error) {
    return 'Aufgabe konnte nicht abgeschlossen werden: $error';
  }

  @override
  String get editTask => 'Aufgabe bearbeiten';

  @override
  String get taskNotFound => 'Die Aufgabe wurde nicht gefunden.';

  @override
  String get taskUpdatedConfirmation => 'Aufgabe wurde aktualisiert.';

  @override
  String taskSaveFailed(String error) {
    return 'Aufgabe konnte nicht gespeichert werden: $error';
  }

  @override
  String get user => 'Benutzer';

  @override
  String get groupIdLabel => 'Gruppen-ID';

  @override
  String get userIdLabel => 'Benutzer-ID';

  @override
  String progressSummary(
    int completedPoints,
    int maxPoints,
    int completedTasks,
    int totalTasks,
  ) {
    return '$completedPoints / $maxPoints Punkte • $completedTasks / $totalTasks Aufgaben erledigt';
  }

  @override
  String progressCompleted(int percent) {
    return '$percent% abgeschlossen';
  }

  @override
  String get noTasksInGroup => 'Noch keine Aufgaben in dieser Gruppe';

  @override
  String get noMembersInGroup => 'Keine Mitglieder in dieser Gruppe';

  @override
  String pointsShort(int points) {
    return '$points Pkt';
  }

  @override
  String pointsValue(int points) {
    return '$points Punkte';
  }

  @override
  String get addMember => 'Mitglied hinzufügen';

  @override
  String get searchUser => 'Benutzer suchen...';

  @override
  String get allUsersAlreadyInGroup =>
      'Alle Benutzer sind bereits in dieser Gruppe';

  @override
  String get noUsersFound => 'Keine Benutzer gefunden';

  @override
  String get close => 'Schließen';

  @override
  String get memberAddedSuccessfully =>
      'Mitglied wurde erfolgreich hinzugefügt.';

  @override
  String addMemberFailed(String error) {
    return 'Mitglied konnte nicht hinzugefügt werden: $error';
  }

  @override
  String tasksOfUser(String userName) {
    return 'Aufgaben von $userName';
  }

  @override
  String get noTasksAssigned => 'Keine Aufgaben zugewiesen';

  @override
  String taskCountTotal(int count) {
    return '$count gesamt';
  }

  @override
  String taskCountOpen(int count) {
    return '$count offen';
  }

  @override
  String taskCountCompleted(int count) {
    return '$count erledigt';
  }

  @override
  String taskPointsAndStatus(int points, String status) {
    return 'Punkte: $points • $status';
  }

  @override
  String get noOpenTasksInGroup => 'Keine offenen Aufgaben in dieser Gruppe';

  @override
  String get assignToMe => 'Mir zuweisen';

  @override
  String get noLoggedInUser => 'Kein angemeldeter Benutzer gefunden';

  @override
  String get taskAssignedSuccessfully =>
      'Aufgabe wurde dir erfolgreich zugewiesen.';

  @override
  String taskAssignmentFailed(String error) {
    return 'Aufgabe konnte nicht zugewiesen werden: $error';
  }

  @override
  String get noAssignedTasksInGroup =>
      'Keine zugewiesenen Aufgaben in dieser Gruppe';

  @override
  String completeTaskWithPoints(int points) {
    return 'Aufgabe erledigen (+$points Pkt)';
  }

  @override
  String get noAssignedUserFound => 'Keine zugewiesene Person gefunden';

  @override
  String taskCompletedForUser(int points, String userName) {
    return 'Aufgabe erledigt. $points Punkte wurden $userName gutgeschrieben.';
  }

  @override
  String operationFailed(String error) {
    return 'Fehler: $error';
  }

  @override
  String get noCompletedTasksInGroup =>
      'Keine erledigten Aufgaben in dieser Gruppe';

  @override
  String get assigned => 'Zugewiesen';

  @override
  String get loginNameRequired => 'Bitte einen Namen eingeben';

  @override
  String get loginNameHint => 'Wie heißt du?';

  @override
  String get login => 'Anmelden';

  @override
  String get taskHasNoValidIdYet => 'Die Aufgabe hat noch keine gültige ID.';

  @override
  String get sendReminder => 'Erinnern';

  @override
  String reminderSentToUser(String userName) {
    return 'Erinnerung an $userName gesendet.';
  }

  @override
  String reminderFailed(String error) {
    return 'Erinnerung konnte nicht gesendet werden: $error';
  }

  @override
  String get dailyTasksChannelName => 'Tägliche Aufgaben';

  @override
  String get dailyTasksChannelDescription => 'Deine heutigen Aufgaben';

  @override
  String get groupReminderChannelName => 'Erinnerungen';

  @override
  String get groupReminderChannelDescription =>
      'Erinnerungen aus deiner Gruppe';

  @override
  String get goodMorning => 'Guten Morgen!';

  @override
  String get noTasksTodayNotification =>
      'Heute hast du keine Aufgaben. Genieß den Tag!';

  @override
  String tasksTodayNotification(int count) {
    return '$count Aufgaben heute';
  }

  @override
  String notificationTaskEntry(String title, int points) {
    return '• $title ($points Pkt)';
  }

  @override
  String testNotificationTitle(String title) {
    return 'TEST: $title';
  }

  @override
  String testNotificationBody(String body) {
    return 'TEST-Modus: $body';
  }

  @override
  String get senderNotFound => 'Absender nicht gefunden';

  @override
  String get receiverNotFound => 'Empfänger nicht gefunden';

  @override
  String reminderNotificationTitle(String senderName) {
    return 'Erinnerung von $senderName';
  }

  @override
  String reminderNotificationBody(String taskTitle) {
    return 'Bitte kümmere dich um „$taskTitle“!';
  }

  @override
  String get testNotification => 'Test';

  @override
  String get testNotificationBodyText =>
      'Push-Benachrichtigungen funktionieren!';
}
