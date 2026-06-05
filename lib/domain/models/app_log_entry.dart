/// Uygulama içi log kaydı seviyesi.
enum LogLevel { debug, info, warning, error }

/// LoggerService tarafından üretilen log satırı.
class AppLogEntry {
  const AppLogEntry({
    required this.timestamp,
    required this.level,
    required this.message,
  });

  final DateTime timestamp;
  final LogLevel level;
  final String message;

  String get levelLabel => level.name.toUpperCase();
}
