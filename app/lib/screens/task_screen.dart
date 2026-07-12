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
          title: const Text('Aufgabe'),
        ),
        body: const Center(
          child: Text('Die Aufgabe wurde nicht gefunden.'),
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

    final statusText = task.isCompleted ? 'Erledigt' : 'Offen';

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
                    ? 'Keine Beschreibung vorhanden'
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
                    tooltip: 'Aufgabe bearbeiten',
                    color: AppColors.primaryDark,
                    icon: const Icon(Icons.edit_note),
                    onPressed: () {
                      final id = task.id;

                      if (id == null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'Die Aufgabe hat keine gültige ID.',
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
                        ? 'Aufgabe bereits erledigt'
                        : 'Als erledigt markieren',
                    color: AppColors.success,
                    icon: const Icon(Icons.check),
                    onPressed: task.isCompleted
                        ? null
                        : () async {
                            final id = task.id;
                            final assignedUserId = task.assignedUserId;

                            if (id == null) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'Die Aufgabe hat keine gültige ID.',
                                  ),
                                ),
                              );
                              return;
                            }

                            if (assignedUserId == null) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'Die Aufgabe ist keinem Nutzer zugewiesen.',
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
                                    'Aufgabe erledigt. '
                                    '${task.points} Punkte wurden gutgeschrieben.',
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
                                    'Aufgabe konnte nicht abgeschlossen werden: '
                                    '$error',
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