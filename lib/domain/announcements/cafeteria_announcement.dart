import '../models/announcement_type.dart';
import 'campus_announcement.dart';

/// Yemekhane duyurusu domain nesnesi.
class CafeteriaAnnouncement extends CampusAnnouncement {
  const CafeteriaAnnouncement({
    required super.id,
    required super.title,
    required super.body,
    required super.createdAt,
    this.menuHighlight,
  });

  final String? menuHighlight;

  @override
  AnnouncementType get type => AnnouncementType.cafeteria;
}
