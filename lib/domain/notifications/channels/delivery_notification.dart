import '../../models/notification_channel.dart';

/// Factory Pattern: e-posta / SMS / push için ortak iletim bildirimi tabanı.
abstract class DeliveryNotification {
  const DeliveryNotification({
    required this.recipient,
    required this.subject,
    required this.body,
  });

  final String recipient;
  final String subject;
  final String body;

  NotificationChannel get channel;

  /// Bildirimi ilgili kanala gönderir (simüle edilmiş).
  Future<void> send();
}
