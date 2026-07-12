import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../states/task_state.dart';
import '../states/group_state.dart';
import '../states/user_state.dart';
import '../widgets/sub_screen_scaffold.dart';
import '../widgets/task_card_widget.dart';

class ZugewieseneAufgabenScreen extends StatelessWidget {
  const ZugewieseneAufgabenScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final groupState = context.watch<GroupState>();
    final groupId = groupState.group?.id ?? '';
    final groupMembers = groupState.group?.memberIds ?? [];

    final assignedTasks = context.watch<TaskState>().tasks
        .where((task) => 
          task.groupId == groupId &&
          task.assignedUserId != null &&
          groupMembers.contains(task.assignedUserId) &&  // 🔥 NUR wenn User noch in Gruppe
          !task.isCompleted
        )
        .toList();

    return SubScreenScaffold(
      title: l10n.assignedTasks,
      child: assignedTasks.isEmpty
          ? const Center(
              child: Text(
                "Keine zugewiesenen Aufgaben in dieser Gruppe",
                style: TextStyle(color: Colors.grey),
              ),
            )
          : ListView(
              children: assignedTasks.map((task) => Column(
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
                    padding: const EdgeInsets.only(bottom: 12.0),
                    child: SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () => _completeTask(context, task.id!, task.points),
                        icon: const Icon(Icons.check, size: 18),
                        label: Text('Task erledigen (+${task.points} Pkt)'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const Divider(height: 20),
                ],
              )).toList(),
            ),
    );
  }

  Future<void> _completeTask(BuildContext context, String taskId, int points) async {
    try {
      final taskState = context.read<TaskState>();
      final task = taskState.tasks.firstWhere((t) => t.id == taskId);
      final assignedUserId = task.assignedUserId;

      if (assignedUserId == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Keine zugewiesene Person gefunden')),
        );
        return;
      }

      await taskState.completeTask(taskId, assignedUserId, points);

      if (context.mounted) {
        final userName = _getUserName(context, assignedUserId);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Task erledigt! +$points Punkte an $userName! 🎉'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Fehler: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  String _getUserName(BuildContext context, String userId) {
    final userState = context.read<UserState>();
    final user = userState.getUserById(userId);
    return user?.name ?? userId;
  }
}