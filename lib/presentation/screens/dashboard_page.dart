import 'package:flutter/material.dart';

import '../providers/campus_app_provider.dart';
import '../widgets/stat_card.dart';

/// Ana sayfa — özet istatistikler.
class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key, required this.provider});

  final CampusAppProvider provider;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final width = MediaQuery.sizeOf(context).width;
    final crossCount = width >= 900 ? 3 : (width >= 600 ? 2 : 1);

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(
          'Hoş geldiniz',
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 6),
        Text(
          'Kampüs bildirim sistemi özeti',
          style: TextStyle(color: colorScheme.onSurfaceVariant),
        ),
        const SizedBox(height: 20),
        GridView.count(
          crossAxisCount: crossCount,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 2.4,
          children: [
            StatCard(
              label: 'Kayıtlı kullanıcı',
              value: '${provider.totalUsers}',
              icon: Icons.people_outline,
              color: colorScheme.primary,
            ),
            StatCard(
              label: 'Yayınlanan duyuru',
              value: '${provider.totalAnnouncements}',
              icon: Icons.campaign_outlined,
              color: colorScheme.tertiary,
            ),
            StatCard(
              label: 'Gönderilen bildirim',
              value: '${provider.totalSentNotifications}',
              icon: Icons.send_outlined,
              color: Colors.teal,
            ),
          ],
        ),
        const SizedBox(height: 20),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Tasarım Desenleri',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 12),
                _patternRow(
                  context,
                  Icons.visibility_outlined,
                  'Observer',
                  'AnnouncementPublisher → hedef Student/Teacher observer',
                ),
                const SizedBox(height: 8),
                _patternRow(
                  context,
                  Icons.factory_outlined,
                  'Factory',
                  'AnnouncementFactory + NotificationFactory',
                ),
                const SizedBox(height: 8),
                _patternRow(
                  context,
                  Icons.terminal,
                  'Singleton',
                  'LoggerService — yalnızca konsol/debug çıktısı',
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Card(
          color: colorScheme.primaryContainer.withOpacity(0.4),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Demo Akışı',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                Text(
                  '1. Kullanıcılar → öğrenci/öğretmen ekleyin.\n'
                  '2. Duyuru Oluştur → hedef kitle seçip yayınlayın.\n'
                  '3. Duyurular ve Bildirimler sekmelerinden sonuçları görün.',
                  style: TextStyle(height: 1.5),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _patternRow(
    BuildContext context,
    IconData icon,
    String title,
    String subtitle,
  ) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 20),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
              Text(subtitle, style: Theme.of(context).textTheme.bodySmall),
            ],
          ),
        ),
      ],
    );
  }
}
