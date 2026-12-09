import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:satori/src/models/event.dart';
import 'package:satori/src/models/experiment.dart';
import 'package:satori/src/models/flag.dart';
import 'package:satori/src/models/live_event.dart';
import 'package:satori/src/models/message.dart';
import 'package:satori/src/models/properties.dart';
import 'package:satori/src/models/session.dart';
import 'package:satori/src/rest/satori_api.gen.dart' as api;
import 'package:satori/src/satori_client/satori_client.dart';

/// A REST client to interact with the API in Satori.
class SatoriRestApiClient extends SatoriBaseClient {
  late final api.ApiClient _api;
  late final String _host;
  late final int _port;
  late final bool _ssl;
  late final String apiKey;

  Session? _session;

  factory SatoriRestApiClient.init({
    String host = 'your-satoricloud-instance',
    String apiKey = 'your-satoricloud-instance-api-key',
    int port = 443,
    bool ssl = true,
  }) {
    return SatoriRestApiClient._(
      host: host,
      apiKey: apiKey,
      port: port,
      ssl: ssl,
    );
  }

  SatoriRestApiClient._({
    required String host,
    required this.apiKey,
    required int port,
    required bool ssl,
  })  : _host = host,
        _port = port,
        _ssl = ssl,
        super() {
    _initializeApi();
  }

  void _initializeApi() {
    final baseUrl =
        Uri(scheme: _ssl ? 'https' : 'http', host: _host, port: _port);
    final dio = Dio(BaseOptions(baseUrl: baseUrl.toString()));

    dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) {
        if (_session != null) {
          options.headers
              .putIfAbsent('Authorization', () => 'Bearer ${_session!.token}');
        } else {
          options.headers.putIfAbsent('Authorization',
              () => 'Basic ${base64Encode('$apiKey:'.codeUnits)}');
        }
        handler.next(options);
      },
    ));

    _api = api.ApiClient(dio, baseUrl: baseUrl.toString());
  }

  @override
  Future<Session> authenticate({
    String? id,
    Map<String, String>? defaultProperties,
    Map<String, String>? customProperties,
  }) async {
    // Clear any existing session to ensure Basic auth is used
    _session = null;

    final response = await _api.authenticate(
      body: api.AuthenticateRequest(
        id: id ?? '',
        default_: defaultProperties ?? {},
        custom: customProperties ?? {},
        noSession: false,
      ),
    );

    final session = Session.fromApi(response);
    _session = session;
    return session;
  }

  @override
  Future<void> authenticateLogout({required Session session}) async {
    _session = session;

    await _api.authenticateLogout(
      body: api.AuthenticateLogoutRequest(
        token: session.token,
        refreshToken: session.refreshToken,
      ),
    );

    // Clear session after logout
    _session = null;
  }

  @override
  Future<Session> sessionRefresh({required Session session}) async {
    // Clear session to use Basic auth for refresh
    _session = null;

    final response = await _api.authenticateRefresh(
      body: api.AuthenticateRefreshRequest(
        refreshToken: session.refreshToken,
      ),
    );

    final newSession = Session.fromApi(response);
    _session = newSession;
    return newSession;
  }

  @override
  Future<void> event({
    required Session session,
    required Event event,
  }) async {
    _session = session;

    await _api.event(
      body: api.EventRequest(
        events: [event.toApiEvent()],
      ),
    );
  }

  @override
  Future<void> events({
    required Session session,
    required List<Event> events,
  }) async {
    _session = session;

    await _api.event(
      body: api.EventRequest(
        events: events.map((e) => e.toApiEvent()).toList(),
      ),
    );
  }

  @override
  Future<void> deleteIdentity({required Session session}) async {
    _session = session;
    await _api.deleteIdentity();
  }

  @override
  Future<ExperimentList> getAllExperiments({required Session session}) async {
    _session = session;

    final response = await _api.getExperiments(names: []);
    return ExperimentList(
      experiments:
          response.experiments.map((e) => Experiment.fromDto(e)).toList(),
    );
  }

  @override
  Future<ExperimentList> getExperiments({
    required Session session,
    required List<String> names,
  }) async {
    _session = session;

    final response = await _api.getExperiments(names: names);
    return ExperimentList(
      experiments:
          response.experiments.map((e) => Experiment.fromDto(e)).toList(),
    );
  }

  @override
  Future<Flag> getFlag({
    required Session session,
    required String name,
    String? defaultValue,
  }) async {
    _session = session;

    final response = await _api.getFlags(names: [name]);
    if (response.flags.isEmpty) {
      return Flag(name: name, value: defaultValue);
    }
    return Flag.fromDto(response.flags.first);
  }

  @override
  Future<FlagList> getFlags({
    required Session session,
    required List<String> names,
  }) async {
    _session = session;

    final response = await _api.getFlags(names: names.isEmpty ? [] : names);
    return FlagList(
      flags: response.flags.map((e) => Flag.fromDto(e)).toList(),
    );
  }

  @override
  Future<LiveEventList> getLiveEvents({
    required Session session,
    List<String>? names,
  }) async {
    _session = session;

    final response = await _api.getLiveEvents(names: names ?? []);
    return LiveEventList.fromDto(response);
  }

  @override
  Future<Session> identify({
    required Session session,
    required String id,
    required Map<String, String> defaultProperties,
    required Map<String, String> customProperties,
  }) async {
    _session = session;

    final response = await _api.identify(
      body: api.IdentifyRequest(
        id: id,
        default_: defaultProperties,
        custom: customProperties,
      ),
    );

    final newSession = Session.fromApi(response);
    _session = newSession;
    return newSession;
  }

  @override
  Future<Properties> listProperties({required Session session}) async {
    _session = session;

    final response = await _api.listProperties();
    return Properties.fromDto(response);
  }

  @override
  Future<void> updateProperties({
    required Session session,
    required Map<String, String> defaultProperties,
    required Map<String, String> customProperties,
    bool? recompute = false,
  }) async {
    _session = session;

    await _api.updateProperties(
      body: api.UpdatePropertiesRequest(
        default_: defaultProperties,
        custom: customProperties,
        recompute: recompute,
      ),
    );
  }

  Future<List<Message>> getMessages({
    required Session session,
    int? limit,
    String? cursor,
  }) async {
    _session = session;

    final response = await _api.getMessageList(
      limit: limit,
      cursor: cursor,
    );
    return response.messages.map((e) => Message.fromDto(e)).toList();
  }

  Future<void> deleteMessage({
    required Session session,
    required String id,
  }) async {
    _session = session;
    await _api.deleteMessage(id: id);
  }

  Future<void> updateMessage({
    required Session session,
    required String id,
    String? consumeTime,
    String? readTime,
  }) async {
    _session = session;

    await _api.updateMessage(
      id: id,
      body: api.UpdateMessageRequest(
        id: id,
        consumeTime: consumeTime ?? '0',
        readTime: readTime ?? '0',
      ),
    );
  }

  @override
  Future<void> joinLiveEvent({
    required Session session,
    required String id,
  }) async {
    _session = session;
    await _api.joinLiveEvent(id: id);
  }

  @override
  Future<FlagOverrideList> getFlagOverrides({
    required Session session,
    List<String>? names,
    List<String>? labels,
  }) async {
    _session = session;

    final response = await _api.getFlagOverrides(
      names: names ?? [],
      labels: labels ?? [],
    );
    return FlagOverrideList.fromDto(response);
  }

  @override
  Future<void> serverEvents({required List<Event> events}) async {
    _session = null;

    await _api.serverEvent(
      body: api.EventRequest(
        events: events.map((e) => e.toApiEvent()).toList(),
      ),
    );
  }

  @override
  Future<void> healthcheck() async {
    _session = null;
    await _api.healthcheck();
  }

  @override
  Future<void> readycheck() async {
    _session = null;
    await _api.readycheck();
  }
}
