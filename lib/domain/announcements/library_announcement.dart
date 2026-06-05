import '../models/announcement_type.dart';
import 'campus_announcement.dart';

/// Kütüphane duyurusu domain nesnesi.
class LibraryAnnouncement extends CampusAnnouncement {
  const LibraryAnnouncement({
    required super.id,
    required super.title,
    required super.body,
    required super.createdAt,
    this.openingHours,
  });

  final String? openingHours;

  @override
  AnnouncementType get type => AnnouncementType.library;
}
