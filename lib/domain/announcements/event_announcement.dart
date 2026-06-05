import '../models/announcement_type.dart';
import 'campus_announcement.dart';

/// Etkinlik duyurusu domain nesnesi.
class EventAnnouncement extends CampusAnnouncement {
  const EventAnnouncement({
    required super.id,
    required super.title,
    required super.body,
    required super.createdAt,
    this.location,
  });

  final String? location;

  @override
  AnnouncementType get type => AnnouncementType.event;
}
