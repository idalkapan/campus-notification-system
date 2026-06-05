/// Bildirim iletim kanalı (NotificationFactory).
enum NotificationChannel {
  email('E-posta'),
  sms('SMS'),
  push('Mobil Bildirim');

  const NotificationChannel(this.label);

  final String label;
}
