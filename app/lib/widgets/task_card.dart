import 'package:flutter/material.dart';

import '../core/app_theme.dart';
import '../models/task.dart';
import '../core/date_utils.dart';

class TaskCard extends StatelessWidget {
  final Task task;
  final VoidCallback onTap;

  const TaskCard({
    super.key,
    required this.task,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final assignedText = task.assignedUserId ?? 'Nicht zugewiesen';

    return InkWell(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(AppSpacing.m),
        decoration: BoxDecoration(
          color: AppColors.background,
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          children: [
            Icon(
              task.isCompleted
                  ? Icons.check_circle
                  : Icons.radio_button_unchecked,
              size: 22,
              color: task.isCompleted ? AppColors.primary : AppColors.border,
            ),

            const SizedBox(width: AppSpacing.s),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    task.title,
                    style: AppTextStyles.body,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Fällig: ${AppDateUtils.formatDayMonth(task.dueDate)} · Zuständig: $assignedText',
                    style: AppTextStyles.small,
                  ),
                ],
              ),
            ),

            const Icon(Icons.chevron_right, size: 20),
          ],
        ),
      ),
    );
  }
}