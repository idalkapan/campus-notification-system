import 'package:flutter/material.dart';

import '../providers/campus_app_provider.dart';
import '../widgets/empty_state.dart';
import '../widgets/sent_notification_card.dart';

/// Gönderilen bildirimler — kullanıcı dostu liste.
class NotificationsPage extends StatefulWidget {
  const NotificationsPage({super.key, required this.provider});

  final CampusAppProvider provider;

  @override
  State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage> {
  final _searchController = TextEditingController();

  CampusAppProvider get provider => widget.provider;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final items = provider.filteredSentNotifications;

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(
          'Bildirimler',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 6),
        Text(
          'Kullanıcılara gönderilen kanal bildirimleri',
          style: TextStyle(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 16),
        TextField(
          controller: _searchController,
          decoration: InputDecoration(
            hintText: 'Alıcı veya duyuru ara...',
            prefixIcon: const Icon(Icons.search),
            border: const OutlineInputBorder(),
            suffixIcon: provider.notificationSearchQuery.isNotEmpty
                ? IconButton(
                    icon: const Icon(Icons.clear),
                    onPressed: () {
                      _searchController.clear();
                      provider.notificationSearchQuery = '';
                      setState(() {});
                    },
                  )
                : null,
          ),
          onChanged: (v) {
            provider.notificationSearchQuery = v;
            setState(() {});
          },
        ),
        const SizedBox(height: 12),
        Text('${items.length} bildirim'),
        const SizedBox(height: 8),
        if (items.isEmpty)
          const SizedBox(
            height: 280,
            child: EmptyState(
              icon: Icons.notifications_outlined,
              message:
                  'Henüz bildirim gönderilmedi.\nDuyuru yayınladığınızda burada görünür.',
            ),
          )
        else
          ...items.map(
            (record) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: SentNotificationCard(record: record),
            ),
          ),
      ],
    );
  }
}
