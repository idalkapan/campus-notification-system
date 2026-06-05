import 'package:flutter/material.dart';

import '../../domain/models/announcement_type.dart';
import '../providers/campus_app_provider.dart';
import '../widgets/announcement_card.dart';
import '../widgets/empty_state.dart';

/// Yayınlanan duyurular listesi.
class AnnouncementsPage extends StatefulWidget {
  const AnnouncementsPage({super.key, required this.provider});

  final CampusAppProvider provider;

  @override
  State<AnnouncementsPage> createState() => _AnnouncementsPageState();
}

class _AnnouncementsPageState extends State<AnnouncementsPage> {
  final _searchController = TextEditingController();

  CampusAppProvider get provider => widget.provider;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final items = provider.filteredAnnouncements;

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                'Duyurular',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
            ),
            IconButton(
              onPressed: provider.loadPublishedAnnouncements,
              icon: const Icon(Icons.refresh),
            ),
          ],
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _searchController,
          decoration: InputDecoration(
            hintText: 'Duyuru ara...',
            prefixIcon: const Icon(Icons.search),
            border: const OutlineInputBorder(),
            suffixIcon: provider.announcementSearchQuery.isNotEmpty
                ? IconButton(
                    icon: const Icon(Icons.clear),
                    onPressed: () {
                      _searchController.clear();
                      provider.announcementSearchQuery = '';
                      setState(() {});
                    },
                  )
                : null,
          ),
          onChanged: (v) {
            provider.announcementSearchQuery = v;
            setState(() {});
          },
        ),
        const SizedBox(height: 10),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              FilterChip(
                label: const Text('Tümü'),
                selected: provider.announcementTypeFilter == null,
                onSelected: (_) {
                  provider.announcementTypeFilter = null;
                  setState(() {});
                },
              ),
              const SizedBox(width: 8),
              ...AnnouncementType.values.map(
                (type) => Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: Text(type.label),
                    selected: provider.announcementTypeFilter == type,
                    onSelected: (_) {
                      provider.announcementTypeFilter = type;
                      setState(() {});
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Text('${items.length} duyuru'),
        const SizedBox(height: 8),
        if (items.isEmpty)
          const SizedBox(
            height: 240,
            child: EmptyState(
              icon: Icons.campaign_outlined,
              message: 'Henüz duyuru yok veya filtreye uygun sonuç yok.',
            ),
          )
        else
          ...items.map(
            (n) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: AnnouncementCard(
                notification: n,
                notificationCount: provider.notificationCountFor(n.id),
                onDelete: () => _confirmDelete(context, n.id, n.title),
              ),
            ),
          ),
      ],
    );
  }

  Future<void> _confirmDelete(
    BuildContext context,
    String id,
    String title,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Duyuruyu sil'),
        content: Text('"$title" silinsin mi?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('İptal'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Sil'),
          ),
        ],
      ),
    );

    if (confirmed == true && context.mounted) {
      await provider.deleteAnnouncement(id, title);
      setState(() {});
    }
  }
}
