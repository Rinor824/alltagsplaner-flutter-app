import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/app_theme.dart';
import '../l10n/app_localizations.dart';
import '../states/user_state.dart';
import '../widgets/progress_bar.dart';
import '../widgets/tile_button.dart';
import 'create_task_screen.dart';

class AufgabenUebersichtScreen extends StatelessWidget {
  final String groupName;
  final String groupId;
  final double progress;
  final int totalPoints;
  final int maxPoints;
  final int completedTasks;
  final int totalTasks;

  const AufgabenUebersichtScreen({
    super.key,
    required this.groupName,
    required this.groupId,
    required this.progress,
    required this.totalPoints,
    required this.maxPoints,
    required this.completedTasks,
    required this.totalTasks,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final userState = context.watch<UserState>();

    final userName = userState.user?.name ?? l10n.user;
    final userId = userState.user?.id ?? '';

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        elevation: 0,
        titleSpacing: 0,
        title: Row(
          children: [
            _buildUserBadge(
              userName: userName,
              userId: userId,
            ),
            const Spacer(),
            _buildGroupBadge(
              groupName: groupName,
              groupId: groupId,
            ),
            const SizedBox(width: 16),
          ],
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(
            height: 1,
            color: AppColors.border,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: 30,
            vertical: 20,
          ),
          child: Column(
            children: [
              TileButton(
                title: l10n.ranking,
                routeName: '/ranking',
              ),
              TileButton(
                title: l10n.members,
                routeName: '/mitglieder',
              ),
              TileButton(
                title: l10n.openTasks,
                routeName: '/offene_aufgaben',
              ),
              TileButton(
                title: l10n.assignedTasks,
                routeName: '/zugewiesene_aufgaben',
              ),
              TileButton(
                title: l10n.closedTasks,
                routeName: '/erledigte_aufgaben',
              ),
              const SizedBox(height: 40),
              ProgressBar(
                progress: progress,
                totalPoints: totalPoints,
                maxPoints: maxPoints,
                completedTasks: completedTasks,
                totalTasks: totalTasks,
                greenColor: AppColors.success,
                greyColor: AppColors.border,
              ),
              const SizedBox(height: 40),
              CircleAvatar(
                radius: 30,
                backgroundColor: AppColors.success,
                child: IconButton(
                  tooltip: l10n.newTask,
                  icon: const Icon(
                    Icons.add,
                    color: AppColors.textPrimary,
                    size: 30,
                  ),
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => const CreateTaskScreen(),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildUserBadge({
    required String userName,
    required String userId,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 12,
                backgroundColor: Colors.blue.shade100,
                child: Text(
                  userName.isNotEmpty
                      ? userName[0].toUpperCase()
                      : '?',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.blue.shade700,
                    fontSize: 12,
                  ),
                ),
              ),
              const SizedBox(width: 6),
              Text(
                userName,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
          Text(
            'ID: $userId',
            style: const TextStyle(
              fontSize: 10,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGroupBadge({
    required String groupName,
    required String groupId,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: Colors.green.shade100,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              const Icon(
                Icons.group,
                color: Colors.green,
                size: 16,
              ),
              const SizedBox(width: 4),
              Text(
                groupName,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
          Text(
            'ID: $groupId',
            style: const TextStyle(
              fontSize: 10,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}