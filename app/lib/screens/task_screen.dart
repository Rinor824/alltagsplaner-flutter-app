import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/app_theme.dart';
import '../l10n/app_localizations.dart';
import '../states/task_state.dart';
import '../states/user_state.dart';
import 'create_task_screen.dart';

class TaskScreen extends StatelessWidget {
  final String taskId;

  const TaskScreen({
    super.key,
    required this.taskId,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final task = context.watch<TaskState>().taskById(taskId);
    final users = context.watch<UserState>().users;

    if (task == null) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          backgroundColor: AppColors.background,
          title: Text(l10n.task),
        ),
        body: Center(
          child: Text(l10n.taskNotFound),
        ),
      );
    }

    String assignedUsername = l10n.nobody;

    if (task.assignedUserId != null) {
      for (final user in users) {
        if (user.id == task.assignedUserId) {
          assignedUsername = user.name;
          break;
        }
      }
    }

    final formattedDate =
        '${task.dueDate.day.toString().padLeft(2, '0')}.'
        '${task.dueDate.month.toString().padLeft(2, '0')}.'
        '${task.dueDate.year} '
        '${task.dueDate.hour.toString().padLeft(2, '0')}:'
        '${task.dueDate.minute.toString().padLeft(2, '0')}';

    final statusText = task.isCompleted ? l10n.completed : l10n.open;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        title: Text(
          task.title,
          style: AppTextStyles.sectionTitle,
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(32),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: AppColors.border,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _TaskDetail(
                label: l10n.description,
                value: task.description.isEmpty
                    ? l10n.noDescriptionAvailable
                    : task.description,
              ),
              const SizedBox(height: 24),
              _TaskDetail(
                label: l10n.deadline,
                value: formattedDate,
              ),
              const SizedBox(height: 24),
              _TaskDetail(
                label: l10n.points,
                value: task.points.toString(),
              ),
              const SizedBox(height: 24),
              _TaskDetail(
                label: 'Status',
                value: statusText,
              ),
              const SizedBox(height: 24),
              _TaskDetail(
                label: l10n.responsibility,
                value: assignedUsername,
              ),
              const SizedBox(height: 40),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  IconButton(
                    iconSize: 56,
                    tooltip: l10n.editTask,
                    color: AppColors.primaryDark,
                    icon: const Icon(Icons.edit_note),
                    onPressed: () {
                      final id = task.id;

                      if (id == null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              l10n.taskHasNoValidId,
                            ),
                          ),
                        );
                        return;
                      }

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => CreateTaskScreen(
                            taskId: id,
                          ),
                        ),
                      );
                    },
                  ),
                  IconButton(
                    iconSize: 56,
                    tooltip: task.isCompleted
                        ? l10n.taskAlreadyCompleted
                        : l10n.markTaskAsCompleted,
                    color: AppColors.success,
                    icon: const Icon(Icons.check),
                    onPressed: task.isCompleted
                        ? null
                        : () async {
                            final id = task.id;
                            final assignedUserId = task.assignedUserId;

                            if (id == null) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    l10n.taskHasNoValidId,
                                  ),
                                ),
                              );
                              return;
                            }

                            if (assignedUserId == null) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    l10n.taskNotAssignedToUser,
                                  ),
                                ),
                              );
                              return;
                            }

                            try {
                              await context.read<TaskState>().completeTask(
                                    id,
                                    assignedUserId,
                                    task.points,
                                  );

                              if (!context.mounted) {
                                return;
                              }

                              final messenger =
                                  ScaffoldMessenger.of(context);

                              Navigator.of(context).pop();

                              messenger.showSnackBar(
                                SnackBar(
                                  content: Text(
                                    l10n.taskCompletedPointsAwarded(task.points),
                                  ),
                                ),
                              );
                            } catch (error) {
                              if (!context.mounted) {
                                return;
                              }

                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    l10n.taskCompletionFailed(error.toString()),
                                  ),
                                ),
                              );
                            }
                          },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TaskDetail extends StatelessWidget {
  final String label;
  final String value;

  const _TaskDetail({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '$label:',
          style: AppTextStyles.cardTitle,
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: AppTextStyles.body,
        ),
      ],
    );
  }
}