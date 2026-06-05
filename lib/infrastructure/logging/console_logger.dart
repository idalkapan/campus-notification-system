import '../../domain/interfaces/logger.dart';
import 'logger_service.dart';

/// Logger arayüzü için LoggerService singleton delegasyonu.
@Deprecated('LoggerService.instance kullanın')
class ConsoleLogger implements Logger {
  const ConsoleLogger();

  Logger get _delegate => LoggerService.instance;

  @override
  void debug(String message, {Object? error, StackTrace? stackTrace}) =>
      _delegate.debug(message, error: error, stackTrace: stackTrace);

  @override
  void info(String message) => _delegate.info(message);

  @override
  void warning(String message, {Object? error}) =>
      _delegate.warning(message, error: error);

  @override
  void error(String message, {Object? error, StackTrace? stackTrace}) =>
      _delegate.error(message, error: error, stackTrace: stackTrace);
}
