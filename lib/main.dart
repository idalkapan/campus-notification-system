import 'package:flutter/material.dart';

import 'application/bootstrap/notification_system_bootstrap.dart';
import 'presentation/providers/campus_app_provider.dart';
import 'presentation/screens/app_shell.dart';
import 'presentation/theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await NotificationSystemBootstrap.initialize();

  final appProvider = CampusAppProvider();
  await appProvider.loadPublishedAnnouncements();

  runApp(CampusNotificationApp(provider: appProvider));
}

/// Uygulama giriş noktası.
class CampusNotificationApp extends StatelessWidget {
  const CampusNotificationApp({super.key, required this.provider});

  final CampusAppProvider provider;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: provider,
      builder: (context, _) {
        return MaterialApp(
          title: 'Kampüs Bildirim Sistemi',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          home: AppShell(provider: provider),
        );
      },
    );
  }
}
