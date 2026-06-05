import '../announcements/campus_announcement.dart';
import '../models/announcement_type.dart';
import '../models/campus_notification.dart';

/// Factory Pattern: duyuru tipine göre uygun duyuru nesnesi üretir.
abstract interface class AnnouncementFactory {
  CampusAnnouncement createAnnouncement({
    required AnnouncementType type,
    required String id,
    required String title,
    required String body,
    required DateTime createdAt,
  });

  CampusNotification toCampusNotification(CampusAnnouncement announcement);
}
