import '../models/notification_channel.dart';
import '../notifications/channels/delivery_notification.dart';

/// Factory Pattern: kanala göre iletim bildirimi üreten factory sözleşmesi.
abstract interface class NotificationFactory {
  DeliveryNotification createNotification({
    required NotificationChannel channel,
    required String recipient,
    required String subject,
    required String body,
  });
}
