import '../interfaces/logger.dart';
import '../models/campus_notification.dart';
import 'notification_observer.dart';

/// Observer Pattern: öğretim üyesi için duyuru dinleyicisi.
class TeacherObserver implements NotificationObserver {
  TeacherObserver({
    required this.teacherId,
    required this.fullName,
    required this.department,
    required Logger logger,
  }) : _logger = logger;

  final String teacherId;
  final String fullName;
  final String department;
  final Logger _logger;

  @override
  String get observerUserId => teacherId;

  @override
  String get role => 'teacher';

  @override
  void onAnnouncementPublished(CampusNotification announcement) {
    _logger.info(
      '[TeacherObserver] $fullName ($department) yeni duyuru aldı → '
      '"${announcement.title}" [${announcement.typeDisplayLabel}]',
    );
  }

  @override
  void onNotificationUpdated(CampusNotification notification) {
    _logger.debug(
      '[TeacherObserver] $fullName güncelleme gördü → id=${notification.id}',
    );
  }

  @override
  void onNotificationRemoved(String id) {
    _logger.debug(
      '[TeacherObserver] $fullName için bildirim kaldırıldı → id=$id',
    );
  }
}
