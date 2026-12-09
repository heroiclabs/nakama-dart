import 'dart:math';

import 'package:dio/dio.dart';

class Retry {
  const Retry(this.exponentialBackoff, this.jitterBackoff);

  final Duration exponentialBackoff;
  final Duration jitterBackoff;
}

typedef Jitter =
    Duration Function(List<Retry> retries, Duration delay, Random random);

typedef RetryListener = void Function(int retryCount, Retry retry);

typedef RetriesExhaustedListener =
    void Function(int retriesAttempted, DioException cause);

Duration fullJitter(List<Retry> retries, Duration delay, Random random) =>
    delay * random.nextDouble();

class RetryConfiguration {
  const RetryConfiguration({
    this.baseDelay = const Duration(milliseconds: 500),
    this.maxRetries = 4,
    this.jitter = fullJitter,
    this.maxTotalTimeout = const Duration(seconds: 60),
    this.onRetry,
    this.onRetriesExhausted,
  });

  final Duration baseDelay;
  final int maxRetries;
  final Jitter jitter;
  final Duration maxTotalTimeout;
  final RetryListener? onRetry;
  final RetriesExhaustedListener? onRetriesExhausted;
}

class RetryHistory {
  RetryHistory(String jitterSeed, this.configuration)
    : random = Random(jitterSeed.hashCode),
      clock = Stopwatch()..start();

  final RetryConfiguration configuration;
  final List<Retry> retries = [];
  final Random random;
  final Stopwatch clock;
}

bool isTransientError(DioException error) =>
    switch (error.response?.statusCode) {
      500 || 502 || 503 || 504 => true,
      _ => false,
    };
