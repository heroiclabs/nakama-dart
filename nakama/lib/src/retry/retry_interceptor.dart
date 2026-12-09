import 'dart:math';
import 'package:dio/dio.dart';
import 'package:nakama/src/retry/retry.dart';

const _historyKey = 'nakama.retryHistory';

class RetryInterceptor extends Interceptor {
  RetryInterceptor(
    this._dio,
    this.configuration, {
    this.isTransient = isTransientError,
    Future<void> Function(Duration delay)? sleep,
  }) : _sleep = sleep ?? ((delay) => Future<void>.delayed(delay));

  final Dio _dio;
  final RetryConfiguration? configuration;
  final bool Function(DioException error) isTransient;
  final Future<void> Function(Duration delay) _sleep;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final config = configuration;
    if (config != null) {
      options.extra.putIfAbsent(
        _historyKey,
        () => RetryHistory(
          options.headers['Authorization']?.toString() ?? options.path,
          config,
        ),
      );
    }
    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final config = configuration;
    if (config == null || !isTransient(err)) {
      return handler.next(err);
    }

    final options = err.requestOptions;
    final history = options.extra[_historyKey] as RetryHistory;

    if (history.retries.length >= config.maxRetries) {
      config.onRetriesExhausted?.call(history.retries.length, err);
      return handler.next(err);
    }

    final exponential = config.baseDelay * pow(2, history.retries.length);
    final retry = Retry(
      exponential,
      config.jitter(history.retries, exponential, history.random),
    );
    if (history.clock.elapsed + retry.jitterBackoff >= config.maxTotalTimeout) {
      config.onRetriesExhausted?.call(history.retries.length, err);
      return handler.next(err);
    }
    history.retries.add(retry);
    config.onRetry?.call(history.retries.length, retry);
    await _sleep(retry.jitterBackoff);

    try {
      handler.resolve(await _dio.fetch<dynamic>(options));
    } on DioException catch (e) {
      handler.next(e);
    }
  }
}
