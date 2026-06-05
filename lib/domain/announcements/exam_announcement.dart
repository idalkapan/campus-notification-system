import '../models/announcement_type.dart';
import 'campus_announcement.dart';

/// Sınav duyurusu domain nesnesi.
class ExamAnnouncement extends CampusAnnouncement {
  const ExamAnnouncement({
    required super.id,
    required super.title,
    required super.body,
    required super.createdAt,
    this.examDate,
  });

  final DateTime? examDate;

  @override
  AnnouncementType get type => AnnouncementType.exam;
}
