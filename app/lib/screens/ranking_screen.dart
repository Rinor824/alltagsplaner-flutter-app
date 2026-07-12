import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../states/user_state.dart';
import '../states/group_state.dart';
import '../models/app_user.dart';
import '../widgets/sub_screen_scaffold.dart';
import '../widgets/ranking_row.dart';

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

    return SubScreenScaffold(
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
                return RankingRow(
                  rank: rank,
                  name: user.name,
                  points: user.points,
                  isTopRank: rank <= 3,
                );
              }).toList(),
            ),
    );
  }
}