import 'package:flutter/material.dart';

import '../models/student.dart';
import 'student_avatar.dart';

class StudentCard extends StatelessWidget {
  const StudentCard({
    super.key,
    required this.student,
    required this.onSessionTap,
  });

  final Student student;
  final ValueChanged<int> onSessionTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            Row(
              children: [
                StudentAvatar(name: student.name, color: student.avatarColor),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        student.name,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        student.course,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: student.avatarColor.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    '${(student.attendanceRatio * 100).toStringAsFixed(0)}%',
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: student.avatarColor,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (int index = 0; index < student.sessions.length; index++)
                  FilterChip(
                    selected: student.sessions[index],
                    onSelected: (_) => onSessionTap(index),
                    avatar: Icon(
                      student.sessions[index]
                          ? Icons.check_circle_rounded
                          : Icons.cancel_rounded,
                      size: 18,
                      color: student.sessions[index]
                          ? const Color(0xFF169B62)
                          : theme.colorScheme.error,
                    ),
                    label: Text(
                      'Session ${index + 1} ${student.sessions[index] ? 'Present' : 'Absent'}',
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
