import 'package:flutter/material.dart';

import '../../domain/models/campus_notification.dart';

/// Yayınlanan duyuru kartı.
class AnnouncementCard extends StatelessWidget {
  const AnnouncementCard({
    super.key,
    required this.notification,
    required this.notificationCount,
    this.onDelete,
  });

  final CampusNotification notification;
  final int notificationCount;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.campaign_outlined, color: colorScheme.primary),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    notification.title,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                ),
                if (onDelete != null)
                  IconButton(
                    onPressed: onDelete,
                    icon: const Icon(Icons.delete_outline),
                    color: colorScheme.error,
                    tooltip: 'Sil',
                  ),
              ],
            ),
            const SizedBox(height: 8),
            Text(notification.body),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: [
                _chip(
                  context,
                  notification.typeDisplayLabel,
                  colorScheme.secondaryContainer,
                  colorScheme.onSecondaryContainer,
                ),
                _chip(
                  context,
                  notification.audienceDisplayLabel,
                  colorScheme.tertiaryContainer,
                  colorScheme.onTertiaryContainer,
                  icon: Icons.groups_outlined,
                ),
                _chip(
                  context,
                  _formatDate(notification.createdAt),
                  colorScheme.surfaceVariant,
                  colorScheme.onSurfaceVariant,
                  icon: Icons.schedule,
                ),
                _chip(
                  context,
                  '$notificationCount bildirim',
                  colorScheme.primaryContainer,
                  colorScheme.onPrimaryContainer,
                  icon: Icons.send_outlined,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _chip(
    BuildContext context,
    String label,
    Color bg,
    Color fg, {
    IconData? icon,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 14, color: fg),
            const SizedBox(width: 4),
          ],
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(color: fg),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}.'
        '${date.month.toString().padLeft(2, '0')}.'
        '${date.year} '
        '${date.hour.toString().padLeft(2, '0')}:'
        '${date.minute.toString().padLeft(2, '0')}';
  }
}
