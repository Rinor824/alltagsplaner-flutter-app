import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../states/group_state.dart';
import '../states/task_state.dart';
import '../states/user_state.dart';
import '../widgets/sub_screen_scaffold.dart';
import '../widgets/task_card_widget.dart';

class OffeneAufgabenScreen extends StatelessWidget {
  const OffeneAufgabenScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final groupState = context.watch<GroupState>();
    final groupId = groupState.group?.id ?? '';

    final openTasks = context
        .watch<TaskState>()
        .tasks
        .where(
          (task) =>
              task.groupId == groupId &&
              !task.isCompleted &&
              task.assignedUserId == null,
        )
        .toList();

    return SubScreenScaffold(
      title: l10n.openTasks,
      child: openTasks.isEmpty
          ? Center(
              child: Text(
                l10n.noOpenTasksInGroup,
                style: const TextStyle(
                  color: Colors.grey,
                ),
              ),
            )
          : ListView(
              children: openTasks.map((task) {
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
                      child: SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: task.id == null
                              ? null
                              : () => _assignTaskToMe(
                                    context,
                                    task.id!,
                                  ),
                          icon: const Icon(
                            Icons.person_add,
                            size: 18,
                          ),
                          label: Text(
                            l10n.assignToMe,
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue,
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

  Future<void> _assignTaskToMe(
    BuildContext context,
    String taskId,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final currentUserId = context.read<UserState>().user?.id;

    if (currentUserId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            l10n.noLoggedInUser,
          ),
        ),
      );
      return;
    }

    try {
      await context.read<TaskState>().assignTaskToUser(
            taskId,
            currentUserId,
          );

      if (!context.mounted) {
        return;
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            l10n.taskAssignedSuccessfully,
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
            l10n.taskAssignmentFailed(
              error.toString(),
            ),
          ),
          backgroundColor: Colors.red,
        ),
      );
    }
  }
}