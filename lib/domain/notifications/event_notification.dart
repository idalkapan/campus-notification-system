import '../models/notification_category.dart';
import 'notification.dart';

/// Kampüs etkinlik bildirimleri.
class EventNotification extends Notification {
  const EventNotification({
    required super.id,
    required super.title,
    required super.body,
    required super.createdAt,
    super.isRead,
    this.location,
  });

  final String? location;

  @override
  NotificationCategory get category => NotificationCategory.event;

  @override
  String get summary =>
      location != null ? '$body\nKonum: $location' : body;

  @override
  EventNotification markAsRead() {
    return EventNotification(
      id: id,
      title: title,
      body: body,
      createdAt: createdAt,
      isRead: true,
      location: location,
    );
  }
}
