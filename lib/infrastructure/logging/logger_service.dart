import '../../domain/interfaces/logger.dart';

/// Singleton Pattern: yalnızca konsol/debug loglama.
class LoggerService implements Logger {
  LoggerService._();

  static final LoggerService _instance = LoggerService._();

  static LoggerService get instance => _instance;

  factory LoggerService() => _instance;

  static const String _tag = 'CampusNotification';

  @override
  void debug(String message, {Object? error, StackTrace? stackTrace}) {
    // ignore: avoid_print
    print('[$_tag][DEBUG] $message');
    if (error != null) print(error);
  }

  @override
  void info(String message) {
    // ignore: avoid_print
    print('[$_tag][INFO] $message');
  }

  @override
  void warning(String message, {Object? error}) {
    // ignore: avoid_print
    print('[$_tag][WARN] $message');
    if (error != null) print(error);
  }

  @override
  void error(String message, {Object? error, StackTrace? stackTrace}) {
    // ignore: avoid_print
    print('[$_tag][ERROR] $message');
    if (error != null) print(error);
  }
}
