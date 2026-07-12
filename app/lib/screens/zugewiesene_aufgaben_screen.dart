import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../states/group_state.dart';
import '../states/task_state.dart';
import '../states/user_state.dart';
import '../widgets/sub_screen_scaffold.dart';
import '../widgets/task_card_widget.dart';
import '../services/notification_service.dart';

class ZugewieseneAufgabenScreen extends StatelessWidget {
  const ZugewieseneAufgabenScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final groupState = context.watch<GroupState>();
    final groupId = groupState.group?.id ?? '';
    final groupMembers = groupState.group?.memberIds ?? [];

    final assignedTasks = context
        .watch<TaskState>()
        .tasks
        .where(
          (task) =>
              task.groupId == groupId &&
              task.assignedUserId != null &&
              groupMembers.contains(task.assignedUserId) &&
              !task.isCompleted,
        )
        .toList();

    return SubScreenScaffold(
      title: l10n.assignedTasks,
      child: assignedTasks.isEmpty
          ? Center(
              child: Text(
                l10n.noAssignedTasksInGroup,
                style: const TextStyle(
                  color: Colors.grey,
                ),
              ),
            )
          : ListView(
              children: assignedTasks.map((task) {
                final taskId = task.id;

                return Column(
                  children: [
                    TaskCardWidget(
                      title: task.title,
                      description: task.description,
                      points: task.points,
                      dueDate: task.dueDate,
                      assignedUserId: task.assignedUserId,
                      isCompleted: false,
                    ),
                    Padding(
                      padding: const EdgeInsets.only(
                        bottom: 12,
                      ),
                      child: Row(
                        children: [
                          // "Task erledigen" Button (mit l10n)
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: taskId == null
                                  ? null
                                  : () => _completeTask(
                                        context,
                                        taskId,
                                        task.points,
                                      ),
                              icon: const Icon(
                                Icons.check,
                                size: 18,
                              ),
                              label: Text(
                                l10n.completeTaskWithPoints(
                                  task.points,
                                ),
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.green,
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(
                                  vertical: 12,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          // 🔥 "Erinnern" Button (hart, kein l10n)
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: () => _sendReminder(
                                context,
                                task.title,
                                task.assignedUserId!,
                              ),
                              icon: const Icon(
                                Icons.notifications_active,
                                size: 18,
                              ),
                              label: const Text('🔔 Erinnern'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.orange,
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(
                                  vertical: 12,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Divider(
                      height: 20,
                    ),
                  ],
                );
              }).toList(),
            ),
    );
  }

  // "Task erledigen" Methode (mit l10n)
  Future<void> _completeTask(
    BuildContext context,
    String taskId,
    int points,
  ) async {
    final l10n = AppLocalizations.of(context)!;

    try {
      final taskState = context.read<TaskState>();

      final task = taskState.tasks.firstWhere(
        (task) => task.id == taskId,
      );

      final assignedUserId = task.assignedUserId;

      if (assignedUserId == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              l10n.noAssignedUserFound,
            ),
          ),
        );
        return;
      }

      await taskState.completeTask(
        taskId,
        assignedUserId,
        points,
      );

      if (!context.mounted) {
        return;
      }

      final userName = _getUserName(
        context,
        assignedUserId,
      );

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            l10n.taskCompletedForUser(
              points,
              userName,
            ),
          ),
          backgroundColor: Colors.green,
        ),
      );
    } catch (error) {
      if (!context.mounted) {
        return;
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            l10n.operationFailed(
              error.toString(),
            ),
          ),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  // 🔥 "Erinnern" Methode (OHNE l10n – harte Texte)
  Future<void> _sendReminder(
    BuildContext context,
    String taskTitle,
    String assignedUserId,
  ) async {
    try {
      final userState = context.read<UserState>();
      final currentUserId = userState.user?.id;

      if (currentUserId == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Kein Benutzer eingeloggt'),
          ),
        );
        return;
      }

      // ✅ Selbst-Erinnerung ist erlaubt!
      await NotificationService.sendReminderNotification(
        taskTitle: taskTitle,
        receiverUserId: assignedUserId,
        senderUserId: currentUserId,
        userState: userState,
      );

      if (!context.mounted) {
        return;
      }

      final assignedUser = userState.users.firstWhere(
        (u) => u.id == assignedUserId,
        orElse: () => throw Exception('User nicht gefunden'),
      );

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('✅ Erinnerung an ${assignedUser.name} gesendet!'),
          backgroundColor: Colors.green,
        ),
      );
    } catch (error) {
      if (!context.mounted) {
        return;
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Fehler: $error'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  String _getUserName(
    BuildContext context,
    String userId,
  ) {
    final userState = context.read<UserState>();
    final user = userState.getUserById(userId);

    return user?.name ?? userId;
  }
}