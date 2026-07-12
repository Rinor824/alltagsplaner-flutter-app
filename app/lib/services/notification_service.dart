import 'dart:typed_data';

import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:flutter/material.dart';
import 'package:timezone/data/latest.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

import '../core/date_utils.dart';
import '../l10n/app_localizations.dart';
import '../states/task_state.dart';
import '../states/user_state.dart';

class NotificationService {
  static const int dailyReminderId = 1;
  static const bool testMode = true;

  static Future<void> initialize({
    required AppLocalizations l10n,
  }) async {
    tz_data.initializeTimeZones();
    tz.setLocalLocation(
      tz.getLocation('Europe/Berlin'),
    );

    await AwesomeNotifications().initialize(
      null,
      [
        NotificationChannel(
          channelKey: 'daily_tasks_channel',
          channelName: l10n.dailyTasksChannelName,
          channelDescription: l10n.dailyTasksChannelDescription,
          defaultColor: Colors.blue,
          importance: NotificationImportance.High,
          channelShowBadge: true,
          enableVibration: true,
          vibrationPattern: Int64List.fromList(
            [500, 500],
          ),
          enableLights: true,
          ledColor: Colors.blue,
        ),
        NotificationChannel(
          channelKey: 'group_channel',
          channelName: l10n.groupReminderChannelName,
          channelDescription: l10n.groupReminderChannelDescription,
          defaultColor: Colors.orange,
          importance: NotificationImportance.High,
          channelShowBadge: true,
          enableVibration: true,
          vibrationPattern: Int64List.fromList(
            [500, 500],
          ),
          enableLights: true,
          ledColor: Colors.orange,
        ),
      ],
    );

    await AwesomeNotifications()
        .requestPermissionToSendNotifications();
  }

  static Future<void> scheduleDailyTasksReminder({
    required TaskState taskState,
    required UserState userState,
    required AppLocalizations l10n,
  }) async {
    final currentUser = userState.user;

    if (currentUser == null) {
      return;
    }

    final today = DateTime.now();

    final todaysTasks = taskState.tasks.where((task) {
      final isAssignedToUser =
          task.assignedUserId == currentUser.id;

      final isToday = AppDateUtils.isSameDay(
        task.dueDate,
        today,
      );

      final isNotCompleted = !task.isCompleted;

      return isAssignedToUser &&
          isToday &&
          isNotCompleted;
    }).toList();

    final String title;
    final String body;

    if (todaysTasks.isEmpty) {
      title = '☀️ ${l10n.goodMorning}';
      body = l10n.noTasksTodayNotification;
    } else {
      title =
          '📋 ${l10n.tasksTodayNotification(todaysTasks.length)}';

      body = todaysTasks.map((task) {
        return l10n.notificationTaskEntry(
          task.title,
          task.points,
        );
      }).join('\n');
    }

    await _scheduleReminder(
      title: title,
      body: body,
      taskCount: todaysTasks.length,
      l10n: l10n,
    );
  }

  static Future<void> _scheduleReminder({
    required String title,
    required String body,
    required int taskCount,
    required AppLocalizations l10n,
  }) async {
    try {
      await AwesomeNotifications().cancel(
        dailyReminderId,
      );

      var hour = 8;
      var minute = 0;

      if (testMode) {
        final now = DateTime.now();

        hour = now.hour;
        minute = now.minute + 1;

        if (minute >= 60) {
          minute = 0;
          hour = (hour + 1) % 24;
        }
      }

      final shortenedBody = body.substring(
        0,
        body.length > 30 ? 30 : body.length,
      );

      await AwesomeNotifications().createNotification(
        content: NotificationContent(
          id: dailyReminderId,
          channelKey: 'daily_tasks_channel',
          title: testMode
              ? l10n.testNotificationTitle(title)
              : title,
          body: testMode
              ? l10n.testNotificationBody(
                  '$shortenedBody...',
                )
              : body,
          notificationLayout: taskCount > 0
              ? NotificationLayout.BigText
              : NotificationLayout.Default,
          payload: {
            'screen': 'tasks',
            'type': 'daily_reminder',
            'taskCount': taskCount.toString(),
          },
        ),
        schedule: NotificationCalendar(
          repeats: !testMode,
          hour: hour,
          minute: minute,
          second: 0,
          preciseAlarm: true,
          timeZone: tz.local.name,
        ),
      );

      debugPrint(
        'Notification scheduled for '
        '${hour.toString().padLeft(2, '0')}:'
        '${minute.toString().padLeft(2, '0')}',
      );
    } catch (error) {
      debugPrint(
        'Failed to schedule notification: $error',
      );

      rethrow;
    }
  }

  static Future<void> sendReminderNotification({
    required String taskTitle,
    required String receiverUserId,
    required String senderUserId,
    required UserState userState,
    required AppLocalizations l10n,
  }) async {
    try {
      final sender = userState.users.firstWhere(
        (user) => user.id == senderUserId,
        orElse: () => throw Exception(
          l10n.senderNotFound,
        ),
      );

      final receiver = userState.users.firstWhere(
        (user) => user.id == receiverUserId,
        orElse: () => throw Exception(
          l10n.receiverNotFound,
        ),
      );

      final notificationId =
          DateTime.now().millisecondsSinceEpoch %
              2147483647;

      await AwesomeNotifications().createNotification(
        content: NotificationContent(
          id: notificationId,
          channelKey: 'group_channel',
          title: '📋 ${l10n.reminderNotificationTitle(
            sender.name,
          )}',
          body: l10n.reminderNotificationBody(
            taskTitle,
          ),
          notificationLayout:
              NotificationLayout.Default,
          payload: {
            'screen': 'tasks',
            'type': 'reminder',
            'taskTitle': taskTitle,
            'senderId': senderUserId,
            'receiverId': receiverUserId,
          },
        ),
      );

      debugPrint(
        'Reminder sent to ${receiver.name}.',
      );
    } catch (error) {
      debugPrint(
        'Failed to send reminder: $error',
      );

      rethrow;
    }
  }

  static Future<void> showTestNotification({
    required AppLocalizations l10n,
  }) async {
    final notificationId =
        DateTime.now().millisecondsSinceEpoch %
            2147483647;

    await AwesomeNotifications().createNotification(
      content: NotificationContent(
        id: notificationId,
        channelKey: 'daily_tasks_channel',
        title: '🔔 ${l10n.testNotification}',
        body: l10n.testNotificationBodyText,
        notificationLayout:
            NotificationLayout.Default,
      ),
    );
  }

  static Future<void> cancelReminder() async {
    await AwesomeNotifications().cancel(
      dailyReminderId,
    );
  }

  static Future<void> cancelAll() async {
    await AwesomeNotifications().cancelAll();
  }
}