import 'package:flutter/material.dart';

import '../models/app_user.dart';
import 'helpers.dart';

class MemberRow extends StatelessWidget {
  final int rank;
  final AppUser user;
  final int completedTasks;
  final int openTasks;
  final int totalTasks;
  final VoidCallback onTap;

  const MemberRow({
    super.key,
    required this.rank,
    required this.user,
    required this.completedTasks,
    required this.openTasks,
    required this.totalTasks,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final Color avatarColor = getAvatarColor(user.name);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
        decoration: const BoxDecoration(
          border: Border(
            bottom: BorderSide(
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
                getInitials(user.name),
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
                      _buildBadge('$completedTasks ✅', Colors.green),
                      const SizedBox(width: 4),
                      _buildBadge('$openTasks ⏳', Colors.orange),
                      const SizedBox(width: 4),
                      _buildBadge('$totalTasks 📋', Colors.grey),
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

  Widget _buildBadge(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 10,
          color: color,
        ),
      ),
    );
  }
}