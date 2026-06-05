import 'package:campus_notification_system_test/application/bootstrap/notification_system_bootstrap.dart';
import 'package:campus_notification_system_test/domain/models/announcement_audience.dart';
import 'package:campus_notification_system_test/domain/models/announcement_type.dart';
import 'package:campus_notification_system_test/domain/models/app_user.dart';
import 'package:campus_notification_system_test/domain/models/notification_channel.dart';
import 'package:campus_notification_system_test/domain/models/registered_user.dart';
import 'package:campus_notification_system_test/main.dart';
import 'package:campus_notification_system_test/presentation/providers/campus_app_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Sekmeli ana kabuk yüklenir', (tester) async {
    await NotificationSystemBootstrap.initialize();

    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final provider = CampusAppProvider();
    await provider.loadPublishedAnnouncements();

    await tester.pumpWidget(CampusNotificationApp(provider: provider));
    await tester.pumpAndSettle();

    expect(find.text('Hoş geldiniz'), findsOneWidget);
    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.text('Bildirimler'), findsWidgets);
  });

  testWidgets('Hedef kitle ile duyuru yayınlama', (tester) async {
    await NotificationSystemBootstrap.initialize();

    final provider = CampusAppProvider();
    NotificationSystemBootstrap.userRegistry.addUser(
      RegisteredUser(
        user: AppUser.fromForm(fullName: 'Öğrenci A', role: UserRole.student),
        channel: NotificationChannel.email,
      ),
    );
    NotificationSystemBootstrap.userRegistry.addUser(
      RegisteredUser(
        user: AppUser.fromForm(fullName: 'Öğretmen B', role: UserRole.teacher),
        channel: NotificationChannel.sms,
      ),
    );

    provider.announcementTitle = 'Final';
    provider.announcementBody = 'Sınav tarihi';
    provider.announcementType = AnnouncementType.exam;
    provider.announcementAudience = AnnouncementAudience.studentsOnly;

    await provider.publishAnnouncement();

    expect(provider.publishedAnnouncements, isNotEmpty);
    expect(provider.sentNotifications, hasLength(1));
    expect(provider.successMessage, contains('1 öğrenciye'));
  });
}
