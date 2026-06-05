/// Uygulama genelinde loglama sözleşmesi.
abstract interface class Logger {
  void debug(String message, {Object? error, StackTrace? stackTrace});

  void info(String message);

  void warning(String message, {Object? error});

  void error(String message, {Object? error, StackTrace? stackTrace});
}
