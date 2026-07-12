import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/app_theme.dart';
import '../states/user_state.dart';
import '../states/task_state.dart';
import '../states/group_state.dart';
import '../models/app_user.dart';
import '../widgets/member_row.dart';
import '../widgets/stat_badge.dart';
//import '../widgets/helpers.dart';

class MitgliederScreen extends StatelessWidget {
  const MitgliederScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final userState = context.watch<UserState>();
    final taskState = context.watch<TaskState>();
    final groupState = context.watch<GroupState>();

    final users = userState.users;
    final group = groupState.group;
    final groupName = group?.name ?? '';
    final groupId = group?.id ?? '';
    final groupMembers = group?.memberIds ?? [];

    final groupUsers = users.where((user) =>
      groupMembers.contains(user.id)
    ).toList();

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
          icon: Icon(Icons.arrow_back, color: AppColors.textPrimary),
          onPressed: () => Navigator.of(context).pop(),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1.0),
          child: Container(color: AppColors.border, height: 1.0),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: sortedUsers.isEmpty
            ? const Center(
                child: Text(
                  "Keine Mitglieder in dieser Gruppe",
                  style: TextStyle(color: AppColors.textSecondary),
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
                            .where((task) => task.assignedUserId == user.id)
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
                          onTap: () => _showUserTasks(context, user.id, user.name),
                        );
                      }).toList(),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: ElevatedButton.icon(
                      onPressed: () => _showAddMemberDialog(context),
                      icon: const Icon(Icons.person_add),
                      label: const Text('Mitglied hinzufügen'),
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size(double.infinity, 50),
                      ),
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  void _showAddMemberDialog(BuildContext context) {
    final userState = context.read<UserState>();
    final groupState = context.read<GroupState>();
    final groupMembers = groupState.group?.memberIds ?? [];

    final availableUsers = userState.users
        .where((user) => !groupMembers.contains(user.id))
        .toList();

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) {
          String searchQuery = '';
          List<AppUser> filteredUsers = availableUsers;

          return AlertDialog(
            title: const Text('Mitglied hinzufügen'),
            content: SizedBox(
              width: double.maxFinite,
              height: 400,
              child: Column(
                children: [
                  TextField(
                    decoration: const InputDecoration(
                      hintText: 'Benutzer suchen...',
                      prefixIcon: Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                      ),
                      contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    ),
                    onChanged: (value) {
                      setState(() {
                        searchQuery = value.toLowerCase();
                        filteredUsers = availableUsers.where((user) =>
                          user.name.toLowerCase().contains(searchQuery) ||
                          user.id.toLowerCase().contains(searchQuery)
                        ).toList();
                      });
                    },
                  ),
                  const SizedBox(height: 12),
                  Expanded(
                    child: availableUsers.isEmpty
                        ? const Center(
                            child: Text(
                              'Alle User sind bereits in dieser Gruppe',
                              style: TextStyle(color: AppColors.textSecondary),
                            ),
                          )
                        : filteredUsers.isEmpty
                            ? const Center(
                                child: Text(
                                  'Keine User gefunden',
                                  style: TextStyle(color: AppColors.textSecondary),
                                ),
                              )
                            : ListView.builder(
                                itemCount: filteredUsers.length,
                                itemBuilder: (context, index) {
                                  final user = filteredUsers[index];
                                  return ListTile(
                                    leading: CircleAvatar(
                                      backgroundColor: Colors.blue.shade100,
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
                                    onTap: () => _addMemberToGroup(context, user.id),
                                  );
                                },
                              ),
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Schließen'),
              ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _addMemberToGroup(BuildContext context, String userId) async {
    try {
      final groupState = context.read<GroupState>();
      final group = groupState.group;

      if (group == null) {
        throw Exception('Keine Gruppe gefunden');
      }

      await groupState.addMemberToGroup(group.id, userId);

      if (context.mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Mitglied wurde erfolgreich hinzugefügt!'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Fehler beim Hinzufügen: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  void _showUserTasks(BuildContext context, String userId, String userName) {
    final taskState = context.read<TaskState>();

    final userTasks = taskState.tasks
        .where((task) => task.assignedUserId == userId)
        .toList();

    final openTasks = userTasks.where((task) => !task.isCompleted).toList();
    final completedTasks = userTasks.where((task) => task.isCompleted).toList();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            CircleAvatar(
              radius: 16,
              backgroundColor: Colors.blue.shade100,
              child: Text(
                userName.isNotEmpty ? userName[0].toUpperCase() : '?',
                style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(width: 8),
            Text('Aufgaben von $userName'),
          ],
        ),
        content: SizedBox(
          width: double.maxFinite,
          height: 350,
          child: userTasks.isEmpty
              ? const Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.task_alt, size: 48, color: Colors.grey),
                      SizedBox(height: 8),
                      Text(
                        'Keine Aufgaben zugewiesen',
                        style: TextStyle(color: AppColors.textSecondary),
                      ),
                    ],
                  ),
                )
              : Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        StatBadge(text: '📋 ${userTasks.length} total', color: Colors.blue),
                        StatBadge(text: '⏳ ${openTasks.length} offen', color: Colors.orange),
                        StatBadge(text: '✅ ${completedTasks.length} erledigt', color: Colors.green),
                      ],
                    ),
                    const SizedBox(height: 12),
                    const Divider(),
                    Expanded(
                      child: ListView.builder(
                        itemCount: userTasks.length,
                        itemBuilder: (context, index) {
                          final task = userTasks[index];
                          return ListTile(
                            leading: CircleAvatar(
                              backgroundColor: task.isCompleted
                                  ? Colors.green.shade100
                                  : Colors.orange.shade100,
                              child: Icon(
                                task.isCompleted ? Icons.check : Icons.pending,
                                color: task.isCompleted ? Colors.green : Colors.orange,
                                size: 18,
                              ),
                            ),
                            title: Text(
                              task.title,
                              style: TextStyle(
                                decoration: task.isCompleted
                                    ? TextDecoration.lineThrough
                                    : null,
                                color: task.isCompleted ? Colors.grey : Colors.black,
                              ),
                            ),
                            subtitle: Text(
                              'Punkte: ${task.points} • ${task.isCompleted ? "Erledigt" : "Offen"}',
                            ),
                            trailing: Chip(
                              label: Text('${task.points} Pkt'),
                              backgroundColor: task.isCompleted
                                  ? Colors.green.shade100
                                  : Colors.orange.shade100,
                              labelStyle: const TextStyle(fontSize: 11),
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
            onPressed: () => Navigator.pop(context),
            child: const Text('Schließen'),
          ),
        ],
      ),
    );
  }
}