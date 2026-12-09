import 'dart:math';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:nakama/src/retry/retry.dart';
import 'package:nakama/src/retry/retry_interceptor.dart';

import 'package:test/test.dart' hide Retry;

class StatusSequenceAdapter implements HttpClientAdapter {
  StatusSequenceAdapter(this.statuses);

  final List<int> statuses;
  int calls = 0;

  Duration latency = Duration.zero;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    await Future<void>.delayed(latency);
    final status = statuses[min(calls, statuses.length - 1)];
    calls++;
    return ResponseBody.fromString(
      '{}',
      status,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

Duration noJitter(List<Retry> retries, Duration delay, Random random) => delay;

void main() {
  late List<Duration> slept;
  late StatusSequenceAdapter adapter;

  Dio dioWith(List<int> statuses, RetryConfiguration? config) {
    adapter = StatusSequenceAdapter(statuses);
    final dio = Dio(BaseOptions(baseUrl: 'http://nakama.test'))
      ..httpClientAdapter = adapter;
    dio.interceptors.add(
      RetryInterceptor(dio, config, sleep: (delay) async => slept.add(delay)),
    );
    return dio;
  }

  setUp(() => slept = []);

  test('retries a transient error until the server answers', () async {
    final retried = <int>[];
    final dio = dioWith([
      503,
      503,
      200,
    ], RetryConfiguration(onRetry: (count, retry) => retried.add(count)));

    final response = await dio.get<dynamic>('/v2/account');

    expect(response.statusCode, 200);
    expect(adapter.calls, 3);
  });

  test('does not retry a client error', () async {
    final dio = dioWith([400], RetryConfiguration());

    await expectLater(
      dio.get<dynamic>('/v2/account'),
      throwsA(isA<DioException>()),
    );
    expect(adapter.calls, 1);
  });

  test('does not retry when retires are turned off', () async {
    final dio = dioWith([503], null);

    await expectLater(
      dio.get<dynamic>('/v2/account'),
      throwsA(isA<DioException>()),
    );
    expect(adapter.calls, 1);
  });

  test('gives up after maxRetries and reports the last error', () async {
    int? exhaustedAfter;
    final dio = dioWith(
      [503],
      RetryConfiguration(
        maxRetries: 4,
        onRetriesExhausted: (retries, cause) => exhaustedAfter = retries,
      ),
    );

    await expectLater(
      dio.get<dynamic>('/v2/account'),
      throwsA(
        isA<DioException>().having(
          (e) => e.response?.statusCode,
          'status',
          503,
        ),
      ),
    );

    expect(adapter.calls, 5);
    expect(exhaustedAfter, 4);
  });

  test('doubles the delay on each retry', () async {
    final dio = dioWith([
      503,
      503,
      503,
      503,
      200,
    ], RetryConfiguration(jitter: noJitter));

    await dio.get<dynamic>('/v2/account');

    expect(slept, const [
      Duration(milliseconds: 500),
      Duration(seconds: 1),
      Duration(seconds: 2),
      Duration(seconds: 4),
    ]);
  });

  test('reports each retry to onRetry', () async {
    final retried = <int>[];
    final dio = dioWith([
      503,
      503,
      200,
    ], RetryConfiguration(onRetry: (count, retry) => retried.add(count)));

    await dio.get<dynamic>('/v2/account');

    expect(retried, const [1, 2]);
  });

  test('gives up before a retry would pass maxTotalTimeout', () async {
    int? exhaustedAfter;
    final dio = dioWith(
      [503],
      RetryConfiguration(
        jitter: noJitter,
        maxTotalTimeout: const Duration(milliseconds: 1500),
        onRetriesExhausted: (retries, cause) => {exhaustedAfter = retries},
      ),
    );
    await expectLater(
      dio.get<dynamic>('/v2/account'),
      throwsA(isA<DioException>()),
    );
    expect(slept, const [Duration(milliseconds: 500), Duration(seconds: 1)]);
    expect(exhaustedAfter, 2);
  });

  test('counts the first attempt toward maxTotalTimeout', () async {
    int? exhaustedAfter;
    final dio = dioWith(
      [503],
      RetryConfiguration(
        jitter: noJitter,
        maxTotalTimeout: const Duration(seconds: 1),
        onRetriesExhausted: (retries, cause) => {exhaustedAfter = retries},
      ),
    );
    adapter.latency = const Duration(milliseconds: 600);

    await expectLater(
      dio.get<dynamic>('/v2/account'),
      throwsA(isA<DioException>()),
    );
    expect(slept, isEmpty);
    expect(exhaustedAfter, 0);
  });

  test('jitter follows the session token', () async {
    Future<List<Duration>> delaysFor(String token) async {
      slept = [];
      final dio = dioWith([503, 503, 200], RetryConfiguration());
      await dio.get<dynamic>(
        '/v2/account',
        options: Options(headers: {'Authorization': 'Bearer $token'}),
      );
      return slept;
    }

    final first = await delaysFor('token-a');

    expect(await delaysFor('token-a'), first);
    expect(await delaysFor('token-b'), isNot(first));
  });
}
