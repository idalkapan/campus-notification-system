import 'notification_channel.dart';

/// Kullanıcıya gönderilen kanal bildirimi kaydı.
class SentNotificationRecord {
  const SentNotificationRecord({
    required this.announcementId,
    required this.userName,
    required this.userRole,
    required this.channel,
    required this.recipient,
    required this.announcementTitle,
    required this.sentAt,
  });

  final String announcementId;
  final String userName;
  final String userRole;
  final NotificationChannel channel;
  final String recipient;
  final String announcementTitle;
  final DateTime sentAt;
}
