import 'package:flutter/material.dart';

import '../../domain/models/campus_notification.dart';
import '../../domain/models/notification_category.dart';

/// Yayınlanan duyuru kartı.
class NotificationListTile extends StatelessWidget {
  const NotificationListTile({
    super.key,
    required this.notification,
  });

  final CampusNotification notification;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: colorScheme.surfaceVariant.withOpacity(0.35),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: colorScheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                _iconFor(notification),
                size: 20,
                color: colorScheme.primary,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  notification.title,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
              ),
              _chip(context, notification.typeDisplayLabel, colorScheme.secondaryContainer,
                  colorScheme.onSecondaryContainer),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            notification.body,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 8),
          Text(
            _formatDate(notification.createdAt),
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
          ),
        ],
      ),
    );
  }

  IconData _iconFor(CampusNotification n) {
    final type = n.announcementType;
    if (type != null) {
      return switch (type.name) {
        'exam' => Icons.quiz_outlined,
        'event' => Icons.event_outlined,
        'cafeteria' => Icons.restaurant_outlined,
        'library' => Icons.local_library_outlined,
        _ => Icons.campaign_outlined,
      };
    }
    return switch (n.category) {
      NotificationCategory.academic => Icons.school_outlined,
      NotificationCategory.event => Icons.event_outlined,
      _ => Icons.campaign_outlined,
    };
  }

  Widget _chip(
    BuildContext context,
    String label,
    Color bg,
    Color fg,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(color: fg),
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
