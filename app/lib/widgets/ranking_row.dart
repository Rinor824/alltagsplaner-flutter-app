import 'package:flutter/material.dart';

class RankingRow extends StatelessWidget {
  final int rank;
  final String name;
  final int points;
  final bool isTopRank;

  const RankingRow({
    super.key,
    required this.rank,
    required this.name,
    required this.points,
    required this.isTopRank,
  });

  @override
  Widget build(BuildContext context) {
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
            Icon(medalIcon, color: medalColor, size: 28),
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