import 'dart:typed_data';
import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:flutter/material.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart' as tz_data;

import '../states/task_state.dart';
import '../states/user_state.dart';
import '../core/date_utils.dart';

class NotificationService {
  static const int dailyReminderId = 1;
  static const bool testMode = true;

  static Future<void> initialize() async {
    tz_data.initializeTimeZones();
    tz.setLocalLocation(tz.getLocation('Europe/Berlin'));

    await AwesomeNotifications().initialize(
      null,
      [
        NotificationChannel(
          channelKey: 'daily_tasks_channel',
          channelName: 'Tägliche Aufgaben',
          channelDescription: 'Deine heutigen Aufgaben',
          defaultColor: Colors.blue,
          importance: NotificationImportance.High,
          channelShowBadge: true,
          enableVibration: true,
          vibrationPattern: Int64List.fromList([500, 500]),
          enableLights: true,
          ledColor: Colors.blue,
        ),
        NotificationChannel(
          channelKey: 'group_channel',
          channelName: 'Erinnerungen',
          channelDescription: 'Erinnerungen aus deiner Gruppe',
          defaultColor: Colors.orange,
          importance: NotificationImportance.High,
          channelShowBadge: true,
          enableVibration: true,
          vibrationPattern: Int64List.fromList([500, 500]),
          enableLights: true,
          ledColor: Colors.orange,
        ),
      ],
    );
    
    await AwesomeNotifications().requestPermissionToSendNotifications();
  }

  static Future<void> scheduleDailyTasksReminder({
    required TaskState taskState,
    required UserState userState,
  }) async {
    final currentUser = userState.user;
    if (currentUser == null) return;

    final today = DateTime.now();
    final todaysTasks = taskState.tasks.where((task) {
      final isAssignedToUser = task.assignedUserId == currentUser.id;
      final isToday = AppDateUtils.isSameDay(task.dueDate, today);
      final isNotCompleted = !task.isCompleted;
      return isAssignedToUser && isToday && isNotCompleted;
    }).toList();

    String title;
    String body;
    
    if (todaysTasks.isEmpty) {
      title = '☀️ Guten Morgen!';
      body = 'Heute hast du keine Aufgaben. Genieß den Tag! 🎉';
    } else {
      title = '📋 ${todaysTasks.length} Aufgaben heute';
      final taskNames = todaysTasks.map((t) => '• ${t.title} (${t.points} Pkt)').join('\n');
      body = taskNames;
    }

    await _scheduleReminder(
      title: title,
      body: body,
      taskCount: todaysTasks.length,
    );
  }

  static Future<void> _scheduleReminder({
    required String title,
    required String body,
    required int taskCount,
  }) async {
    try {
      await AwesomeNotifications().cancel(dailyReminderId);

      int hour = 8;
      int minute = 0;
      
      if (testMode) {
        final now = DateTime.now();
        hour = now.hour;
        minute = now.minute + 1;
        if (minute >= 60) {
          minute = 0;
          hour = (hour + 1) % 24;
        }
      }

      final now = tz.TZDateTime.now(tz.local);
      var scheduledTime = tz.TZDateTime(
        tz.local,
        now.year,
        now.month,
        now.day,
        hour,
        minute,
        0,
      );
      
      if (scheduledTime.isBefore(now)) {
        scheduledTime = scheduledTime.add(const Duration(days: 1));
      }

      await AwesomeNotifications().createNotification(
        content: NotificationContent(
          id: dailyReminderId,
          channelKey: 'daily_tasks_channel',
          title: testMode ? '🔔 TEST: $title' : title,
          body: testMode ? 'TEST-Modus: ${body.substring(0, body.length > 30 ? 30 : body.length)}...' : body,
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
        ),
      );
      
      debugPrint('✅ Benachrichtigung geplant: ${testMode ? "TEST (in 1 Minute)" : "8 Uhr"}');
      debugPrint('   Uhrzeit: $hour:$minute');
    } catch (e) {
      debugPrint('❌ Fehler beim Planen: $e');
    }
  }

  // 🔥 KORRIGIERT: 32-Bit ID
  static Future<void> sendReminderNotification({
    required String taskTitle,
    required String receiverUserId,
    required String senderUserId,
    required UserState userState,
  }) async {
    try {
      final sender = userState.users.firstWhere(
        (u) => u.id == senderUserId,
        orElse: () => throw Exception('Sender nicht gefunden'),
      );
      
      final receiver = userState.users.firstWhere(
        (u) => u.id == receiverUserId,
        orElse: () => throw Exception('Empfänger nicht gefunden'),
      );

      final int notificationId = (DateTime.now().millisecondsSinceEpoch % 2147483647).toInt();

      await AwesomeNotifications().createNotification(
        content: NotificationContent(
          id: notificationId,
          channelKey: 'group_channel',
          title: '📋 Erinnerung von ${sender.name}',
          body: 'Bitte kümmere dich um "$taskTitle"!',
          notificationLayout: NotificationLayout.Default,
          payload: {
            'screen': 'tasks',
            'type': 'reminder',
            'taskTitle': taskTitle,
            'senderId': senderUserId,
            'receiverId': receiverUserId,
          },
        ),
      );
      
      debugPrint('✅ Erinnerung an ${receiver.name} gesendet!');
    } catch (e) {
      debugPrint('❌ Fehler beim Senden der Erinnerung: $e');
    }
  }

  static Future<void> showTestNotification() async {
    final int notificationId = (DateTime.now().millisecondsSinceEpoch % 2147483647).toInt();
    
    await AwesomeNotifications().createNotification(
      content: NotificationContent(
        id: notificationId,
        channelKey: 'daily_tasks_channel',
        title: '🔔 Test',
        body: 'Push-Benachrichtigungen funktionieren!',
        notificationLayout: NotificationLayout.Default,
      ),
    );
  }

  static Future<void> cancelReminder() async {
    await AwesomeNotifications().cancel(dailyReminderId);
  }

  static Future<void> cancelAll() async {
    await AwesomeNotifications().cancelAll();
  }
}