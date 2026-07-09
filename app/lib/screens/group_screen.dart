//import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import 'create_task_screen.dart';
import '../states/task_state.dart';
import '../states/group_state.dart';
import 'create_group_screen.dart';

// =========================================================================
// 1. ARCHITEKTUR: DER INTERNE NAVIGATOR FÜR DEN AUFGABEN-TAB
// =========================================================================

// Umbenannt von AufgabenTabSystem zu GroupScreen,
// damit MainNavigation den Screen direkt importieren kann.
class GroupScreen extends StatelessWidget {
  const GroupScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final groupState = context.watch<GroupState>();
    final group = groupState.group;

    if (group == null) {
      return const CreateGroupScreen();
    }

    context.read<TaskState>().loadTasksForGroupOnce(group.id);

    return Navigator(
      key: GlobalKey<NavigatorState>(),
      initialRoute: '/',
      onGenerateRoute: (RouteSettings settings) {
        Widget page;
        switch (settings.name) {
          case '/':
            page = const AufgabenUebersichtScreen();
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
            page = const AufgabenUebersichtScreen();
        }
        return MaterialPageRoute(builder: (_) => page, settings: settings);
      },
    );
  }
}

// =========================================================================
// 2. HAUPTSCREEN: AUFGABEN-ÜBERSICHT (DEIN ERSTER SCREEN)
// =========================================================================
class AufgabenUebersichtScreen extends StatelessWidget {
  const AufgabenUebersichtScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const Color greenColor = Color(0xFF67B26F);
    const Color greyColor = Color(0xFFD9D9D9);
    final l10n = AppLocalizations.of(context)!;
    final groupName = context.watch<GroupState>().group?.name ?? l10n.groupName;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header
            Container(
              height: 90,
              decoration: const BoxDecoration(
                border: Border(bottom: BorderSide(color: greyColor, width: 1.0)),
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Text(
                    groupName,
                    style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.black),
                  ),
                ],
              ),
            ),
            // Inhalt / Kacheln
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
                    // Fortschrittsbalken (30/100)
                    Container(
                      height: 22,
                      width: 220,
                      decoration: BoxDecoration(
                        color: greyColor,
                        border: Border.all(color: Colors.black),
                      ),
                      child: FractionallySizedBox(
                        alignment: Alignment.centerLeft,
                        widthFactor: 0.3,
                        child: Container(color: greenColor),
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text("30 / 100", style: TextStyle(color: Colors.black)),
                    const SizedBox(height: 40),
                    // Plus Button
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
// 3. DIE UNTER-SCREENS (EXAKT NACH DEINEM FIGMA-DROP-DOWN)
// =========================================================================

// --- RANKING ---
class RankingScreen extends StatelessWidget {
  const RankingScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return _SubScreenScaffold(
      title: l10n.ranking,
      child: Column(
        children: [
          _buildRow('${l10n.rank} 1:', 'User 1 (12 ${l10n.points})'),
          _buildRow('${l10n.rank} 2:', 'User 2 (9 ${l10n.points})'),
          _buildRow('${l10n.rank} 3:', 'User 3 (6 ${l10n.points})'),
        ],
      ),
    );
  }
}

// --- MITGLIEDER ---
class MitgliederScreen extends StatelessWidget {
  const MitgliederScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return _SubScreenScaffold(
      title: l10n.members,
      child: Column(
        children: [
          _buildRow("Nutzer 1", ""),
          _buildRow("Nutzer 2", ""),
          _buildRow("Nutzer 3", ""),
        ],
      ),
    );
  }
}

// --- OFFENE AUFGABEN ---
class OffeneAufgabenScreen extends StatelessWidget {
  const OffeneAufgabenScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final openTasks = context.watch<TaskState>().tasks
        .where((t) => !t.isCompleted)
        .toList();

    return _SubScreenScaffold(
      title: l10n.openTasks,
      child: Column(
        children: openTasks.isEmpty
            ? [Text(l10n.noOpenTask)]
            : openTasks.map((t) => _buildTaskRow(t.title, true)).toList(),
      ),
    );
  }
}

// --- ZUGEWIESENE AUFGABEN ---
class ZugewieseneAufgabenScreen extends StatelessWidget {
  const ZugewieseneAufgabenScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return _SubScreenScaffold(
      title: l10n.assignedTasks,
      child: Column(
        children: [
          _buildTaskRow("Miete überweisen (B, K, B, L)", false),
          _buildTaskRow("Staubsaugen (2, B)", false),
        ],
      ),
    );
  }
}

// --- ERLEDIGTE AUFGABEN ---
class ErledigteAufgabenScreen extends StatelessWidget {
  const ErledigteAufgabenScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return _SubScreenScaffold(
      title: l10n.closedTasks,
      child: Column(
        children: [
          _buildDoneTask("Task 1", "Datum * Name * Punkte"),
          _buildDoneTask("Task 1", "Datum * Name * Punkte"),
        ],
      ),
    );
  }
}

// =========================================================================
// 4. HELPER-WIDGETS FÜR SCHNELLE STRUKTUREN & LOOK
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

Widget _buildRow(String label, String value) {
  return Container(
    padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 10),
    decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: Color(0xFFEFEFEF)))),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
        Text(value, style: const TextStyle(color: Colors.black54)),
      ],
    ),
  );
}

Widget _buildTaskRow(String taskName, bool showPlus) {
  return Container(
    margin: const EdgeInsets.only(bottom: 10),
    padding: const EdgeInsets.all(12),
    color: const Color(0xFFEAE6FF),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(taskName, style: const TextStyle(color: Colors.black)),
        if (showPlus) const Icon(Icons.add_circle_outline, color: Colors.black),
      ],
    ),
  );
}

Widget _buildDoneTask(String title, String subtitle) {
  return ListTile(
    leading: const Icon(Icons.check, color: Colors.green),
    title: Text(title, style: const TextStyle(decoration: TextDecoration.lineThrough, color: Colors.black)),
    subtitle: Text(subtitle, style: const TextStyle(color: Colors.grey)),
  );
}