import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../states/user_state.dart';
import '../models/app_user.dart';
import 'helpers.dart';

class TaskCardWidget extends StatelessWidget {
  final String title;
  final String description;
  final int points;
  final DateTime dueDate;
  final String? assignedUserId;
  final bool isCompleted;

  const TaskCardWidget({
    super.key,
    required this.title,
    required this.description,
    required this.points,
    required this.dueDate,
    this.assignedUserId,
    required this.isCompleted,
  });

  @override
  Widget build(BuildContext context) {
    final userState = Provider.of<UserState>(context, listen: false);

    String assignedUserName = '';
    Color avatarColor = Colors.grey;

    if (assignedUserId != null && assignedUserId!.isNotEmpty) {
      try {
        final user = userState.users.firstWhere(
          (u) => u.id == assignedUserId,
          orElse: () => AppUser(
            id: assignedUserId!,
            name: assignedUserId!,
            points: 0,
            taskIds: [],
          ),
        );
        assignedUserName = user.name;
        avatarColor = getAvatarColor(user.name);
      } catch (e) {
        assignedUserName = assignedUserId!;
      }
    }

    final bool isAssigned = assignedUserId != null && assignedUserId!.isNotEmpty;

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
                  getInitials(assignedUserName),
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
                            '$points Pkt',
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
                              assignedUserName.isNotEmpty ? assignedUserName : 'Zugewiesen',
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
                                : '✅ Erledigt',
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
}