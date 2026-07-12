import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../states/group_state.dart';
import '../states/task_state.dart';
import '../widgets/sub_screen_scaffold.dart';
import '../widgets/task_card_widget.dart';

class ErledigteAufgabenScreen extends StatelessWidget {
  const ErledigteAufgabenScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final groupState = context.watch<GroupState>();
    final groupId = groupState.group?.id ?? '';
    final groupMembers = groupState.group?.memberIds ?? [];

    final completedTasks = context
        .watch<TaskState>()
        .tasks
        .where(
          (task) =>
              task.groupId == groupId &&
              task.isCompleted &&
              (
                task.assignedUserId == null ||
                groupMembers.contains(task.assignedUserId)
              ),
        )
        .toList();

    return SubScreenScaffold(
      title: l10n.closedTasks,
      child: completedTasks.isEmpty
          ? Center(
              child: Text(
                l10n.noCompletedTasksInGroup,
                style: const TextStyle(
                  color: Colors.grey,
                ),
              ),
            )
          : ListView(
              children: completedTasks.map((task) {
                return TaskCardWidget(
                  title: task.title,
                  description: task.description,
                  points: task.points,
                  dueDate: task.dueDate,
                  assignedUserId: task.assignedUserId,
                  isCompleted: true,
                );
              }).toList(),
            ),
    );
  }
}