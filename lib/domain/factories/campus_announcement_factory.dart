import '../announcements/cafeteria_announcement.dart';
import '../announcements/campus_announcement.dart';
import '../announcements/event_announcement.dart';
import '../announcements/exam_announcement.dart';
import '../announcements/library_announcement.dart';
import '../models/announcement_type.dart';
import '../models/campus_notification.dart';
import '../models/notification_category.dart';
import 'announcement_factory.dart';

/// Duyuru tipine göre Exam / Event / Cafeteria / Library nesnesi üreten factory.
class CampusAnnouncementFactory implements AnnouncementFactory {
  const CampusAnnouncementFactory();

  @override
  CampusAnnouncement createAnnouncement({
    required AnnouncementType type,
    required String id,
    required String title,
    required String body,
    required DateTime createdAt,
  }) {
    return switch (type) {
      AnnouncementType.exam => ExamAnnouncement(
          id: id,
          title: title,
          body: body,
          createdAt: createdAt,
        ),
      AnnouncementType.event => EventAnnouncement(
          id: id,
          title: title,
          body: body,
          createdAt: createdAt,
          location: 'Kampüs',
        ),
      AnnouncementType.cafeteria => CafeteriaAnnouncement(
          id: id,
          title: title,
          body: body,
          createdAt: createdAt,
          menuHighlight: 'Günün menüsü',
        ),
      AnnouncementType.library => LibraryAnnouncement(
          id: id,
          title: title,
          body: body,
          createdAt: createdAt,
          openingHours: '08:00 - 22:00',
        ),
    };
  }

  @override
  CampusNotification toCampusNotification(CampusAnnouncement announcement) {
    return CampusNotification(
      id: announcement.id,
      title: announcement.title,
      body: announcement.body,
      category: _mapCategory(announcement.type),
      createdAt: announcement.createdAt,
      announcementType: announcement.type,
    );
  }

  NotificationCategory _mapCategory(AnnouncementType type) {
    return switch (type) {
      AnnouncementType.exam => NotificationCategory.academic,
      AnnouncementType.event => NotificationCategory.event,
      AnnouncementType.cafeteria ||
      AnnouncementType.library =>
        NotificationCategory.announcement,
    };
  }
}
