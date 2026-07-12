import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/app_theme.dart';
import '../l10n/app_localizations.dart';
import 'create_task_screen.dart';
import '../states/task_state.dart';
import '../states/group_state.dart';
import '../states/user_state.dart';
import '../models/app_user.dart';
import 'create_group_screen.dart';

// =========================================================================
// 1. ARCHITEKTUR: DER INTERNE NAVIGATOR FÜR DEN AUFGABEN-TAB
// =========================================================================

class GroupScreen extends StatelessWidget {
  const GroupScreen({super.key});
  
  @override
  Widget build(BuildContext context) {
    final groupState = context.watch<GroupState>();
    final group = groupState.group;
    final taskState = context.watch<TaskState>();

    if (group == null) {
      return const CreateGroupScreen();
    }

    context.read<TaskState>().loadTasksForGroup(group.id);
    final allTasks = taskState.tasks;
    final groupTasks = allTasks.where((task) => task.groupId == group.id).toList();
    final completedTasks = groupTasks.where((task) => task.isCompleted).toList();
    
    final totalPoints = completedTasks.fold(0, (sum, task) => sum + task.points);
    final maxPoints = groupTasks.fold(0, (sum, task) => sum + task.points);
    final progress = maxPoints > 0 ? totalPoints / maxPoints : 0.0;

    return Navigator(
      key: GlobalKey<NavigatorState>(),
      initialRoute: '/',
      onGenerateRoute: (RouteSettings settings) {
        Widget page;
        switch (settings.name) {
          case '/':
            page = AufgabenUebersichtScreen(
              groupName: group.name,
              groupId: group.id,
              progress: progress,
              totalPoints: totalPoints,
              maxPoints: maxPoints,
              completedTasks: completedTasks.length,
              totalTasks: groupTasks.length,
            );
            break;
          case '/ranking':
            page = const RankingScreen();
            break;
          case '/mitglieder':
            page = const MitgliederScreen();
            break;
          case '/offene_aufgaben':
            page = const OffeneAufgabenScreen();
            break;
          case '/zugewiesene_aufgaben':
            page = const ZugewieseneAufgabenScreen();
            break;
          case '/erledigte_aufgaben':
            page = const ErledigteAufgabenScreen();
            break;
          default:
            page = AufgabenUebersichtScreen(
              groupName: group.name,
              groupId: group.id,
              progress: progress,
              totalPoints: totalPoints,
              maxPoints: maxPoints,
              completedTasks: completedTasks.length,
              totalTasks: groupTasks.length,
            );
        }
        return MaterialPageRoute(builder: (_) => page, settings: settings);
      },
    );
  }
}

// =========================================================================
// 2. HAUPTSCREEN: AUFGABEN-ÜBERSICHT
// =========================================================================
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
    const Color greenColor = AppColors.success;
    const Color greyColor = AppColors.border;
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
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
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
                          userName.isNotEmpty ? userName[0].toUpperCase() : '?',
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
            ),
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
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
            ),
            const SizedBox(width: 16),
          ],
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1.0),
          child: Container(color: greyColor, height: 1.0),
        ),
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 30.0, vertical: 20.0),
                child: Column(
                  children: [
                    _buildTile(context, l10n.ranking, '/ranking'),
                    _buildTile(context, l10n.members, '/mitglieder'),
                    _buildTile(context, l10n.openTasks, '/offene_aufgaben'),
                    _buildTile(context, l10n.assignedTasks, '/zugewiesene_aufgaben'),
                    _buildTile(context, l10n.closedTasks, '/erledigte_aufgaben'),
                    const SizedBox(height: 40),
                    
                    _buildProgressBar(
                      context: context,
                      progress: progress,
                      totalPoints: totalPoints,
                      maxPoints: maxPoints,
                      completedTasks: completedTasks,
                      totalTasks: totalTasks,
                      greenColor: greenColor,
                      greyColor: greyColor,
                    ),
                    
                    const SizedBox(height: 40),
                    CircleAvatar(
                      radius: 30,
                      backgroundColor: greenColor,
                      child: IconButton(
                        icon: Icon(Icons.add, color: AppColors.textPrimary, size: 30),
                        onPressed: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(builder: (_) => const CreateTaskScreen()),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProgressBar({
  required BuildContext context,
  required double progress,
  required int totalPoints,
  required int maxPoints,
  required int completedTasks,
  required int totalTasks,
  required Color greenColor,
  required Color greyColor,
}) {
  final l10n = AppLocalizations.of(context)!;
  final progressPercent = (progress * 100).round();

  return Column(
    children: [
      Container(
        height: 22,
        width: 220,
        decoration: BoxDecoration(
          color: greyColor,
          border: Border.all(color: AppColors.textPrimary),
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

  Widget _buildTile(BuildContext context, String title, String routeName) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: InkWell(
        onTap: () => Navigator.of(context).pushNamed(routeName),
        child: Container(
          height: 50,
          padding: const EdgeInsets.symmetric(horizontal: 15),
          decoration: BoxDecoration(
            color: AppColors.surface,
            border: Border.all(color: AppColors.border, width: 1.0),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title, style: TextStyle(fontSize: 16, color: AppColors.textPrimary)),
              Icon(Icons.chevron_right, color: AppColors.textPrimary),
            ],
          ),
        ),
      ),
    );
  }
}

// =========================================================================
// 3. RANKING - NUR USER DER AKTUELLEN GRUPPE
// =========================================================================
class RankingScreen extends StatelessWidget {
  const RankingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final userState = context.watch<UserState>();
    final groupState = context.watch<GroupState>();
    
    final groupMembers = groupState.group?.memberIds ?? [];
    final users = userState.users
        .where((user) => groupMembers.contains(user.id))
        .toList();
    
    final sortedUsers = List<AppUser>.from(users)
      ..sort((a, b) => b.points.compareTo(a.points));

    return _SubScreenScaffold(
      title: l10n.ranking,
      child: sortedUsers.isEmpty
          ? Center(
              child: Text(
                l10n.noMembersInGroup,
                style: TextStyle(color:  AppColors.textSecondary),
              ),
            )
          : ListView(
              children: sortedUsers.asMap().entries.map((entry) {
                final index = entry.key;
                final user = entry.value;
                final rank = index + 1;
                
                return _buildRankingRow(
                  context: context,
                  rank: rank,
                  name: user.name,
                  points: user.points,
                  isTopRank: rank <= 3,
                );
              }).toList(),
            ),
    );
  }

  Widget _buildRankingRow({
    required BuildContext context,
    required int rank,
    required String name,
    required int points,
    required bool isTopRank,
  }) {
    final l10n = AppLocalizations.of(context)!;
    Color? medalColor;
    IconData? medalIcon;
    
    if (rank == 1) {
      medalColor = Colors.amber;
      medalIcon = Icons.emoji_events;
    } else if (rank == 2) {
      medalColor = Colors.grey[400];
      medalIcon = Icons.emoji_events;
    } else if (rank == 3) {
      medalColor = Colors.brown[300];
      medalIcon = Icons.emoji_events;
    }

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: rank == 1 ? Colors.amber.shade200 : const Color(0xFFEFEFEF),
            width: rank == 1 ? 2 : 1,
          ),
        ),
        color: rank == 1 
            ? Colors.amber.shade50 
            : rank == 2 
                ? Colors.grey.shade50 
                : rank == 3 
                    ? Colors.brown.shade50 
                    : null,
      ),
      child: Row(
        children: [
          if (isTopRank) ...[
            Icon(
              medalIcon,
              color: medalColor,
              size: 28,
            ),
            const SizedBox(width: 8),
            Text(
              '#$rank',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: medalColor,
                fontSize: 16,
              ),
            ),
          ] else ...[
            Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                color: Colors.grey[200],
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  '$rank',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.black54,
                    fontSize: 14,
                  ),
                ),
              ),
            ),
          ],
          
          const SizedBox(width: 16),
          
          Expanded(
            child: Text(
              name,
              style: TextStyle(
                fontWeight: isTopRank ? FontWeight.bold : FontWeight.normal,
                fontSize: isTopRank ? 16 : 14,
                color: isTopRank ? Colors.black : Colors.black87,
              ),
            ),
          ),
          
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: isTopRank 
                  ? Colors.amber.shade100 
                  : Colors.grey.shade200,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              l10n.pointsValue(points),
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: isTopRank ? Colors.amber.shade800 : Colors.black54,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// =========================================================================
// 4. MITGLIEDER - MIT SUCHFUNKTION + FIRESTORE-SPEICHERUNG + USER-TASKS
// =========================================================================
class MitgliederScreen extends StatelessWidget {
  const MitgliederScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final userState = context.watch<UserState>();
    final taskState = context.watch<TaskState>();
    final groupState = context.watch<GroupState>();
    final l10n = AppLocalizations.of(context)!;
    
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
            ? Center(
                child: Text(
                  l10n.noMembersInGroup,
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
                        
                        return _buildMemberRow(
                          context: context,
                          rank: rank,
                          user: user,
                          completedTasks: completedTasks,
                          openTasks: openTasks,
                          totalTasks: totalTasks,
                        );
                      }).toList(),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: ElevatedButton.icon(
                      onPressed: () => _showAddMemberDialog(context),
                      icon: const Icon(Icons.person_add),
                      label: Text(l10n.addMember),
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
    final l10n = AppLocalizations.of(context)!;
    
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
            title: Text(l10n.addMember),
            content: SizedBox(
              width: double.maxFinite,
              height: 400,
              child: Column(
                children: [
                  TextField(
                    decoration: InputDecoration(
                      hintText: l10n.searchUser,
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
                        ? Center(
                            child: Text(
                              l10n.allUsersAlreadyInGroup,
                              style: TextStyle(color: AppColors.textSecondary),
                            ),
                          )
                        : filteredUsers.isEmpty
                            ? Center(
                                child: Text(
                                  l10n.noUsersFound,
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
                child: Text(l10n.close),
              ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _addMemberToGroup(BuildContext context, String userId) async {
    final l10n = AppLocalizations.of(context)!;
    try {
      final groupState = context.read<GroupState>();
      final group = groupState.group;
      
      if (group == null) {
        throw Exception(l10n.groupNotFound);
      }
      
      await groupState.addMemberToGroup(group.id, userId);
      
      if (context.mounted) {
        Navigator.pop(context);
        
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.memberAddedSuccessfully),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.addMemberFailed(e.toString())),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  void _showUserTasks(BuildContext context, String userId, String userName) {
    final l10n = AppLocalizations.of(context)!;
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
            Text(l10n.tasksOfUser(userName)),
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
                        style: TextStyle(color:  AppColors.textSecondary),
                      ),
                    ],
                  ),
                )
              : Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildStatBadge('📋 ${l10n.taskCountTotal}', Colors.blue),
                        _buildStatBadge('⏳ ${l10n.taskCountOpen(openTasks.length)}', Colors.orange),
                        _buildStatBadge('✅ ${l10n.taskCountCompleted(completedTasks.length)}', Colors.green),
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
                              'Punkte: ${task.points} • ${task.isCompleted ? l10n.completed : l10n.open}',
                            ),
                            trailing: Chip(
                              label: Text(l10n.pointsShort(task.points)),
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
            child: Text(l10n.close),
          ),
        ],
      ),
    );
  }

  Widget _buildStatBadge(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color, width: 1),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: color,
          fontSize: 12,
        ),
      ),
    );
  }

  // ========================================================================
  // MITGLIEDER-ZEILE - OHNE HIGHLIGHTING
  // ========================================================================
  Widget _buildMemberRow({
    required BuildContext context,
    required int rank,
    required AppUser user,
    required int completedTasks,
    required int openTasks,
    required int totalTasks,
  }) {
    final Color avatarColor = _getAvatarColor(user.name);
    
    return GestureDetector(
      onTap: () => _showUserTasks(context, user.id, user.name),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
        decoration: BoxDecoration(
          border: Border(
            bottom: const BorderSide(
              color: Color(0xFFEFEFEF),
              width: 1,
            ),
          ),
        ),
        child: Row(
          children: [
            // Rang
            Container(
              width: 28,
              height: 28,
              decoration: const BoxDecoration(
                color: Colors.grey,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  '$rank',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    fontSize: 14,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            
            // Avatar
            CircleAvatar(
              radius: 20,
              backgroundColor: avatarColor,
              child: Text(
                _getInitials(user.name),
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  fontSize: 14,
                ),
              ),
            ),
            const SizedBox(width: 12),
            
            // Name + ID + Statistik
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    user.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.normal,
                      fontSize: 16,
                      color: Colors.black,
                    ),
                  ),
                  Text(
                    'ID: ${user.id}',
                    style: const TextStyle(
                      fontSize: 11,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.green.shade100,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          '$completedTasks ✅',
                          style: TextStyle(
                            fontSize: 10,
                            color: Colors.green.shade700,
                          ),
                        ),
                      ),
                      const SizedBox(width: 4),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.orange.shade100,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          '$openTasks ⏳',
                          style: TextStyle(
                            fontSize: 10,
                            color: Colors.orange.shade700,
                          ),
                        ),
                      ),
                      const SizedBox(width: 4),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade200,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          '$totalTasks 📋',
                          style: TextStyle(
                            fontSize: 10,
                            color: Colors.grey.shade600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ========================================================================
  // HELPER: AVATAR FARBE
  // ========================================================================
  Color _getAvatarColor(String name) {
    final List<Color> colors = [
      Colors.red,
      Colors.pink,
      Colors.purple,
      Colors.deepPurple,
      Colors.indigo,
      Colors.blue,
      Colors.lightBlue,
      Colors.cyan,
      Colors.teal,
      Colors.green,
      Colors.lightGreen,
      Colors.lime,
      Colors.yellow,
      Colors.amber,
      Colors.orange,
      Colors.deepOrange,
      Colors.brown,
      Colors.grey,
      Colors.blueGrey,
    ];
    
    int hash = 0;
    for (int i = 0; i < name.length; i++) {
      hash = name.codeUnitAt(i) + ((hash << 5) - hash);
    }
    final int index = hash.abs() % colors.length;
    return colors[index];
  }

  // ========================================================================
  // HELPER: ERSTE 2 BUCHSTABEN
  // ========================================================================
  String _getInitials(String name) {
    if (name.isEmpty) return '?';
    if (name.length >= 2) {
      return name.substring(0, 2).toUpperCase();
    }
    return name.toUpperCase();
  }
}

// =========================================================================
// 5. OFFENE AUFGABEN - NUR OHNE ZUWEISUNG + ZUWEISUNGSKNOPF
// =========================================================================
class OffeneAufgabenScreen extends StatelessWidget {
  const OffeneAufgabenScreen({super.key});
  
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final groupState = context.watch<GroupState>();
    final groupId = groupState.group?.id ?? '';
    
    final openTasks = context.watch<TaskState>().tasks
        .where((task) => 
          task.groupId == groupId && 
          !task.isCompleted &&
          task.assignedUserId == null
        )
        .toList();

    return _SubScreenScaffold(
      title: l10n.openTasks,
      child: openTasks.isEmpty
          ? Center(
              child: Text(
                l10n.noOpenTasksInGroup,
                style: TextStyle(color: AppColors.textSecondary),
              ),
            )
          : ListView(
              children: openTasks.map((task) => Column(
                children: [
                  _buildTaskCard(
                    context,
                    title: task.title,
                    description: task.description,
                    points: task.points,
                    dueDate: task.dueDate,
                    assignedUserId: task.assignedUserId,
                    isCompleted: false,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12.0),
                    child: SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () => _assignTaskToMe(context, task.id!),
                        icon: const Icon(Icons.person_add, size: 18),
                        label: Text(l10n.assignToMe),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const Divider(height: 20),
                ],
              )).toList(),
            ),
    );
  }

  Future<void> _assignTaskToMe(BuildContext context, String taskId) async {
    final l10n = AppLocalizations.of(context)!;
    final currentUserId = context.read<UserState>().user?.id;
    if (currentUserId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.noLoggedInUser)),
      );
      return;
    }
    
    try {
      await context.read<TaskState>().assignTaskToUser(taskId, currentUserId);
      
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.taskAssignedSuccessfully),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              l10n.taskAssignmentFailed(e.toString()),
              ),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
  }
}

// =========================================================================
// 6. ZUGEWIESENE AUFGABEN - NUR MIT ZUWEISUNG + ERLEDIGEN BUTTON
// =========================================================================
class ZugewieseneAufgabenScreen extends StatelessWidget {
  const ZugewieseneAufgabenScreen({super.key});
  
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final groupState = context.watch<GroupState>();
    final groupId = groupState.group?.id ?? '';
    
    final assignedTasks = context.watch<TaskState>().tasks
        .where((task) => 
          task.groupId == groupId &&
          task.assignedUserId != null &&
          !task.isCompleted
        )
        .toList();

    return _SubScreenScaffold(
      title: l10n.assignedTasks,
      child: assignedTasks.isEmpty
          ? Center(
              child: Text(
                l10n.noAssignedTasksInGroup,
                style: TextStyle(color: AppColors.textSecondary),
              ),
            )
          : ListView(
              children: assignedTasks.map((task) => Column(
                children: [
                  _buildTaskCard(
                    context,
                    title: task.title,
                    description: task.description,
                    points: task.points,
                    dueDate: task.dueDate,
                    assignedUserId: task.assignedUserId,
                    isCompleted: false,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12.0),
                    child: SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () => _completeTask(context, task.id!, task.points),
                        icon: const Icon(Icons.check, size: 18),
                        label: Text(l10n.completeTaskWithPoints(task.points),),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const Divider(height: 20),
                ],
              )).toList(),
            ),
    );
  }

  Future<void> _completeTask(BuildContext context, String taskId, int points) async {
    final l10n = AppLocalizations.of(context)!;
    try {
      final taskState = context.read<TaskState>();
      
      // 🔥 Hole die Aufgabe mit der richtigen assignedUserId
      final task = taskState.tasks.firstWhere((t) => t.id == taskId);
      final assignedUserId = task.assignedUserId;
      
      if (assignedUserId == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.noAssignedUserFound)),
        );
        return;
      }
      
      // 🔥 Punkte gehen an assignedUserId (die Person, für die die Aufgabe ist)
      await taskState.completeTask(taskId, assignedUserId, points);
      
      if (context.mounted) {
        final userName = _getUserName(context, assignedUserId);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.taskCompletedForUser(
              points,
              userName,
              ),
              ),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              l10n.operationFailed(e.toString()),
              ),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  // 🔥 Hilfsmethode: User-Name aus ID holen
  String _getUserName(BuildContext context, String userId) {
    final userState = context.read<UserState>();
    final user = userState.getUserById(userId);
    return user?.name ?? userId;
  }
}
// =========================================================================
// 7. ERLEDIGTE AUFGABEN
// =========================================================================
class ErledigteAufgabenScreen extends StatelessWidget {
  const ErledigteAufgabenScreen({super.key});
  
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final groupState = context.watch<GroupState>();
    final groupId = groupState.group?.id ?? '';
    
    final completedTasks = context.watch<TaskState>().tasks
        .where((task) => task.groupId == groupId && task.isCompleted)
        .toList();

    return _SubScreenScaffold(
      title: l10n.closedTasks,
      child: completedTasks.isEmpty
          ? Center(
              child: Text(
                l10n.noCompletedTasksInGroup,
                style: TextStyle(color: AppColors.textSecondary),
              ),
            )
          : ListView(
              children: completedTasks.map((task) => _buildTaskCard(
                context,
                title: task.title,
                description: task.description,
                points: task.points,
                dueDate: task.dueDate,
                assignedUserId: task.assignedUserId,
                isCompleted: true,
              )).toList(),
            ),
    );
  }
}

// =========================================================================
// 8. HELPER-WIDGETS
// =========================================================================

class _SubScreenScaffold extends StatelessWidget {
  final String title;
  final Widget child;
  const _SubScreenScaffold({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(title, style: TextStyle(color: AppColors.textPrimary)),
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
      body: Padding(padding: const EdgeInsets.all(20.0), child: child),
    );
  }
}

// =========================================================================
// 9. TASK CARD - EINHEITLICHES DESIGN MIT USER-NAME UND AVATAR-FARBEN
// =========================================================================
Widget _buildTaskCard(
  BuildContext context,
  {
  required String title,
  required String description,
  required int points,
  required DateTime dueDate,
  required String? assignedUserId,
  required bool isCompleted,
}) {
  final l10n = AppLocalizations.of(context)!;
  final userState = Provider.of<UserState>(context, listen: false);
  
  String assignedUserName = '';
  Color avatarColor = Colors.grey;
  
  if (assignedUserId != null && assignedUserId.isNotEmpty) {
    try {
      final user = userState.users.firstWhere(
        (u) => u.id == assignedUserId,
        orElse: () => AppUser(
          id: assignedUserId,
          name: assignedUserId,
          points: 0,
          taskIds: [],
        ),
      );
      assignedUserName = user.name;
      avatarColor = _getAvatarColor(user.name);
    } catch (e) {
      assignedUserName = assignedUserId;
    }
  }

  final bool isAssigned = assignedUserId != null && assignedUserId.isNotEmpty;

  return Card(
    margin: const EdgeInsets.only(bottom: 8),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
      side: BorderSide(
        color: isCompleted 
            ? Colors.green.shade300 
            : isAssigned 
                ? Colors.blue.shade300 
                : Colors.grey.shade300,
        width: 1,
      ),
    ),
    child: Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: isCompleted 
            ? Colors.green.shade50 
            : isAssigned 
                ? Colors.blue.shade50 
                : Colors.grey.shade50,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          if (isAssigned) ...[
            CircleAvatar(
              radius: 18,
              backgroundColor: avatarColor,
              child: Text(
                _getInitials(assignedUserName),
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  fontSize: 12,
                ),
              ),
            ),
          ] else ...[
            CircleAvatar(
              backgroundColor: Colors.grey,
              radius: 18,
              child: Icon(
                Icons.pending,
                color: Colors.white,
                size: 20,
              ),
            ),
          ],
          const SizedBox(width: 14),
          
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    decoration: isCompleted ? TextDecoration.lineThrough : null,
                    color: isCompleted ? Colors.grey.shade600 : Colors.black87,
                    fontSize: 16,
                  ),
                ),
                if (description.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: Text(
                      description,
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey.shade600,
                        decoration: isCompleted ? TextDecoration.lineThrough : null,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 12,
                  runSpacing: 4,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.calendar_today, size: 14, color: Colors.grey.shade600),
                        const SizedBox(width: 4),
                        Text(
                          '${dueDate.day}.${dueDate.month}.${dueDate.year}',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey.shade600,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.star, size: 14, color: Colors.amber.shade700),
                        const SizedBox(width: 4),
                        Text(
                           l10n.pointsShort(points),
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Colors.amber.shade700,
                          ),
                        ),
                      ],
                    ),
                    if (isAssigned && !isCompleted) ...[
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.person, size: 14, color: Colors.blue.shade700),
                          const SizedBox(width: 4),
                          Text(
                            assignedUserName.isNotEmpty ? assignedUserName : l10n.assigned,
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.blue.shade700,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ],
                    if (isCompleted) ...[
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.green.shade100,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          assignedUserName.isNotEmpty 
                              ? '✅ $assignedUserName' 
                              : '✅ ${l10n.completed}',
                          style: TextStyle(
                            fontSize: 11,
                            color: Colors.green.shade700,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

// ========================================================================
// HELPER: AVATAR FARBE (gleiche wie bei Mitgliedern)
// ========================================================================
Color _getAvatarColor(String name) {
  final List<Color> colors = [
    Colors.red,
    Colors.pink,
    Colors.purple,
    Colors.deepPurple,
    Colors.indigo,
    Colors.blue,
    Colors.lightBlue,
    Colors.cyan,
    Colors.teal,
    Colors.green,
    Colors.lightGreen,
    Colors.lime,
    Colors.yellow,
    Colors.amber,
    Colors.orange,
    Colors.deepOrange,
    Colors.brown,
    Colors.grey,
    Colors.blueGrey,
  ];
  
  int hash = 0;
  for (int i = 0; i < name.length; i++) {
    hash = name.codeUnitAt(i) + ((hash << 5) - hash);
  }
  final int index = hash.abs() % colors.length;
  return colors[index];
}

// ========================================================================
// HELPER: ERSTE 2 BUCHSTABEN
// ========================================================================
String _getInitials(String name) {
  if (name.isEmpty) return '?';
  if (name.length >= 2) {
    return name.substring(0, 2).toUpperCase();
  }
  return name.toUpperCase();
}