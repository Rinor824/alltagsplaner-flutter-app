// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get home => 'Home';

  @override
  String get group => 'Group';

  @override
  String get settings => 'Settings';

  @override
  String get today => 'Today';

  @override
  String get monday => 'Mon';

  @override
  String get tuesday => 'Tue';

  @override
  String get wednesday => 'Wed';

  @override
  String get thursday => 'Thu';

  @override
  String get friday => 'Fri';

  @override
  String get saturday => 'Sat';

  @override
  String get sunday => 'Sun';

  @override
  String get taskAt => 'Tasks on';

  @override
  String get noTask => 'No tasks';

  @override
  String get newGroup => 'New Group';

  @override
  String get groupName => 'Group Name';

  @override
  String get name => 'Name';

  @override
  String get ranking => 'Ranking';

  @override
  String get rank => 'Rank';

  @override
  String get points => 'Points';

  @override
  String get members => 'Members';

  @override
  String get openTasks => 'Open Tasks';

  @override
  String get noOpenTask => 'No open tasks';

  @override
  String get assignedTasks => 'Assigned Tasks';

  @override
  String get noAssignedTask => 'No assigned tasks';

  @override
  String get closedTasks => 'Completed Tasks';

  @override
  String get noClosedTask => 'No completed tasks';

  @override
  String get newTask => 'New Task';

  @override
  String get description => 'Description';

  @override
  String get deadline => 'Due on';

  @override
  String get responsibility => 'Responsible';

  @override
  String get nobody => 'Nobody';

  @override
  String get taskCreated => 'Task created';

  @override
  String get language => 'Language';

  @override
  String get german => 'German';

  @override
  String get english => 'English';

  @override
  String get groupNameRequired => 'Please enter a group name';

  @override
  String get groupCreated => 'Group created ✓';

  @override
  String get taskNameRequired => 'Please enter a name';

  @override
  String get groupNotFound => 'No group found';

  @override
  String get taskCreatedConfirmation => 'Task created ✓';

  @override
  String get task => 'Task';

  @override
  String get frequency => 'Frequency';

  @override
  String get noTasksForSelectedDate => 'There are no tasks for this day.';

  @override
  String get taskUnassigned => 'Task unassigned';

  @override
  String get noDescriptionAvailable => 'No description available';

  @override
  String get status => 'Status';

  @override
  String get completed => 'Completed';

  @override
  String get open => 'Open';

  @override
  String get taskAlreadyCompleted => 'Task already completed';

  @override
  String get markTaskAsCompleted => 'Mark as completed';

  @override
  String get taskHasNoValidId => 'The task does not have a valid ID.';

  @override
  String get taskNotAssignedToUser => 'The task is not assigned to a user.';

  @override
  String taskCompletedPointsAwarded(int points) {
    return 'Task completed. $points points were awarded.';
  }

  @override
  String taskCompletionFailed(String error) {
    return 'The task could not be completed: $error';
  }

  @override
  String get editTask => 'Edit task';

  @override
  String get taskNotFound => 'The task could not be found.';

  @override
  String get taskUpdatedConfirmation => 'Task updated successfully.';

  @override
  String taskSaveFailed(String error) {
    return 'The task could not be saved: $error';
  }

  @override
  String get user => 'User';

  @override
  String get groupIdLabel => 'Group ID';

  @override
  String get userIdLabel => 'User ID';

  @override
  String progressSummary(
    int completedPoints,
    int maxPoints,
    int completedTasks,
    int totalTasks,
  ) {
    return '$completedPoints / $maxPoints points • $completedTasks / $totalTasks tasks completed';
  }

  @override
  String progressCompleted(int percent) {
    return '$percent% completed';
  }

  @override
  String get noTasksInGroup => 'There are no tasks in this group yet';

  @override
  String get noMembersInGroup => 'There are no members in this group';

  @override
  String pointsShort(int points) {
    return '$points pts';
  }

  @override
  String pointsValue(int points) {
    return '$points points';
  }

  @override
  String get addMember => 'Add member';

  @override
  String get searchUser => 'Search users...';

  @override
  String get allUsersAlreadyInGroup =>
      'All users are already members of this group';

  @override
  String get noUsersFound => 'No users found';

  @override
  String get close => 'Close';

  @override
  String get memberAddedSuccessfully => 'Member added successfully.';

  @override
  String addMemberFailed(String error) {
    return 'The member could not be added: $error';
  }

  @override
  String tasksOfUser(String userName) {
    return 'Tasks assigned to $userName';
  }

  @override
  String get noTasksAssigned => 'No tasks assigned';

  @override
  String taskCountTotal(int count) {
    return '$count total';
  }

  @override
  String taskCountOpen(int count) {
    return '$count open';
  }

  @override
  String taskCountCompleted(int count) {
    return '$count completed';
  }

  @override
  String taskPointsAndStatus(int points, String status) {
    return 'Points: $points • $status';
  }

  @override
  String get noOpenTasksInGroup => 'There are no open tasks in this group';

  @override
  String get assignToMe => 'Assign to me';

  @override
  String get noLoggedInUser => 'No logged-in user found';

  @override
  String get taskAssignedSuccessfully =>
      'The task was successfully assigned to you.';

  @override
  String taskAssignmentFailed(String error) {
    return 'The task could not be assigned: $error';
  }

  @override
  String get noAssignedTasksInGroup =>
      'There are no assigned tasks in this group';

  @override
  String completeTaskWithPoints(int points) {
    return 'Complete task (+$points pts)';
  }

  @override
  String get noAssignedUserFound => 'No assigned user found';

  @override
  String taskCompletedForUser(int points, String userName) {
    return 'Task completed. $points points were awarded to $userName.';
  }

  @override
  String operationFailed(String error) {
    return 'Error: $error';
  }

  @override
  String get noCompletedTasksInGroup =>
      'There are no completed tasks in this group';

  @override
  String get assigned => 'Assigned';

  @override
  String get loginNameRequired => 'Please enter a name';

  @override
  String get loginNameHint => 'What is your name?';

  @override
  String get login => 'Log in';

  @override
  String get taskHasNoValidIdYet => 'The task does not have a valid ID yet.';

  @override
  String get sendReminder => 'Send reminder';

  @override
  String reminderSentToUser(String userName) {
    return 'Reminder sent to $userName.';
  }

  @override
  String reminderFailed(String error) {
    return 'The reminder could not be sent: $error';
  }

  @override
  String get dailyTasksChannelName => 'Daily tasks';

  @override
  String get dailyTasksChannelDescription => 'Your tasks for today';

  @override
  String get groupReminderChannelName => 'Reminders';

  @override
  String get groupReminderChannelDescription => 'Reminders from your group';

  @override
  String get goodMorning => 'Good morning!';

  @override
  String get noTasksTodayNotification =>
      'You have no tasks today. Enjoy your day!';

  @override
  String tasksTodayNotification(int count) {
    return '$count tasks today';
  }

  @override
  String notificationTaskEntry(String title, int points) {
    return '• $title ($points pts)';
  }

  @override
  String testNotificationTitle(String title) {
    return 'TEST: $title';
  }

  @override
  String testNotificationBody(String body) {
    return 'TEST mode: $body';
  }

  @override
  String get senderNotFound => 'Sender not found';

  @override
  String get receiverNotFound => 'Recipient not found';

  @override
  String reminderNotificationTitle(String senderName) {
    return 'Reminder from $senderName';
  }

  @override
  String reminderNotificationBody(String taskTitle) {
    return 'Please take care of “$taskTitle”!';
  }

  @override
  String get testNotification => 'Test';

  @override
  String get testNotificationBodyText => 'Push notifications are working!';
}
