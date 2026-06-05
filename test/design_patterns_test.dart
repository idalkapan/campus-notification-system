import 'package:campus_notification_system_test/application/bootstrap/notification_system_bootstrap.dart';
import 'package:campus_notification_system_test/domain/factories/campus_announcement_factory.dart';
import 'package:campus_notification_system_test/domain/factories/channel_notification_factory.dart';
import 'package:campus_notification_system_test/domain/models/announcement_audience.dart';
import 'package:campus_notification_system_test/domain/models/announcement_type.dart';
import 'package:campus_notification_system_test/domain/models/app_user.dart';
import 'package:campus_notification_system_test/domain/models/notification_channel.dart';
import 'package:campus_notification_system_test/domain/models/registered_user.dart';
import 'package:campus_notification_system_test/domain/observers/announcement_publisher.dart';
import 'package:campus_notification_system_test/domain/observers/student_observer.dart';
import 'package:campus_notification_system_test/infrastructure/logging/logger_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('LoggerService singleton aynı örneği döner', () {
    expect(LoggerService.instance, same(LoggerService()));
  });

  test('AnnouncementFactory duyuru tipine göre nesne üretir', () {
    const factory = CampusAnnouncementFactory();
    final exam = factory.createAnnouncement(
      type: AnnouncementType.exam,
      id: '1',
      title: 'Sınav',
      body: 'Açıklama',
      createdAt: DateTime(2026, 1, 1),
    );
    expect(exam.type, AnnouncementType.exam);
  });

  test('NotificationFactory kanal tipine göre nesne üretir', () {
    final factory = ChannelNotificationFactory(logger: LoggerService.instance);
    expect(
      factory
          .createNotification(
            channel: NotificationChannel.email,
            recipient: 'a@b.com',
            subject: 'T',
            body: 'B',
          )
          .channel,
      NotificationChannel.email,
    );
  });

  test('Observer hedef gözlemcilere yayın yapar', () {
    final logger = LoggerService.instance;
    final publisher = AnnouncementPublisher(logger: logger);
    final observer = StudentObserver(
      studentId: '1',
      fullName: 'Test',
      logger: logger,
    );
    expect(observer.observerUserId, '1');
    publisher.attach(observer);
    expect(publisher.observers, hasLength(1));
  });

  test('Hedef kitle ile yayın akışı çalışır', () async {
    await NotificationSystemBootstrap.initialize();

    NotificationSystemBootstrap.userRegistry.addUser(
      RegisteredUser(
        user: AppUser.fromForm(fullName: 'Demo Öğrenci', role: UserRole.student),
        channel: NotificationChannel.push,
      ),
    );

    final result =
        await NotificationSystemBootstrap.service.publishAnnouncementToUsers(
      title: 'Test Duyuru',
      body: 'Test açıklama',
      type: AnnouncementType.exam,
      audience: AnnouncementAudience.studentsOnly,
      selectedUserIds: const [],
    );

    expect(result.deliveries, hasLength(1));
    expect(result.studentCount, 1);
  });

  test('Duyuru silme çalışır', () async {
    await NotificationSystemBootstrap.initialize();

    NotificationSystemBootstrap.userRegistry.addUser(
      RegisteredUser(
        user: AppUser.fromForm(fullName: 'Sil Test', role: UserRole.student),
      ),
    );

    final published =
        await NotificationSystemBootstrap.service.publishAnnouncementToUsers(
      title: 'Silinecek',
      body: 'Test',
      type: AnnouncementType.event,
      audience: AnnouncementAudience.all,
      selectedUserIds: const [],
    );

    await NotificationSystemBootstrap.service
        .deleteAnnouncement(published.notification.id);

    final all =
        await NotificationSystemBootstrap.service.fetchNotifications();
    expect(all.where((n) => n.id == published.notification.id), isEmpty);
  });
}
