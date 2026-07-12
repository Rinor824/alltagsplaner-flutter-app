import 'package:flutter/material.dart';

import '../core/app_theme.dart';
import '../l10n/app_localizations.dart';
import '../models/task.dart';
import '../screens/task_screen.dart';
import 'task_card.dart';

class HomeTaskList extends StatelessWidget {
  final List<Task> tasks;

  const HomeTaskList({
    super.key,
    required this.tasks,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    if (tasks.isEmpty) {
      return const EmptyTaskState();
    }

    return ListView.separated(
      itemCount: tasks.length,
      separatorBuilder: (context, index) {
        return const SizedBox(height: AppSpacing.s);
      },
      itemBuilder: (context, index) {
        final task = tasks[index];

        return TaskCard(
          task: task,
          onTap: () {
            final taskId = task.id;

            if (taskId == null) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    l10n.taskHasNoValidIdYet,
                  ),
                ),
              );
              return;
            }

            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => TaskScreen(
                  taskId: taskId,
                ),
              ),
            );
          },
        );
      },
    );
  }
}

class EmptyTaskState extends StatelessWidget {
  const EmptyTaskState({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Center(
      child: Text(
        l10n.noTasksForSelectedDate,
        style: AppTextStyles.body,
        textAlign: TextAlign.center,
      ),
    );
  }
}