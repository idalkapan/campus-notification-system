import 'package:flutter/material.dart';

import '../providers/campus_app_provider.dart';
import 'announcements_page.dart';
import 'create_announcement_page.dart';
import 'dashboard_page.dart';
import 'notifications_page.dart';
import 'users_page.dart';

/// 5 sekmeli ana kabuk.
class AppShell extends StatefulWidget {
  const AppShell({super.key, required this.provider});

  final CampusAppProvider provider;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _selectedIndex = 0;
  String? _lastSnackMessage;

  static const _destinations = [
    (icon: Icons.home_outlined, selected: Icons.home, label: 'Ana Sayfa'),
    (icon: Icons.people_outline, selected: Icons.people, label: 'Kullanıcılar'),
    (
      icon: Icons.add_circle_outline,
      selected: Icons.add_circle,
      label: 'Duyuru Oluştur'
    ),
    (icon: Icons.campaign_outlined, selected: Icons.campaign, label: 'Duyurular'),
    (
      icon: Icons.notifications_outlined,
      selected: Icons.notifications,
      label: 'Bildirimler'
    ),
  ];

  CampusAppProvider get provider => widget.provider;

  @override
  Widget build(BuildContext context) {
    _showSnackIfNeeded(context);

    final pages = [
      DashboardPage(provider: provider),
      UsersPage(provider: provider),
      CreateAnnouncementPage(provider: provider),
      AnnouncementsPage(provider: provider),
      NotificationsPage(provider: provider),
    ];

    final isWide = MediaQuery.sizeOf(context).width >= 800;
    final title = _destinations[_selectedIndex].label;

    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: isWide
          ? Row(
              children: [
                NavigationRail(
                  selectedIndex: _selectedIndex,
                  onDestinationSelected: (i) => setState(() => _selectedIndex = i),
                  labelType: NavigationRailLabelType.all,
                  destinations: _destinations
                      .map(
                        (d) => NavigationRailDestination(
                          icon: Icon(d.icon),
                          selectedIcon: Icon(d.selected),
                          label: Text(d.label),
                        ),
                      )
                      .toList(),
                ),
                const VerticalDivider(width: 1),
                Expanded(child: pages[_selectedIndex]),
              ],
            )
          : pages[_selectedIndex],
      bottomNavigationBar: isWide
          ? null
          : NavigationBar(
              selectedIndex: _selectedIndex,
              onDestinationSelected: (i) => setState(() => _selectedIndex = i),
              destinations: _destinations
                  .map(
                    (d) => NavigationDestination(
                      icon: Icon(d.icon),
                      selectedIcon: Icon(d.selected),
                      label: d.label,
                    ),
                  )
                  .toList(),
            ),
    );
  }

  void _showSnackIfNeeded(BuildContext context) {
    final message = provider.errorMessage ?? provider.successMessage;
    if (message == null || message == _lastSnackMessage) return;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _lastSnackMessage = message;
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text(message),
            backgroundColor: provider.errorMessage != null
                ? Theme.of(context).colorScheme.error
                : null,
            behavior: SnackBarBehavior.floating,
            action: SnackBarAction(
              label: 'Kapat',
              onPressed: provider.clearMessages,
            ),
          ),
        );
    });
  }
}
