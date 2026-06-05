import 'package:flutter/material.dart';

import '../../domain/models/app_user.dart';
import '../../domain/models/notification_channel.dart';
import '../../domain/models/registered_user.dart';

/// Kayıtlı kullanıcı kartı.
class UserCard extends StatelessWidget {
  const UserCard({
    super.key,
    required this.registered,
    this.onChannelChanged,
  });

  final RegisteredUser registered;
  final ValueChanged<NotificationChannel>? onChannelChanged;

  @override
  Widget build(BuildContext context) {
    final user = registered.user;
    final colorScheme = Theme.of(context).colorScheme;
    final isStudent = user.role == UserRole.student;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: isStudent
                      ? colorScheme.primaryContainer
                      : colorScheme.tertiaryContainer,
                  child: Icon(
                    isStudent ? Icons.school_outlined : Icons.person_outline,
                    color: isStudent
                        ? colorScheme.onPrimaryContainer
                        : colorScheme.onTertiaryContainer,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        user.fullName,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        '${user.role.label} · ${user.id}',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            if (user.department != null) ...[
              const SizedBox(height: 8),
              Text(
                user.department!,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
              ),
            ],
            const SizedBox(height: 12),
            DropdownButtonFormField<NotificationChannel>(
              value: registered.channel,
              isExpanded: true,
              decoration: const InputDecoration(
                labelText: 'Bildirim tercihi',
                isDense: true,
                border: OutlineInputBorder(),
              ),
              items: NotificationChannel.values
                  .map((c) => DropdownMenuItem(value: c, child: Text(c.label)))
                  .toList(),
              onChanged: onChannelChanged == null
                  ? null
                  : (v) {
                      if (v != null) onChannelChanged!(v);
                    },
            ),
          ],
        ),
      ),
    );
  }
}
