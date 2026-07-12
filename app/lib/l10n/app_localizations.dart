import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en'),
  ];

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @group.
  ///
  /// In en, this message translates to:
  /// **'Group'**
  String get group;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @monday.
  ///
  /// In en, this message translates to:
  /// **'Mon'**
  String get monday;

  /// No description provided for @tuesday.
  ///
  /// In en, this message translates to:
  /// **'Tue'**
  String get tuesday;

  /// No description provided for @wednesday.
  ///
  /// In en, this message translates to:
  /// **'Wed'**
  String get wednesday;

  /// No description provided for @thursday.
  ///
  /// In en, this message translates to:
  /// **'Thu'**
  String get thursday;

  /// No description provided for @friday.
  ///
  /// In en, this message translates to:
  /// **'Fri'**
  String get friday;

  /// No description provided for @saturday.
  ///
  /// In en, this message translates to:
  /// **'Sat'**
  String get saturday;

  /// No description provided for @sunday.
  ///
  /// In en, this message translates to:
  /// **'Sun'**
  String get sunday;

  /// No description provided for @taskAt.
  ///
  /// In en, this message translates to:
  /// **'Tasks on'**
  String get taskAt;

  /// No description provided for @noTask.
  ///
  /// In en, this message translates to:
  /// **'No tasks'**
  String get noTask;

  /// No description provided for @newGroup.
  ///
  /// In en, this message translates to:
  /// **'New Group'**
  String get newGroup;

  /// No description provided for @groupName.
  ///
  /// In en, this message translates to:
  /// **'Group Name'**
  String get groupName;

  /// No description provided for @name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// No description provided for @ranking.
  ///
  /// In en, this message translates to:
  /// **'Ranking'**
  String get ranking;

  /// No description provided for @rank.
  ///
  /// In en, this message translates to:
  /// **'Rank'**
  String get rank;

  /// No description provided for @points.
  ///
  /// In en, this message translates to:
  /// **'Points'**
  String get points;

  /// No description provided for @members.
  ///
  /// In en, this message translates to:
  /// **'Members'**
  String get members;

  /// No description provided for @openTasks.
  ///
  /// In en, this message translates to:
  /// **'Open Tasks'**
  String get openTasks;

  /// No description provided for @noOpenTask.
  ///
  /// In en, this message translates to:
  /// **'No open tasks'**
  String get noOpenTask;

  /// No description provided for @assignedTasks.
  ///
  /// In en, this message translates to:
  /// **'Assigned Tasks'**
  String get assignedTasks;

  /// No description provided for @noAssignedTask.
  ///
  /// In en, this message translates to:
  /// **'No assigned tasks'**
  String get noAssignedTask;

  /// No description provided for @closedTasks.
  ///
  /// In en, this message translates to:
  /// **'Completed Tasks'**
  String get closedTasks;

  /// No description provided for @noClosedTask.
  ///
  /// In en, this message translates to:
  /// **'No completed tasks'**
  String get noClosedTask;

  /// No description provided for @newTask.
  ///
  /// In en, this message translates to:
  /// **'New Task'**
  String get newTask;

  /// No description provided for @description.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get description;

  /// No description provided for @deadline.
  ///
  /// In en, this message translates to:
  /// **'Due on'**
  String get deadline;

  /// No description provided for @responsibility.
  ///
  /// In en, this message translates to:
  /// **'Responsible'**
  String get responsibility;

  /// No description provided for @nobody.
  ///
  /// In en, this message translates to:
  /// **'Nobody'**
  String get nobody;

  /// No description provided for @taskCreated.
  ///
  /// In en, this message translates to:
  /// **'Task created'**
  String get taskCreated;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @german.
  ///
  /// In en, this message translates to:
  /// **'German'**
  String get german;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @groupNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter a group name'**
  String get groupNameRequired;

  /// No description provided for @groupCreated.
  ///
  /// In en, this message translates to:
  /// **'Group created ✓'**
  String get groupCreated;

  /// No description provided for @taskNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter a name'**
  String get taskNameRequired;

  /// No description provided for @groupNotFound.
  ///
  /// In en, this message translates to:
  /// **'No group found'**
  String get groupNotFound;

  /// No description provided for @taskCreatedConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Task created ✓'**
  String get taskCreatedConfirmation;

  /// No description provided for @task.
  ///
  /// In en, this message translates to:
  /// **'Task'**
  String get task;

  /// No description provided for @frequency.
  ///
  /// In en, this message translates to:
  /// **'Frequency'**
  String get frequency;

  /// No description provided for @noTasksForSelectedDate.
  ///
  /// In en, this message translates to:
  /// **'There are no tasks for this day.'**
  String get noTasksForSelectedDate;

  /// No description provided for @taskUnassigned.
  ///
  /// In en, this message translates to:
  /// **'Task unassigned'**
  String get taskUnassigned;

  /// No description provided for @noDescriptionAvailable.
  ///
  /// In en, this message translates to:
  /// **'No description available'**
  String get noDescriptionAvailable;

  /// No description provided for @status.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get status;

  /// No description provided for @completed.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get completed;

  /// No description provided for @open.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get open;

  /// No description provided for @taskAlreadyCompleted.
  ///
  /// In en, this message translates to:
  /// **'Task already completed'**
  String get taskAlreadyCompleted;

  /// No description provided for @markTaskAsCompleted.
  ///
  /// In en, this message translates to:
  /// **'Mark as completed'**
  String get markTaskAsCompleted;

  /// No description provided for @taskHasNoValidId.
  ///
  /// In en, this message translates to:
  /// **'The task does not have a valid ID.'**
  String get taskHasNoValidId;

  /// No description provided for @taskNotAssignedToUser.
  ///
  /// In en, this message translates to:
  /// **'The task is not assigned to a user.'**
  String get taskNotAssignedToUser;

  /// No description provided for @taskCompletedPointsAwarded.
  ///
  /// In en, this message translates to:
  /// **'Task completed. {points} points were awarded.'**
  String taskCompletedPointsAwarded(int points);

  /// No description provided for @taskCompletionFailed.
  ///
  /// In en, this message translates to:
  /// **'The task could not be completed: {error}'**
  String taskCompletionFailed(String error);

  /// No description provided for @editTask.
  ///
  /// In en, this message translates to:
  /// **'Edit task'**
  String get editTask;

  /// No description provided for @taskNotFound.
  ///
  /// In en, this message translates to:
  /// **'The task could not be found.'**
  String get taskNotFound;

  /// No description provided for @taskUpdatedConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Task updated successfully.'**
  String get taskUpdatedConfirmation;

  /// No description provided for @taskSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'The task could not be saved: {error}'**
  String taskSaveFailed(String error);

  /// No description provided for @user.
  ///
  /// In en, this message translates to:
  /// **'User'**
  String get user;

  /// No description provided for @groupIdLabel.
  ///
  /// In en, this message translates to:
  /// **'Group ID'**
  String get groupIdLabel;

  /// No description provided for @userIdLabel.
  ///
  /// In en, this message translates to:
  /// **'User ID'**
  String get userIdLabel;

  /// No description provided for @progressSummary.
  ///
  /// In en, this message translates to:
  /// **'{completedPoints} / {maxPoints} points • {completedTasks} / {totalTasks} tasks completed'**
  String progressSummary(
    int completedPoints,
    int maxPoints,
    int completedTasks,
    int totalTasks,
  );

  /// No description provided for @progressCompleted.
  ///
  /// In en, this message translates to:
  /// **'{percent}% completed'**
  String progressCompleted(int percent);

  /// No description provided for @noTasksInGroup.
  ///
  /// In en, this message translates to:
  /// **'There are no tasks in this group yet'**
  String get noTasksInGroup;

  /// No description provided for @noMembersInGroup.
  ///
  /// In en, this message translates to:
  /// **'There are no members in this group'**
  String get noMembersInGroup;

  /// No description provided for @pointsShort.
  ///
  /// In en, this message translates to:
  /// **'{points} pts'**
  String pointsShort(int points);

  /// No description provided for @pointsValue.
  ///
  /// In en, this message translates to:
  /// **'{points} points'**
  String pointsValue(int points);

  /// No description provided for @addMember.
  ///
  /// In en, this message translates to:
  /// **'Add member'**
  String get addMember;

  /// No description provided for @searchUser.
  ///
  /// In en, this message translates to:
  /// **'Search users...'**
  String get searchUser;

  /// No description provided for @allUsersAlreadyInGroup.
  ///
  /// In en, this message translates to:
  /// **'All users are already members of this group'**
  String get allUsersAlreadyInGroup;

  /// No description provided for @noUsersFound.
  ///
  /// In en, this message translates to:
  /// **'No users found'**
  String get noUsersFound;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @memberAddedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Member added successfully.'**
  String get memberAddedSuccessfully;

  /// No description provided for @addMemberFailed.
  ///
  /// In en, this message translates to:
  /// **'The member could not be added: {error}'**
  String addMemberFailed(String error);

  /// No description provided for @tasksOfUser.
  ///
  /// In en, this message translates to:
  /// **'Tasks assigned to {userName}'**
  String tasksOfUser(String userName);

  /// No description provided for @noTasksAssigned.
  ///
  /// In en, this message translates to:
  /// **'No tasks assigned'**
  String get noTasksAssigned;

  /// No description provided for @taskCountTotal.
  ///
  /// In en, this message translates to:
  /// **'{count} total'**
  String taskCountTotal(int count);

  /// No description provided for @taskCountOpen.
  ///
  /// In en, this message translates to:
  /// **'{count} open'**
  String taskCountOpen(int count);

  /// No description provided for @taskCountCompleted.
  ///
  /// In en, this message translates to:
  /// **'{count} completed'**
  String taskCountCompleted(int count);

  /// No description provided for @taskPointsAndStatus.
  ///
  /// In en, this message translates to:
  /// **'Points: {points} • {status}'**
  String taskPointsAndStatus(int points, String status);

  /// No description provided for @noOpenTasksInGroup.
  ///
  /// In en, this message translates to:
  /// **'There are no open tasks in this group'**
  String get noOpenTasksInGroup;

  /// No description provided for @assignToMe.
  ///
  /// In en, this message translates to:
  /// **'Assign to me'**
  String get assignToMe;

  /// No description provided for @noLoggedInUser.
  ///
  /// In en, this message translates to:
  /// **'No logged-in user found'**
  String get noLoggedInUser;

  /// No description provided for @taskAssignedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'The task was successfully assigned to you.'**
  String get taskAssignedSuccessfully;

  /// No description provided for @taskAssignmentFailed.
  ///
  /// In en, this message translates to:
  /// **'The task could not be assigned: {error}'**
  String taskAssignmentFailed(String error);

  /// No description provided for @noAssignedTasksInGroup.
  ///
  /// In en, this message translates to:
  /// **'There are no assigned tasks in this group'**
  String get noAssignedTasksInGroup;

  /// No description provided for @completeTaskWithPoints.
  ///
  /// In en, this message translates to:
  /// **'Complete task (+{points} pts)'**
  String completeTaskWithPoints(int points);

  /// No description provided for @noAssignedUserFound.
  ///
  /// In en, this message translates to:
  /// **'No assigned user found'**
  String get noAssignedUserFound;

  /// No description provided for @taskCompletedForUser.
  ///
  /// In en, this message translates to:
  /// **'Task completed. {points} points were awarded to {userName}.'**
  String taskCompletedForUser(int points, String userName);

  /// No description provided for @operationFailed.
  ///
  /// In en, this message translates to:
  /// **'Error: {error}'**
  String operationFailed(String error);

  /// No description provided for @noCompletedTasksInGroup.
  ///
  /// In en, this message translates to:
  /// **'There are no completed tasks in this group'**
  String get noCompletedTasksInGroup;

  /// No description provided for @assigned.
  ///
  /// In en, this message translates to:
  /// **'Assigned'**
  String get assigned;

  /// No description provided for @loginNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter a name'**
  String get loginNameRequired;

  /// No description provided for @loginNameHint.
  ///
  /// In en, this message translates to:
  /// **'What is your name?'**
  String get loginNameHint;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Log in'**
  String get login;

  /// No description provided for @taskHasNoValidIdYet.
  ///
  /// In en, this message translates to:
  /// **'The task does not have a valid ID yet.'**
  String get taskHasNoValidIdYet;

  /// No description provided for @sendReminder.
  ///
  /// In en, this message translates to:
  /// **'Send reminder'**
  String get sendReminder;

  /// No description provided for @reminderSentToUser.
  ///
  /// In en, this message translates to:
  /// **'Reminder sent to {userName}.'**
  String reminderSentToUser(String userName);

  /// No description provided for @reminderFailed.
  ///
  /// In en, this message translates to:
  /// **'The reminder could not be sent: {error}'**
  String reminderFailed(String error);

  /// No description provided for @dailyTasksChannelName.
  ///
  /// In en, this message translates to:
  /// **'Daily tasks'**
  String get dailyTasksChannelName;

  /// No description provided for @dailyTasksChannelDescription.
  ///
  /// In en, this message translates to:
  /// **'Your tasks for today'**
  String get dailyTasksChannelDescription;

  /// No description provided for @groupReminderChannelName.
  ///
  /// In en, this message translates to:
  /// **'Reminders'**
  String get groupReminderChannelName;

  /// No description provided for @groupReminderChannelDescription.
  ///
  /// In en, this message translates to:
  /// **'Reminders from your group'**
  String get groupReminderChannelDescription;

  /// No description provided for @goodMorning.
  ///
  /// In en, this message translates to:
  /// **'Good morning!'**
  String get goodMorning;

  /// No description provided for @noTasksTodayNotification.
  ///
  /// In en, this message translates to:
  /// **'You have no tasks today. Enjoy your day!'**
  String get noTasksTodayNotification;

  /// No description provided for @tasksTodayNotification.
  ///
  /// In en, this message translates to:
  /// **'{count} tasks today'**
  String tasksTodayNotification(int count);

  /// No description provided for @notificationTaskEntry.
  ///
  /// In en, this message translates to:
  /// **'• {title} ({points} pts)'**
  String notificationTaskEntry(String title, int points);

  /// No description provided for @testNotificationTitle.
  ///
  /// In en, this message translates to:
  /// **'TEST: {title}'**
  String testNotificationTitle(String title);

  /// No description provided for @testNotificationBody.
  ///
  /// In en, this message translates to:
  /// **'TEST mode: {body}'**
  String testNotificationBody(String body);

  /// No description provided for @senderNotFound.
  ///
  /// In en, this message translates to:
  /// **'Sender not found'**
  String get senderNotFound;

  /// No description provided for @receiverNotFound.
  ///
  /// In en, this message translates to:
  /// **'Recipient not found'**
  String get receiverNotFound;

  /// No description provided for @reminderNotificationTitle.
  ///
  /// In en, this message translates to:
  /// **'Reminder from {senderName}'**
  String reminderNotificationTitle(String senderName);

  /// No description provided for @reminderNotificationBody.
  ///
  /// In en, this message translates to:
  /// **'Please take care of “{taskTitle}”!'**
  String reminderNotificationBody(String taskTitle);

  /// No description provided for @testNotification.
  ///
  /// In en, this message translates to:
  /// **'Test'**
  String get testNotification;

  /// No description provided for @testNotificationBodyText.
  ///
  /// In en, this message translates to:
  /// **'Push notifications are working!'**
  String get testNotificationBodyText;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['de', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
