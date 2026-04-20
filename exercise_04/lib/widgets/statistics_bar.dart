import 'package:flutter/material.dart';

import '../bloc/attendance_state.dart';

class StatisticsBar extends StatelessWidget {
  const StatisticsBar({super.key, required this.state});

  final AttendanceState state;

  @override
  Widget build(BuildContext context) {
    final average = state.classAverage * 100;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            Expanded(
              child: _StatItem(
                label: 'Class Average',
                value: '${average.toStringAsFixed(0)}%',
              ),
            ),
            Container(
              width: 1,
              height: 56,
              color: Theme.of(
                context,
              ).colorScheme.outline.withValues(alpha: 0.2),
            ),
            Expanded(
              child: _StatItem(
                label: 'Present',
                value: '${state.totalPresentSessions}/${state.totalSessions}',
              ),
            ),
            Container(
              width: 1,
              height: 56,
              color: Theme.of(
                context,
              ).colorScheme.outline.withValues(alpha: 0.2),
            ),
            Expanded(
              child: _StatItem(
                label: 'Students',
                value: '${state.students.length}',
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  const _StatItem({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          value,
          style: Theme.of(
            context,
          ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
