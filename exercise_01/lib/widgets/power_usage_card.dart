import 'package:flutter/material.dart';

class PowerUsageCard extends StatelessWidget {
  const PowerUsageCard({
    super.key,
    required this.activeDeviceCount,
    required this.totalDeviceCount,
  });

  final int activeDeviceCount;
  final int totalDeviceCount;

  @override
  Widget build(BuildContext context) {
    final ratio = totalDeviceCount == 0
        ? 0.0
        : activeDeviceCount / totalDeviceCount;
    final usageColor = Color.lerp(
      const Color(0xFF2EAD63),
      const Color(0xFFE65555),
      ratio,
    )!;
    final usageLabel = switch (activeDeviceCount) {
      0 => 'Energy saver',
      1 => 'Balanced load',
      2 => 'Busy home',
      _ => 'Peak usage',
    };

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: usageColor.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(Icons.bolt_rounded, color: usageColor),
                ),
                const SizedBox(width: 14),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Power Usage',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      usageLabel,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 18),
            ClipRRect(
              borderRadius: BorderRadius.circular(999),
              child: LinearProgressIndicator(
                minHeight: 12,
                value: ratio,
                backgroundColor: usageColor.withValues(alpha: 0.14),
                valueColor: AlwaysStoppedAnimation<Color>(usageColor),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              '$activeDeviceCount of $totalDeviceCount devices active',
              style: Theme.of(
                context,
              ).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }
}
