import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/app_theme.dart';
import '../l10n/app_localizations.dart';
import '../models/app_user.dart';
import '../states/group_state.dart';
import '../states/task_state.dart';
import '../states/user_state.dart';
import '../widgets/member_row.dart';
import '../widgets/stat_badge.dart';

class MitgliederScreen extends StatelessWidget {
  const MitgliederScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final userState = context.watch<UserState>();
    final taskState = context.watch<TaskState>();
    final groupState = context.watch<GroupState>();

    final users = userState.users;
    final group = groupState.group;
    final groupName = group?.name ?? '';
    final groupId = group?.id ?? '';
    final groupMembers = group?.memberIds ?? [];

    final groupUsers = users
        .where((user) => groupMembers.contains(user.id))
        .toList();

    final sortedUsers = List<AppUser>.from(groupUsers)
      ..sort((a, b) => b.points.compareTo(a.points));

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              groupName,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            Text(
              'ID: $groupId',
              style: const TextStyle(
                fontSize: 11,
                color: AppColors.textSecondary,
                fontWeight: FontWeight.normal,
              ),
            ),
          ],
        ),
        backgroundColor: AppColors.surface,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: AppColors.textPrimary,
          ),
          onPressed: () => Navigator.of(context).pop(),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(
            height: 1,
            color: AppColors.border,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: sortedUsers.isEmpty
            ? Center(
                child: Text(
                  l10n.noMembersInGroup,
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                  ),
                ),
              )
            : Column(
                children: [
                  Expanded(
                    child: ListView(
                      children: sortedUsers.asMap().entries.map((entry) {
                        final index = entry.key;
                        final user = entry.value;
                        final rank = index + 1;

                        final userTasks = taskState.tasks
                            .where(
                              (task) => task.assignedUserId == user.id,
                            )
                            .toList();

                        final completedTasks = userTasks
                            .where((task) => task.isCompleted)
                            .length;

                        final openTasks = userTasks
                            .where((task) => !task.isCompleted)
                            .length;

                        final totalTasks = userTasks.length;

                        return MemberRow(
                          rank: rank,
                          user: user,
                          completedTasks: completedTasks,
                          openTasks: openTasks,
                          totalTasks: totalTasks,
                          onTap: () => _showUserTasks(
                            context,
                            user.id,
                            user.name,
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: ElevatedButton.icon(
                      onPressed: () => _showAddMemberDialog(context),
                      icon: const Icon(Icons.person_add),
                      label: Text(l10n.addMember),
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size(
                          double.infinity,
                          50,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  void _showAddMemberDialog(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final userState = context.read<UserState>();
    final groupState = context.read<GroupState>();
    final groupMembers = groupState.group?.memberIds ?? [];

    final availableUsers = userState.users
        .where((user) => !groupMembers.contains(user.id))
        .toList();

    var searchQuery = '';
    var filteredUsers = List<AppUser>.from(availableUsers);

    showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: Text(l10n.addMember),
              content: SizedBox(
                width: double.maxFinite,
                height: 400,
                child: Column(
                  children: [
                    TextField(
                      decoration: InputDecoration(
                        hintText: l10n.searchUser,
                        prefixIcon: const Icon(Icons.search),
                        border: const OutlineInputBorder(
                          borderRadius: BorderRadius.all(
                            Radius.circular(10),
                          ),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                      ),
                      onChanged: (value) {
                        setState(() {
                          searchQuery = value.toLowerCase();

                          filteredUsers = availableUsers.where((user) {
                            return user.name
                                    .toLowerCase()
                                    .contains(searchQuery) ||
                                user.id
                                    .toLowerCase()
                                    .contains(searchQuery);
                          }).toList();
                        });
                      },
                    ),
                    const SizedBox(height: 12),
                    Expanded(
                      child: availableUsers.isEmpty
                          ? Center(
                              child: Text(
                                l10n.allUsersAlreadyInGroup,
                                style: const TextStyle(
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            )
                          : filteredUsers.isEmpty
                              ? Center(
                                  child: Text(
                                    l10n.noUsersFound,
                                    style: const TextStyle(
                                      color: AppColors.textSecondary,
                                    ),
                                  ),
                                )
                              : ListView.builder(
                                  itemCount: filteredUsers.length,
                                  itemBuilder: (context, index) {
                                    final user = filteredUsers[index];

                                    return ListTile(
                                      leading: CircleAvatar(
                                        backgroundColor:
                                            Colors.blue.shade100,
                                        child: Text(
                                          user.name.isNotEmpty
                                              ? user.name[0].toUpperCase()
                                              : '?',
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            color: Colors.blue.shade700,
                                          ),
                                        ),
                                      ),
                                      title: Text(user.name),
                                      subtitle: Text('ID: ${user.id}'),
                                      trailing: const Icon(
                                        Icons.add_circle_outline,
                                        color: Colors.blue,
                                      ),
                                      onTap: () => _addMemberToGroup(
                                        dialogContext,
                                        user.id,
                                      ),
                                    );
                                  },
                                ),
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: Text(l10n.close),
                ),
              ],
            );
          },
        );
      },
    );
  }

  Future<void> _addMemberToGroup(
    BuildContext context,
    String userId,
  ) async {
    final l10n = AppLocalizations.of(context)!;

    try {
      final groupState = context.read<GroupState>();
      final group = groupState.group;

      if (group == null) {
        throw Exception(l10n.groupNotFound);
      }

      await groupState.addMemberToGroup(
        group.id,
        userId,
      );

      if (!context.mounted) {
        return;
      }

      Navigator.pop(context);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.memberAddedSuccessfully),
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
            l10n.addMemberFailed(error.toString()),
          ),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  void _showUserTasks(
    BuildContext context,
    String userId,
    String userName,
  ) {
    final l10n = AppLocalizations.of(context)!;
    final taskState = context.read<TaskState>();

    final userTasks = taskState.tasks
        .where((task) => task.assignedUserId == userId)
        .toList();

    final openTasks = userTasks
        .where((task) => !task.isCompleted)
        .toList();

    final completedTasks = userTasks
        .where((task) => task.isCompleted)
        .toList();

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Row(
            children: [
              CircleAvatar(
                radius: 16,
                backgroundColor: Colors.blue.shade100,
                child: Text(
                  userName.isNotEmpty
                      ? userName[0].toUpperCase()
                      : '?',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  l10n.tasksOfUser(userName),
                ),
              ),
            ],
          ),
          content: SizedBox(
            width: double.maxFinite,
            height: 350,
            child: userTasks.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.task_alt,
                          size: 48,
                          color: Colors.grey,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          l10n.noTasksAssigned,
                          style: const TextStyle(
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  )
                : Column(
                    children: [
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        alignment: WrapAlignment.center,
                        children: [
                          StatBadge(
                            text:
                                '📋 ${l10n.taskCountTotal(userTasks.length)}',
                            color: Colors.blue,
                          ),
                          StatBadge(
                            text:
                                '⏳ ${l10n.taskCountOpen(openTasks.length)}',
                            color: Colors.orange,
                          ),
                          StatBadge(
                            text:
                                '✅ ${l10n.taskCountCompleted(completedTasks.length)}',
                            color: Colors.green,
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      const Divider(),
                      Expanded(
                        child: ListView.builder(
                          itemCount: userTasks.length,
                          itemBuilder: (context, index) {
                            final task = userTasks[index];
                            final status = task.isCompleted
                                ? l10n.completed
                                : l10n.open;

                            return ListTile(
                              leading: CircleAvatar(
                                backgroundColor: task.isCompleted
                                    ? Colors.green.shade100
                                    : Colors.orange.shade100,
                                child: Icon(
                                  task.isCompleted
                                      ? Icons.check
                                      : Icons.pending,
                                  color: task.isCompleted
                                      ? Colors.green
                                      : Colors.orange,
                                  size: 18,
                                ),
                              ),
                              title: Text(
                                task.title,
                                style: TextStyle(
                                  decoration: task.isCompleted
                                      ? TextDecoration.lineThrough
                                      : null,
                                  color: task.isCompleted
                                      ? Colors.grey
                                      : Colors.black,
                                ),
                              ),
                              subtitle: Text(
                                l10n.taskPointsAndStatus(
                                  task.points,
                                  status,
                                ),
                              ),
                              trailing: Chip(
                                label: Text(
                                  l10n.pointsShort(task.points),
                                ),
                                backgroundColor: task.isCompleted
                                    ? Colors.green.shade100
                                    : Colors.orange.shade100,
                                labelStyle: const TextStyle(
                                  fontSize: 11,
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: Text(l10n.close),
            ),
          ],
        );
      },
    );
  }
}