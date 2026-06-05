import 'notification_channel.dart';

/// Kullanıcının tercih ettiği bildirim iletim kanalı ve hedef adresi.
class NotificationPreference {
  const NotificationPreference({
    required this.channel,
    required this.recipient,
    required this.description,
  });

  final NotificationChannel channel;
  final String recipient;
  final String description;
}
