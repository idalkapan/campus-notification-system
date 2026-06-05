/// Kampüs bildirim kategorileri.
enum NotificationCategory {
  academic('Akademik'),
  announcement('Duyuru'),
  event('Etkinlik'),
  emergency('Acil');

  const NotificationCategory(this.label);

  final String label;
}
