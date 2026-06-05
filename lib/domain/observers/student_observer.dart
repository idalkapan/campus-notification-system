import '../interfaces/logger.dart';
import '../models/campus_notification.dart';
import 'notification_observer.dart';

/// Observer Pattern: öğrenci kullanıcısı için duyuru dinleyicisi.
class StudentObserver implements NotificationObserver {
  StudentObserver({
    required this.studentId,
    required this.fullName,
    required Logger logger,
  }) : _logger = logger;

  final String studentId;
  final String fullName;
  final Logger _logger;

  @override
  String get observerUserId => studentId;

  @override
  String get role => 'student';

  @override
  void onAnnouncementPublished(CampusNotification announcement) {
    _logger.info(
      '[StudentObserver] $fullName ($studentId) yeni duyuru aldı → '
      '"${announcement.title}" [${announcement.typeDisplayLabel}]',
    );
  }

  @override
  void onNotificationUpdated(CampusNotification notification) {
    _logger.debug(
      '[StudentObserver] $fullName güncelleme gördü → id=${notification.id}',
    );
  }

  @override
  void onNotificationRemoved(String id) {
    _logger.debug(
      '[StudentObserver] $fullName için bildirim kaldırıldı → id=$id',
    );
  }
}
