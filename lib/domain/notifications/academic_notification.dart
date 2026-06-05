import '../models/notification_category.dart';
import 'notification.dart';

/// Akademik bildirimler (sınav, ders programı vb.).
class AcademicNotification extends Notification {
  const AcademicNotification({
    required super.id,
    required super.title,
    required super.body,
    required super.createdAt,
    super.isRead,
    this.courseCode,
  });

  final String? courseCode;

  @override
  NotificationCategory get category => NotificationCategory.academic;

  @override
  AcademicNotification markAsRead() {
    return AcademicNotification(
      id: id,
      title: title,
      body: body,
      createdAt: createdAt,
      isRead: true,
      courseCode: courseCode,
    );
  }
}
