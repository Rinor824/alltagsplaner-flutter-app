import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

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
    const Color greenColor = Color(0xFF67B26F);
    const Color greyColor = Color(0xFFD9D9D9);
    final l10n = AppLocalizations.of(context)!;
    final userState = context.watch<UserState>();
    final userName = userState.user?.name ?? 'Benutzer';
    final userId = userState.user?.id ?? '';

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        titleSpacing: 0,
        title: Row(
          children: [
            // 👤 LINKER TEIL: Benutzername + ID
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
            // 📌 RECHTERTEIL: Gruppenname + ID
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
                        icon: const Icon(Icons.add, color: Colors.black, size: 30),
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
    required double progress,
    required int totalPoints,
    required int maxPoints,
    required int completedTasks,
    required int totalTasks,
    required Color greenColor,
    required Color greyColor,
  }) {
    return Column(
      children: [
        Container(
          height: 22,
          width: 220,
          decoration: BoxDecoration(
            color: greyColor,
            border: Border.all(color: Colors.black),
          ),
          child: FractionallySizedBox(
            alignment: Alignment.centerLeft,
            widthFactor: progress.clamp(0.0, 1.0),
            child: Container(
              color: greenColor,
              child: totalTasks > 0
                  ? Center(
                      child: Text(
                        '${(progress * 100).round()}%',
                        style: const TextStyle(
                          color: Colors.white,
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
          '$totalPoints / $maxPoints Punkte • $completedTasks / $totalTasks Aufgaben erledigt',
          style: const TextStyle(color: Colors.black, fontSize: 14),
        ),
        if (maxPoints > 0) ...[
          const SizedBox(height: 4),
          Text(
            '${(progress * 100).round()}% abgeschlossen',
            style: TextStyle(
              color: progress >= 0.5 ? Colors.green[700] : Colors.orange[700],
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
        if (totalTasks == 0) ...[
          const SizedBox(height: 4),
          const Text(
            'Noch keine Aufgaben in dieser Gruppe',
            style: TextStyle(
              color: Colors.grey,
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
            color: const Color(0xFFFBFBFB),
            border: Border.all(color: const Color(0xFFD9D9D9), width: 1.0),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title, style: const TextStyle(fontSize: 16, color: Colors.black)),
              const Icon(Icons.chevron_right, color: Colors.black),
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
          ? const Center(
              child: Text(
                "Keine Mitglieder in dieser Gruppe",
                style: TextStyle(color: Colors.grey),
              ),
            )
          : ListView(
              children: sortedUsers.asMap().entries.map((entry) {
                final index = entry.key;
                final user = entry.value;
                final rank = index + 1;
                
                return _buildRankingRow(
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
    required int rank,
    required String name,
    required int points,
    required bool isTopRank,
  }) {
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
              '$points Punkte',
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
// 4. MITGLIEDER - MIT SUCHFUNKTION + FIRESTORE-SPEICHERUNG
// =========================================================================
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
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              groupName,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            Text(
              'ID: $groupId',
              style: const TextStyle(
                fontSize: 11,
                color: Colors.grey,
                fontWeight: FontWeight.normal,
              ),
            ),
          ],
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1.0),
          child: Container(color: const Color(0xFFD9D9D9), height: 1.0),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: sortedUsers.isEmpty
            ? const Center(
                child: Text(
                  "Keine Mitglieder in dieser Gruppe",
                  style: TextStyle(color: Colors.grey),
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
                            .where((task) => user.taskIds.contains(task.id))
                            .toList();
                        final completedTasks = userTasks
                            .where((task) => task.isCompleted)
                            .length;
                        final openTasks = userTasks.length - completedTasks;
                        
                        return _buildMemberRow(
                          rank: rank,
                          user: user,
                          points: user.points,
                          completedTasks: completedTasks,
                          openTasks: openTasks,
                          totalTasks: userTasks.length,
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
                              style: TextStyle(color: Colors.grey),
                            ),
                          )
                        : filteredUsers.isEmpty
                            ? const Center(
                                child: Text(
                                  'Keine User gefunden',
                                  style: TextStyle(color: Colors.grey),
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

  Widget _buildMemberRow({
    required int rank,
    required AppUser user,
    required int points,
    required int completedTasks,
    required int openTasks,
    required int totalTasks,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: rank <= 3 ? Colors.amber.shade200 : const Color(0xFFEFEFEF),
            width: rank <= 3 ? 2 : 1,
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
          Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              color: rank <= 3 ? Colors.amber.shade100 : Colors.grey[200],
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                '$rank',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: rank <= 3 ? Colors.amber.shade800 : Colors.black54,
                  fontSize: 14,
                ),
              ),
            ),
          ),
          
          const SizedBox(width: 12),
          
          CircleAvatar(
            backgroundColor: Colors.blue.shade100,
            radius: 20,
            child: Text(
              user.name.isNotEmpty ? user.name[0].toUpperCase() : '?',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.blue.shade700,
                fontSize: 16,
              ),
            ),
          ),
          const SizedBox(width: 12),
          
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  user.name,
                  style: TextStyle(
                    fontWeight: rank <= 3 ? FontWeight.bold : FontWeight.normal,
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
          
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: rank <= 3 ? Colors.amber.shade100 : Colors.grey.shade200,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              '$points Pkt',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: rank <= 3 ? Colors.amber.shade800 : Colors.black54,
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
          ? const Center(child: Text("Keine offenen Aufgaben in dieser Gruppe"))
          : ListView(
              children: openTasks.map((task) => Column(
                children: [
                  _buildTaskTile(
                    task.title,
                    task.description,
                    task.points,
                    task.dueDate,
                    false,
                    false,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12.0),
                    child: ElevatedButton.icon(
                      onPressed: () => _assignTaskToMe(context, task.id!),
                      icon: const Icon(Icons.person_add, size: 16),
                      label: const Text('Mir zuweisen'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                        minimumSize: const Size(double.infinity, 36),
                      ),
                    ),
                  ),
                ],
              )).toList(),
            ),
    );
  }

  Future<void> _assignTaskToMe(BuildContext context, String taskId) async {
    final currentUserId = context.read<UserState>().user?.id;
    if (currentUserId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Kein Benutzer eingeloggt')),
      );
      return;
    }
    
    try {
      // 🔥 HIER IST DER WICHTIGE CALL
      await context.read<TaskState>().assignTaskToUser(taskId, currentUserId);
      
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Aufgabe wurde dir erfolgreich zugewiesen!'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Fehler beim Zuweisen: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }
}

// =========================================================================
// 6. ZUGEWIESENE AUFGABEN - NUR MIT ZUWEISUNG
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
          ? const Center(child: Text("Keine zugewiesenen Aufgaben in dieser Gruppe"))
          : ListView(
              children: assignedTasks.map((task) => _buildTaskTile(
                task.title,
                task.description,
                task.points,
                task.dueDate,
                true,
                false,
              )).toList(),
            ),
    );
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
          ? const Center(child: Text("Keine erledigten Aufgaben in dieser Gruppe"))
          : ListView(
              children: completedTasks.map((task) => _buildTaskTile(
                task.title,
                task.description,
                task.points,
                task.dueDate,
                task.assignedUserId != null,
                true,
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
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(title, style: const TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1.0),
          child: Container(color: const Color(0xFFD9D9D9), height: 1.0),
        ),
      ),
      body: Padding(padding: const EdgeInsets.all(20.0), child: child),
    );
  }
}

Widget _buildTaskTile(
  String title,
  String description,
  int points,
  DateTime dueDate,
  bool isAssigned,
  bool isCompleted,
) {
  return Card(
    margin: const EdgeInsets.only(bottom: 10),
    child: Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isCompleted 
            ? Colors.green[50] 
            : isAssigned 
                ? Colors.blue[50] 
                : Colors.grey[50],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: isCompleted 
              ? Colors.green 
              : isAssigned 
                  ? Colors.blue 
                  : Colors.grey[300]!,
          width: 1,
        ),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: isCompleted 
                ? Colors.green 
                : isAssigned 
                    ? Colors.blue 
                    : Colors.grey,
            radius: 16,
            child: Icon(
              isCompleted 
                  ? Icons.check 
                  : isAssigned 
                      ? Icons.person 
                      : Icons.pending,
              color: Colors.white,
              size: 16,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    decoration: isCompleted ? TextDecoration.lineThrough : null,
                    color: isCompleted ? Colors.grey[600] : Colors.black,
                  ),
                ),
                if (description.isNotEmpty)
                  Text(
                    description,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                      decoration: isCompleted ? TextDecoration.lineThrough : null,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                Row(
                  children: [
                    Icon(Icons.calendar_today, size: 12, color: Colors.grey[600]),
                    const SizedBox(width: 4),
                    Text(
                      '${dueDate.day}.${dueDate.month}.${dueDate.year}',
                      style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                    ),
                    const SizedBox(width: 12),
                    Icon(Icons.star, size: 12, color: Colors.amber),
                    const SizedBox(width: 4),
                    Text(
                      '$points Pkt',
                      style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                    ),
                    if (isAssigned && !isCompleted) ...[
                      const SizedBox(width: 12),
                      Icon(Icons.person, size: 12, color: Colors.blue),
                      const SizedBox(width: 4),
                      Text(
                        'Zugewiesen',
                        style: TextStyle(fontSize: 12, color: Colors.blue),
                      ),
                    ],
                    if (isCompleted) ...[
                      const SizedBox(width: 12),
                      Icon(Icons.check_circle, size: 12, color: Colors.green),
                      const SizedBox(width: 4),
                      Text(
                        'Erledigt',
                        style: TextStyle(fontSize: 12, color: Colors.green),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
          Chip(
            label: Text('$points Pkt'),
            backgroundColor: isCompleted 
                ? Colors.green[100] 
                : isAssigned 
                    ? Colors.blue[100] 
                    : Colors.grey[200],
            labelStyle: const TextStyle(fontSize: 11),
          ),
        ],
      ),
    ),
  );
}