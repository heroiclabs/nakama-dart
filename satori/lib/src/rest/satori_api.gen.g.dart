// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'satori_api.gen.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AuthenticateLogoutRequest _$AuthenticateLogoutRequestFromJson(
  Map<String, dynamic> json,
) => AuthenticateLogoutRequest(
  token: json['token'] as String? ?? '',
  refreshToken: json['refresh_token'] as String? ?? '',
);

Map<String, dynamic> _$AuthenticateLogoutRequestToJson(
  AuthenticateLogoutRequest instance,
) => <String, dynamic>{
  'token': _emptyStringToNull(instance.token),
  'refresh_token': _emptyStringToNull(instance.refreshToken),
};

AuthenticateRefreshRequest _$AuthenticateRefreshRequestFromJson(
  Map<String, dynamic> json,
) => AuthenticateRefreshRequest(
  refreshToken: json['refresh_token'] as String? ?? '',
);

Map<String, dynamic> _$AuthenticateRefreshRequestToJson(
  AuthenticateRefreshRequest instance,
) => <String, dynamic>{
  'refresh_token': _emptyStringToNull(instance.refreshToken),
};

AuthenticateRequest _$AuthenticateRequestFromJson(Map<String, dynamic> json) =>
    AuthenticateRequest(
      id: json['id'] as String? ?? '',
      noSession: json['no_session'] as bool? ?? false,
      default_:
          (json['default'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, e as String),
          ) ??
          {},
      custom:
          (json['custom'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, e as String),
          ) ??
          {},
    );

Map<String, dynamic> _$AuthenticateRequestToJson(
  AuthenticateRequest instance,
) => <String, dynamic>{
  'id': _emptyStringToNull(instance.id),
  'no_session': instance.noSession,
  'default': instance.default_,
  'custom': instance.custom,
};

Event _$EventFromJson(Map<String, dynamic> json) => Event(
  name: json['name'] as String? ?? '',
  id: json['id'] as String? ?? '',
  value: json['value'] as String? ?? '',
  timestamp: json['timestamp'] == null
      ? null
      : DateTime.parse(json['timestamp'] as String),
  identityId: json['identity_id'] as String? ?? '',
  sessionId: json['session_id'] as String? ?? '',
  sessionIssuedAt: json['session_issued_at'] as String? ?? '0',
  sessionExpiresAt: json['session_expires_at'] as String? ?? '0',
  metadata:
      (json['metadata'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, e as String),
      ) ??
      {},
);

Map<String, dynamic> _$EventToJson(Event instance) => <String, dynamic>{
  'name': _emptyStringToNull(instance.name),
  'id': _emptyStringToNull(instance.id),
  'value': _emptyStringToNull(instance.value),
  'timestamp': _timestampToJson(instance.timestamp),
  'identity_id': _emptyStringToNull(instance.identityId),
  'session_id': _emptyStringToNull(instance.sessionId),
  'session_issued_at': instance.sessionIssuedAt,
  'session_expires_at': instance.sessionExpiresAt,
  'metadata': instance.metadata,
};

EventRequest _$EventRequestFromJson(Map<String, dynamic> json) => EventRequest(
  events:
      (json['events'] as List<dynamic>?)
          ?.map((e) => Event.fromJson(e as Map<String, dynamic>))
          .toList() ??
      [],
);

Map<String, dynamic> _$EventRequestToJson(EventRequest instance) =>
    <String, dynamic>{
      'events': instance.events.map((e) => e.toJson()).toList(),
    };

Experiment _$ExperimentFromJson(Map<String, dynamic> json) => Experiment(
  name: json['name'] as String? ?? '',
  value: json['value'] as String? ?? '',
  phaseName: json['phase_name'] as String? ?? '',
  phaseVariantName: json['phase_variant_name'] as String? ?? '',
  labels:
      (json['labels'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      [],
  flagNames:
      (json['flag_names'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      [],
);

Map<String, dynamic> _$ExperimentToJson(Experiment instance) =>
    <String, dynamic>{
      'name': _emptyStringToNull(instance.name),
      'value': _emptyStringToNull(instance.value),
      'phase_name': _emptyStringToNull(instance.phaseName),
      'phase_variant_name': _emptyStringToNull(instance.phaseVariantName),
      'labels': instance.labels,
      'flag_names': instance.flagNames,
    };

ExperimentList _$ExperimentListFromJson(Map<String, dynamic> json) =>
    ExperimentList(
      experiments:
          (json['experiments'] as List<dynamic>?)
              ?.map((e) => Experiment.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );

Map<String, dynamic> _$ExperimentListToJson(ExperimentList instance) =>
    <String, dynamic>{
      'experiments': instance.experiments.map((e) => e.toJson()).toList(),
    };

FlagValueChangeReason _$FlagValueChangeReasonFromJson(
  Map<String, dynamic> json,
) => FlagValueChangeReason(
  type: $enumDecodeNullable(
    _$FlagValueChangeReasonTypeEnumMap,
    json['type'],
    unknownValue: JsonKey.nullForUndefinedEnumValue,
  ),
  name: json['name'] as String? ?? '',
  variantName: json['variant_name'] as String? ?? '',
);

Map<String, dynamic> _$FlagValueChangeReasonToJson(
  FlagValueChangeReason instance,
) => <String, dynamic>{
  'type': instance.type?.toJson(),
  'name': _emptyStringToNull(instance.name),
  'variant_name': _emptyStringToNull(instance.variantName),
};

const _$FlagValueChangeReasonTypeEnumMap = {
  FlagValueChangeReasonType.unknown: 0,
  FlagValueChangeReasonType.flagVariant: 1,
  FlagValueChangeReasonType.liveEvent: 2,
  FlagValueChangeReasonType.experiment: 3,
};

Flag _$FlagFromJson(Map<String, dynamic> json) => Flag(
  name: json['name'] as String? ?? '',
  value: json['value'] as String? ?? '',
  conditionChanged: json['condition_changed'] as bool? ?? false,
  changeReason: json['change_reason'] == null
      ? null
      : FlagValueChangeReason.fromJson(
          json['change_reason'] as Map<String, dynamic>,
        ),
  labels:
      (json['labels'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      [],
);

Map<String, dynamic> _$FlagToJson(Flag instance) => <String, dynamic>{
  'name': _emptyStringToNull(instance.name),
  'value': _emptyStringToNull(instance.value),
  'condition_changed': instance.conditionChanged,
  'change_reason': instance.changeReason?.toJson(),
  'labels': instance.labels,
};

FlagList _$FlagListFromJson(Map<String, dynamic> json) => FlagList(
  flags:
      (json['flags'] as List<dynamic>?)
          ?.map((e) => Flag.fromJson(e as Map<String, dynamic>))
          .toList() ??
      [],
);

Map<String, dynamic> _$FlagListToJson(FlagList instance) => <String, dynamic>{
  'flags': instance.flags.map((e) => e.toJson()).toList(),
};

FlagOverrideValue _$FlagOverrideValueFromJson(Map<String, dynamic> json) =>
    FlagOverrideValue(
      type: $enumDecodeNullable(
        _$FlagOverrideTypeEnumMap,
        json['type'],
        unknownValue: JsonKey.nullForUndefinedEnumValue,
      ),
      name: json['name'] as String? ?? '',
      variantName: json['variant_name'] as String? ?? '',
      value: json['value'] as String? ?? '',
      createTimeSec: json['create_time_sec'] as String? ?? '0',
    );

Map<String, dynamic> _$FlagOverrideValueToJson(FlagOverrideValue instance) =>
    <String, dynamic>{
      'type': instance.type?.toJson(),
      'name': _emptyStringToNull(instance.name),
      'variant_name': _emptyStringToNull(instance.variantName),
      'value': _emptyStringToNull(instance.value),
      'create_time_sec': instance.createTimeSec,
    };

const _$FlagOverrideTypeEnumMap = {
  FlagOverrideType.flag: 0,
  FlagOverrideType.flagVariant: 1,
  FlagOverrideType.liveEventFlag: 2,
  FlagOverrideType.liveEventFlagVariant: 3,
  FlagOverrideType.experimentPhaseVariantFlag: 4,
};

FlagOverride _$FlagOverrideFromJson(Map<String, dynamic> json) => FlagOverride(
  flagName: json['flag_name'] as String? ?? '',
  overrides:
      (json['overrides'] as List<dynamic>?)
          ?.map((e) => FlagOverrideValue.fromJson(e as Map<String, dynamic>))
          .toList() ??
      [],
  labels:
      (json['labels'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      [],
);

Map<String, dynamic> _$FlagOverrideToJson(FlagOverride instance) =>
    <String, dynamic>{
      'flag_name': _emptyStringToNull(instance.flagName),
      'overrides': instance.overrides.map((e) => e.toJson()).toList(),
      'labels': instance.labels,
    };

FlagOverrideList _$FlagOverrideListFromJson(Map<String, dynamic> json) =>
    FlagOverrideList(
      flags:
          (json['flags'] as List<dynamic>?)
              ?.map((e) => FlagOverride.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );

Map<String, dynamic> _$FlagOverrideListToJson(FlagOverrideList instance) =>
    <String, dynamic>{'flags': instance.flags.map((e) => e.toJson()).toList()};

GetExperimentsRequest _$GetExperimentsRequestFromJson(
  Map<String, dynamic> json,
) => GetExperimentsRequest(
  names:
      (json['names'] as List<dynamic>?)?.map((e) => e as String).toList() ?? [],
  labels:
      (json['labels'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      [],
);

Map<String, dynamic> _$GetExperimentsRequestToJson(
  GetExperimentsRequest instance,
) => <String, dynamic>{'names': instance.names, 'labels': instance.labels};

GetFlagsRequest _$GetFlagsRequestFromJson(
  Map<String, dynamic> json,
) => GetFlagsRequest(
  names:
      (json['names'] as List<dynamic>?)?.map((e) => e as String).toList() ?? [],
  labels:
      (json['labels'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      [],
);

Map<String, dynamic> _$GetFlagsRequestToJson(GetFlagsRequest instance) =>
    <String, dynamic>{'names': instance.names, 'labels': instance.labels};

GetLiveEventsRequest _$GetLiveEventsRequestFromJson(
  Map<String, dynamic> json,
) => GetLiveEventsRequest(
  pastRunCount: (json['past_run_count'] as num?)?.toInt() ?? 0,
  futureRunCount: (json['future_run_count'] as num?)?.toInt() ?? 0,
  startTimeSec: json['start_time_sec'] as String? ?? '0',
  endTimeSec: json['end_time_sec'] as String? ?? '0',
  names:
      (json['names'] as List<dynamic>?)?.map((e) => e as String).toList() ?? [],
  labels:
      (json['labels'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      [],
);

Map<String, dynamic> _$GetLiveEventsRequestToJson(
  GetLiveEventsRequest instance,
) => <String, dynamic>{
  'past_run_count': instance.pastRunCount,
  'future_run_count': instance.futureRunCount,
  'start_time_sec': instance.startTimeSec,
  'end_time_sec': instance.endTimeSec,
  'names': instance.names,
  'labels': instance.labels,
};

JoinLiveEventRequest _$JoinLiveEventRequestFromJson(
  Map<String, dynamic> json,
) => JoinLiveEventRequest(id: json['id'] as String? ?? '');

Map<String, dynamic> _$JoinLiveEventRequestToJson(
  JoinLiveEventRequest instance,
) => <String, dynamic>{'id': _emptyStringToNull(instance.id)};

IdentifyRequest _$IdentifyRequestFromJson(Map<String, dynamic> json) =>
    IdentifyRequest(
      id: json['id'] as String? ?? '',
      default_:
          (json['default'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, e as String),
          ) ??
          {},
      custom:
          (json['custom'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, e as String),
          ) ??
          {},
    );

Map<String, dynamic> _$IdentifyRequestToJson(IdentifyRequest instance) =>
    <String, dynamic>{
      'id': _emptyStringToNull(instance.id),
      'default': instance.default_,
      'custom': instance.custom,
    };

LiveEvent _$LiveEventFromJson(Map<String, dynamic> json) => LiveEvent(
  name: json['name'] as String? ?? '',
  description: json['description'] as String? ?? '',
  value: json['value'] as String? ?? '',
  activeStartTimeSec: json['active_start_time_sec'] as String? ?? '0',
  activeEndTimeSec: json['active_end_time_sec'] as String? ?? '0',
  id: json['id'] as String? ?? '',
  startTimeSec: json['start_time_sec'] as String? ?? '0',
  endTimeSec: json['end_time_sec'] as String? ?? '0',
  durationSec: json['duration_sec'] as String? ?? '0',
  resetCron: json['reset_cron'] as String? ?? '',
  status: $enumDecodeNullable(
    _$LiveEventStatusEnumMap,
    json['status'],
    unknownValue: JsonKey.nullForUndefinedEnumValue,
  ),
  activeParticipationEndTimeSec:
      json['active_participation_end_time_sec'] as String? ?? '0',
  labels:
      (json['labels'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      [],
  flagNames:
      (json['flag_names'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      [],
);

Map<String, dynamic> _$LiveEventToJson(LiveEvent instance) => <String, dynamic>{
  'name': _emptyStringToNull(instance.name),
  'description': _emptyStringToNull(instance.description),
  'value': _emptyStringToNull(instance.value),
  'active_start_time_sec': instance.activeStartTimeSec,
  'active_end_time_sec': instance.activeEndTimeSec,
  'id': _emptyStringToNull(instance.id),
  'start_time_sec': instance.startTimeSec,
  'end_time_sec': instance.endTimeSec,
  'duration_sec': instance.durationSec,
  'reset_cron': _emptyStringToNull(instance.resetCron),
  'status': instance.status?.toJson(),
  'active_participation_end_time_sec': instance.activeParticipationEndTimeSec,
  'labels': instance.labels,
  'flag_names': instance.flagNames,
};

const _$LiveEventStatusEnumMap = {
  LiveEventStatus.unknown: 0,
  LiveEventStatus.active: 1,
  LiveEventStatus.upcoming: 2,
  LiveEventStatus.terminated: 3,
};

LiveEventList _$LiveEventListFromJson(Map<String, dynamic> json) =>
    LiveEventList(
      liveEvents:
          (json['live_events'] as List<dynamic>?)
              ?.map((e) => LiveEvent.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      explicitJoinLiveEvents:
          (json['explicit_join_live_events'] as List<dynamic>?)
              ?.map((e) => LiveEvent.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );

Map<String, dynamic> _$LiveEventListToJson(LiveEventList instance) =>
    <String, dynamic>{
      'live_events': instance.liveEvents.map((e) => e.toJson()).toList(),
      'explicit_join_live_events': instance.explicitJoinLiveEvents
          .map((e) => e.toJson())
          .toList(),
    };

Properties _$PropertiesFromJson(Map<String, dynamic> json) => Properties(
  default_:
      (json['default'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, e as String),
      ) ??
      {},
  computed:
      (json['computed'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, e as String),
      ) ??
      {},
  custom:
      (json['custom'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, e as String),
      ) ??
      {},
);

Map<String, dynamic> _$PropertiesToJson(Properties instance) =>
    <String, dynamic>{
      'default': instance.default_,
      'computed': instance.computed,
      'custom': instance.custom,
    };

Session _$SessionFromJson(Map<String, dynamic> json) => Session(
  token: json['token'] as String? ?? '',
  refreshToken: json['refresh_token'] as String? ?? '',
  properties: json['properties'] == null
      ? null
      : Properties.fromJson(json['properties'] as Map<String, dynamic>),
);

Map<String, dynamic> _$SessionToJson(Session instance) => <String, dynamic>{
  'token': _emptyStringToNull(instance.token),
  'refresh_token': _emptyStringToNull(instance.refreshToken),
  'properties': instance.properties?.toJson(),
};

UpdatePropertiesRequest _$UpdatePropertiesRequestFromJson(
  Map<String, dynamic> json,
) => UpdatePropertiesRequest(
  recompute: json['recompute'] as bool?,
  default_:
      (json['default'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, e as String),
      ) ??
      {},
  custom:
      (json['custom'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, e as String),
      ) ??
      {},
);

Map<String, dynamic> _$UpdatePropertiesRequestToJson(
  UpdatePropertiesRequest instance,
) => <String, dynamic>{
  'recompute': instance.recompute,
  'default': instance.default_,
  'custom': instance.custom,
};

GetMessageListRequest _$GetMessageListRequestFromJson(
  Map<String, dynamic> json,
) => GetMessageListRequest(
  limit: (json['limit'] as num?)?.toInt() ?? 0,
  forward: json['forward'] as bool? ?? false,
  cursor: json['cursor'] as String? ?? '',
  messageIds:
      (json['message_ids'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      [],
);

Map<String, dynamic> _$GetMessageListRequestToJson(
  GetMessageListRequest instance,
) => <String, dynamic>{
  'limit': instance.limit,
  'forward': instance.forward,
  'cursor': _emptyStringToNull(instance.cursor),
  'message_ids': instance.messageIds,
};

Message _$MessageFromJson(Map<String, dynamic> json) => Message(
  scheduleId: json['schedule_id'] as String? ?? '',
  sendTime: json['send_time'] as String? ?? '0',
  createTime: json['create_time'] as String? ?? '0',
  updateTime: json['update_time'] as String? ?? '0',
  readTime: json['read_time'] as String? ?? '0',
  consumeTime: json['consume_time'] as String? ?? '0',
  text: json['text'] as String? ?? '',
  id: json['id'] as String? ?? '',
  title: json['title'] as String? ?? '',
  imageUrl: json['image_url'] as String? ?? '',
  metadata:
      (json['metadata'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, e as String),
      ) ??
      {},
);

Map<String, dynamic> _$MessageToJson(Message instance) => <String, dynamic>{
  'schedule_id': _emptyStringToNull(instance.scheduleId),
  'send_time': instance.sendTime,
  'create_time': instance.createTime,
  'update_time': instance.updateTime,
  'read_time': instance.readTime,
  'consume_time': instance.consumeTime,
  'text': _emptyStringToNull(instance.text),
  'id': _emptyStringToNull(instance.id),
  'title': _emptyStringToNull(instance.title),
  'image_url': _emptyStringToNull(instance.imageUrl),
  'metadata': instance.metadata,
};

GetMessageListResponse _$GetMessageListResponseFromJson(
  Map<String, dynamic> json,
) => GetMessageListResponse(
  nextCursor: json['next_cursor'] as String? ?? '',
  prevCursor: json['prev_cursor'] as String? ?? '',
  cacheableCursor: json['cacheable_cursor'] as String? ?? '',
  messages:
      (json['messages'] as List<dynamic>?)
          ?.map((e) => Message.fromJson(e as Map<String, dynamic>))
          .toList() ??
      [],
);

Map<String, dynamic> _$GetMessageListResponseToJson(
  GetMessageListResponse instance,
) => <String, dynamic>{
  'next_cursor': _emptyStringToNull(instance.nextCursor),
  'prev_cursor': _emptyStringToNull(instance.prevCursor),
  'cacheable_cursor': _emptyStringToNull(instance.cacheableCursor),
  'messages': instance.messages.map((e) => e.toJson()).toList(),
};

UpdateMessageRequest _$UpdateMessageRequestFromJson(
  Map<String, dynamic> json,
) => UpdateMessageRequest(
  id: json['id'] as String? ?? '',
  readTime: json['read_time'] as String? ?? '0',
  consumeTime: json['consume_time'] as String? ?? '0',
);

Map<String, dynamic> _$UpdateMessageRequestToJson(
  UpdateMessageRequest instance,
) => <String, dynamic>{
  'id': _emptyStringToNull(instance.id),
  'read_time': instance.readTime,
  'consume_time': instance.consumeTime,
};

DeleteMessageRequest _$DeleteMessageRequestFromJson(
  Map<String, dynamic> json,
) => DeleteMessageRequest(id: json['id'] as String? ?? '');

Map<String, dynamic> _$DeleteMessageRequestToJson(
  DeleteMessageRequest instance,
) => <String, dynamic>{'id': _emptyStringToNull(instance.id)};

// dart format off

// **************************************************************************
// RetrofitGenerator
// **************************************************************************

// ignore_for_file: type=lint
// ignore_for_file: unnecessary_brace_in_string_interps,no_leading_underscores_for_local_identifiers,unused_element,unnecessary_string_interpolations,unused_element_parameter,avoid_unused_constructor_parameters,unreachable_from_main,avoid_redundant_argument_values

class _ApiClient implements ApiClient {
  _ApiClient(this._dio, {this.baseUrl, this.errorLogger});

  final Dio _dio;

  String? baseUrl;

  final ParseErrorLogger? errorLogger;

  @override
  Future<void> deleteIdentity() async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    const Map<String, dynamic>? _data = null;
    final _options = _setStreamType<void>(
      Options(method: 'DELETE', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            '/v1/identity',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    await _dio.fetch<void>(_options);
  }

  @override
  Future<void> healthcheck() async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    const Map<String, dynamic>? _data = null;
    final _options = _setStreamType<void>(
      Options(method: 'GET', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            '/healthcheck',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    await _dio.fetch<void>(_options);
  }

  @override
  Future<void> readycheck() async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    const Map<String, dynamic>? _data = null;
    final _options = _setStreamType<void>(
      Options(method: 'GET', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            '/readycheck',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    await _dio.fetch<void>(_options);
  }

  @override
  Future<Properties> listProperties() async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    const Map<String, dynamic>? _data = null;
    final _options = _setStreamType<Properties>(
      Options(method: 'GET', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            '/v1/properties',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    late Properties _value;
    try {
      _value = Properties.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    return _value;
  }

  @override
  Future<Session> authenticate({required AuthenticateRequest body}) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(body.toJson());
    final _options = _setStreamType<Session>(
      Options(method: 'POST', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            '/v1/authenticate',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    late Session _value;
    try {
      _value = Session.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    return _value;
  }

  @override
  Future<Session> authenticateRefresh({
    required AuthenticateRefreshRequest body,
  }) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(body.toJson());
    final _options = _setStreamType<Session>(
      Options(method: 'POST', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            '/v1/authenticate/refresh',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    late Session _value;
    try {
      _value = Session.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    return _value;
  }

  @override
  Future<ExperimentList> getExperiments({
    List<String>? names,
    List<String>? labels,
  }) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'names': names,
      r'labels': labels,
    };
    queryParameters.removeWhere((k, v) => v == null);
    final _headers = <String, dynamic>{};
    const Map<String, dynamic>? _data = null;
    final _options = _setStreamType<ExperimentList>(
      Options(method: 'GET', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            '/v1/experiment',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    late ExperimentList _value;
    try {
      _value = ExperimentList.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    return _value;
  }

  @override
  Future<FlagOverrideList> getFlagOverrides({
    List<String>? names,
    List<String>? labels,
  }) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'names': names,
      r'labels': labels,
    };
    queryParameters.removeWhere((k, v) => v == null);
    final _headers = <String, dynamic>{};
    const Map<String, dynamic>? _data = null;
    final _options = _setStreamType<FlagOverrideList>(
      Options(method: 'GET', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            '/v1/flag/override',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    late FlagOverrideList _value;
    try {
      _value = FlagOverrideList.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    return _value;
  }

  @override
  Future<FlagList> getFlags({List<String>? names, List<String>? labels}) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'names': names,
      r'labels': labels,
    };
    queryParameters.removeWhere((k, v) => v == null);
    final _headers = <String, dynamic>{};
    const Map<String, dynamic>? _data = null;
    final _options = _setStreamType<FlagList>(
      Options(method: 'GET', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            '/v1/flag',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    late FlagList _value;
    try {
      _value = FlagList.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    return _value;
  }

  @override
  Future<LiveEventList> getLiveEvents({
    int? pastRunCount,
    int? futureRunCount,
    String? startTimeSec,
    String? endTimeSec,
    List<String>? names,
    List<String>? labels,
  }) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'past_run_count': pastRunCount,
      r'future_run_count': futureRunCount,
      r'start_time_sec': startTimeSec,
      r'end_time_sec': endTimeSec,
      r'names': names,
      r'labels': labels,
    };
    queryParameters.removeWhere((k, v) => v == null);
    final _headers = <String, dynamic>{};
    const Map<String, dynamic>? _data = null;
    final _options = _setStreamType<LiveEventList>(
      Options(method: 'GET', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            '/v1/live-event',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    late LiveEventList _value;
    try {
      _value = LiveEventList.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    return _value;
  }

  @override
  Future<Session> identify({required IdentifyRequest body}) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(body.toJson());
    final _options = _setStreamType<Session>(
      Options(method: 'PUT', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            '/v1/identify',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    late Session _value;
    try {
      _value = Session.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    return _value;
  }

  @override
  Future<GetMessageListResponse> getMessageList({
    int? limit,
    bool? forward,
    String? cursor,
    List<String>? messageIds,
  }) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'limit': limit,
      r'forward': forward,
      r'cursor': cursor,
      r'message_ids': messageIds,
    };
    queryParameters.removeWhere((k, v) => v == null);
    final _headers = <String, dynamic>{};
    const Map<String, dynamic>? _data = null;
    final _options = _setStreamType<GetMessageListResponse>(
      Options(method: 'GET', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            '/v1/message',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    late GetMessageListResponse _value;
    try {
      _value = GetMessageListResponse.fromJson(_result.data!);
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options, response: _result);
      rethrow;
    }
    return _value;
  }

  @override
  Future<void> authenticateLogout({
    required AuthenticateLogoutRequest body,
  }) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(body.toJson());
    final _options = _setStreamType<void>(
      Options(method: 'POST', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            '/v1/authenticate/logout',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    await _dio.fetch<void>(_options);
  }

  @override
  Future<void> event({required EventRequest body}) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(body.toJson());
    final _options = _setStreamType<void>(
      Options(method: 'POST', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            '/v1/event',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    await _dio.fetch<void>(_options);
  }

  @override
  Future<void> serverEvent({required EventRequest body}) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(body.toJson());
    final _options = _setStreamType<void>(
      Options(method: 'POST', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            '/v1/server-event',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    await _dio.fetch<void>(_options);
  }

  @override
  Future<void> joinLiveEvent({required String id}) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    const Map<String, dynamic>? _data = null;
    final _options = _setStreamType<void>(
      Options(method: 'POST', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            '/v1/live-event/${id}/participation',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    await _dio.fetch<void>(_options);
  }

  @override
  Future<void> updateProperties({required UpdatePropertiesRequest body}) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(body.toJson());
    final _options = _setStreamType<void>(
      Options(method: 'PUT', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            '/v1/properties',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    await _dio.fetch<void>(_options);
  }

  @override
  Future<void> updateMessage({
    required String id,
    required UpdateMessageRequest body,
  }) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(body.toJson());
    final _options = _setStreamType<void>(
      Options(method: 'PUT', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            '/v1/message/${id}',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    await _dio.fetch<void>(_options);
  }

  @override
  Future<void> deleteMessage({required String id}) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    const Map<String, dynamic>? _data = null;
    final _options = _setStreamType<void>(
      Options(method: 'DELETE', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            '/v1/message/${id}',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    await _dio.fetch<void>(_options);
  }

  RequestOptions _setStreamType<T>(RequestOptions requestOptions) {
    if (T != dynamic &&
        !(requestOptions.responseType == ResponseType.bytes ||
            requestOptions.responseType == ResponseType.stream)) {
      if (T == String) {
        requestOptions.responseType = ResponseType.plain;
      } else {
        requestOptions.responseType = ResponseType.json;
      }
    }
    return requestOptions;
  }

  String _combineBaseUrls(String dioBaseUrl, String? baseUrl) {
    if (baseUrl == null || baseUrl.trim().isEmpty) {
      return dioBaseUrl;
    }

    final url = Uri.parse(baseUrl);

    if (url.isAbsolute) {
      return url.toString();
    }

    return Uri.parse(dioBaseUrl).resolveUri(url).toString();
  }
}

// dart format on
