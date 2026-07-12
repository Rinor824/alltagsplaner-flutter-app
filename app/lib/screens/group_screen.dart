import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../states/task_state.dart';
import '../states/group_state.dart';
import 'create_group_screen.dart';
import 'aufgaben_uebersicht.dart';
import 'ranking_screen.dart';
import 'mitglieder_screen.dart';
import 'offene_aufgaben_screen.dart';
import 'zugewiesene_aufgaben_screen.dart';
import 'erledigte_aufgaben_screen.dart';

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