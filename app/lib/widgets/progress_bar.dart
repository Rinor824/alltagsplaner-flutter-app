import 'package:flutter/material.dart';

import '../core/app_theme.dart';
import '../l10n/app_localizations.dart';

class ProgressBar extends StatelessWidget {
  final double progress;
  final int totalPoints;
  final int maxPoints;
  final int completedTasks;
  final int totalTasks;
  final Color greenColor;
  final Color greyColor;

  const ProgressBar({
    super.key,
    required this.progress,
    required this.totalPoints,
    required this.maxPoints,
    required this.completedTasks,
    required this.totalTasks,
    required this.greenColor,
    required this.greyColor,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final progressPercent = (progress * 100).round();

    return Column(
      children: [
        Container(
          height: 22,
          width: 220,
          decoration: BoxDecoration(
            color: greyColor,
            border: Border.all(
              color: AppColors.textPrimary,
            ),
          ),
          child: FractionallySizedBox(
            alignment: Alignment.centerLeft,
            widthFactor: progress.clamp(0.0, 1.0),
            child: Container(
              color: greenColor,
              child: totalTasks > 0
                  ? Center(
                      child: Text(
                        '$progressPercent%',
                        style: const TextStyle(
                          color: AppColors.surface,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    )
                  : null,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          l10n.progressSummary(
            totalPoints,
            maxPoints,
            completedTasks,
            totalTasks,
          ),
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontSize: 14,
          ),
        ),
        if (maxPoints > 0) ...[
          const SizedBox(height: 4),
          Text(
            l10n.progressCompleted(progressPercent),
            style: TextStyle(
              color: progress >= 0.5
                  ? Colors.green[700]
                  : Colors.orange[700],
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
        if (totalTasks == 0) ...[
          const SizedBox(height: 4),
          Text(
            l10n.noTasksInGroup,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ],
    );
  }
}