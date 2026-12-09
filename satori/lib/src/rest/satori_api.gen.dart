
import 'dart:async';
import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:json_annotation/json_annotation.dart';

import 'package:retrofit/retrofit.dart';

part 'satori_api.gen.g.dart';

// Code  generated from the Satori protos. DO NOT EDIT.

String? _emptyStringToNull(String value) => value.isEmpty ? null : value;

String? _timestampToJson(DateTime? value) => value?.toUtc().toIso8601String();

enum FlagValueChangeReasonType {
  @JsonValue(0)
  unknown,
  @JsonValue(1)
  flagVariant,
  @JsonValue(2)
  liveEvent,
  @JsonValue(3)
  experiment;

  int toJson() => switch (this) {
    FlagValueChangeReasonType.unknown => 0,
    FlagValueChangeReasonType.flagVariant => 1,
    FlagValueChangeReasonType.liveEvent => 2,
    FlagValueChangeReasonType.experiment => 3,
  };

  @override
  String toString() => '${toJson()}';
}

enum FlagOverrideType {
  @JsonValue(0)
  flag,
  @JsonValue(1)
  flagVariant,
  @JsonValue(2)
  liveEventFlag,
  @JsonValue(3)
  liveEventFlagVariant,
  @JsonValue(4)
  experimentPhaseVariantFlag;

  int toJson() => switch (this) {
    FlagOverrideType.flag => 0,
    FlagOverrideType.flagVariant => 1,
    FlagOverrideType.liveEventFlag => 2,
    FlagOverrideType.liveEventFlagVariant => 3,
    FlagOverrideType.experimentPhaseVariantFlag => 4,
  };

  @override
  String toString() => '${toJson()}';
}

/// The status variants of a live event.
enum LiveEventStatus {
  @JsonValue(0)
  unknown,
  @JsonValue(1)
  active,
  @JsonValue(2)
  upcoming,
  @JsonValue(3)
  terminated;

  int toJson() => switch (this) {
    LiveEventStatus.unknown => 0,
    LiveEventStatus.active => 1,
    LiveEventStatus.upcoming => 2,
    LiveEventStatus.terminated => 3,
  };

  @override
  String toString() => '${toJson()}';
}

/// Log out a session, invalidate a refresh token, or log out all sessions/refresh tokens for a user.
@JsonSerializable(explicitToJson: true)
class AuthenticateLogoutRequest{
  const AuthenticateLogoutRequest({
    required this.token,
    required this.refreshToken,
  });

  /// Session token to log out.
  @JsonKey(name:'token', defaultValue: '', toJson: _emptyStringToNull)
  final String token;

  /// Refresh token to invalidate.
  @JsonKey(name:'refresh_token', defaultValue: '', toJson: _emptyStringToNull)
  final String refreshToken;

  factory AuthenticateLogoutRequest.fromJson(Map<String, dynamic> json) =>
    _$AuthenticateLogoutRequestFromJson(json);

  Map<String, dynamic> toJson() => _$AuthenticateLogoutRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Authenticate against the server with a refresh token.
@JsonSerializable(explicitToJson: true)
class AuthenticateRefreshRequest{
  const AuthenticateRefreshRequest({
    required this.refreshToken,
  });

  /// Refresh token.
  @JsonKey(name:'refresh_token', defaultValue: '', toJson: _emptyStringToNull)
  final String refreshToken;

  factory AuthenticateRefreshRequest.fromJson(Map<String, dynamic> json) =>
    _$AuthenticateRefreshRequestFromJson(json);

  Map<String, dynamic> toJson() => _$AuthenticateRefreshRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Authentication request
@JsonSerializable(explicitToJson: true)
class AuthenticateRequest{
  const AuthenticateRequest({
    required this.id,
    required this.noSession,
    required this.default_,
    required this.custom,
  });

  /// Identity ID. Must be between eight and 128 characters (inclusive). Must be an alphanumeric string with only underscores and hyphens allowed.
  @JsonKey(name:'id', defaultValue: '', toJson: _emptyStringToNull)
  final String id;

  /// Optional no_session modifies the request to only create/update an identity without creating a new session. If set to 'true' the response won't include a token and a refresh token.
  @JsonKey(name:'no_session', defaultValue: false)
  final bool noSession;

  /// Optional default properties to update with this call. If not set, properties are left as they are on the server.
  @JsonKey(name:'default', defaultValue: {})
  final Map<String, String> default_;

  /// Optional custom properties to update with this call. If not set, properties are left as they are on the server.
  @JsonKey(name:'custom', defaultValue: {})
  final Map<String, String> custom;

  factory AuthenticateRequest.fromJson(Map<String, dynamic> json) =>
    _$AuthenticateRequestFromJson(json);

  Map<String, dynamic> toJson() => _$AuthenticateRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// A single event. Usually, but not necessarily, part of a batch.
@JsonSerializable(explicitToJson: true)
class Event{
  const Event({
    required this.name,
    required this.id,
    required this.value,
    required this.timestamp,
    required this.identityId,
    required this.sessionId,
    required this.sessionIssuedAt,
    required this.sessionExpiresAt,
    required this.metadata,
  });

  /// Event name.
  @JsonKey(name:'name', defaultValue: '', toJson: _emptyStringToNull)
  final String name;

  /// Optional event ID assigned by the client, used to de-duplicate in retransmission scenarios. If not supplied the server will assign a randomly generated unique event identifier.
  @JsonKey(name:'id', defaultValue: '', toJson: _emptyStringToNull)
  final String id;

  /// Optional value.
  @JsonKey(name:'value', defaultValue: '', toJson: _emptyStringToNull)
  final String value;

  /// The time when the event was triggered on the producer side.
  @JsonKey(name:'timestamp', toJson: _timestampToJson)
  final DateTime? timestamp;

  /// The identity id associated with the event. Ignored if the event is published as part of a session.
  @JsonKey(name:'identity_id', defaultValue: '', toJson: _emptyStringToNull)
  final String identityId;

  /// The session id associated with the event. Ignored if the event is published as part of a session.
  @JsonKey(name:'session_id', defaultValue: '', toJson: _emptyStringToNull)
  final String sessionId;

  /// The session issued at associated with the event. Ignored if the event is published as part of a session.
  @JsonKey(name:'session_issued_at', defaultValue: '0')
  final String sessionIssuedAt;

  /// The session expires at associated with the event. Ignored if the event is published as part of a session.
  @JsonKey(name:'session_expires_at', defaultValue: '0')
  final String sessionExpiresAt;

  /// Event metadata, if any.
  @JsonKey(name:'metadata', defaultValue: {})
  final Map<String, String> metadata;

  factory Event.fromJson(Map<String, dynamic> json) =>
    _$EventFromJson(json);

  Map<String, dynamic> toJson() => _$EventToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Publish an event to the server
@JsonSerializable(explicitToJson: true)
class EventRequest{
  const EventRequest({
    required this.events,
  });

  /// Some number of events produced by a client.
  @JsonKey(name:'events', defaultValue: [])
  final List<Event> events;

  factory EventRequest.fromJson(Map<String, dynamic> json) =>
    _$EventRequestFromJson(json);

  Map<String, dynamic> toJson() => _$EventRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// An experiment that this user is partaking.
@JsonSerializable(explicitToJson: true)
class Experiment{
  const Experiment({
    required this.name,
    required this.value,
    required this.phaseName,
    required this.phaseVariantName,
    required this.labels,
    required this.flagNames,
  });

  /// Experiment name
  @JsonKey(name:'name', defaultValue: '', toJson: _emptyStringToNull)
  final String name;

  /// Value associated with this Experiment.
  @JsonKey(name:'value', defaultValue: '', toJson: _emptyStringToNull)
  final String value;

  /// Experiment Phase name
  @JsonKey(name:'phase_name', defaultValue: '', toJson: _emptyStringToNull)
  final String phaseName;

  /// Experiment Phase Variant name
  @JsonKey(name:'phase_variant_name', defaultValue: '', toJson: _emptyStringToNull)
  final String phaseVariantName;

  /// The labels associated with this experiment.
  @JsonKey(name:'labels', defaultValue: [])
  final List<String> labels;

  /// The names of the feature flags this experiment overrides.
  @JsonKey(name:'flag_names', defaultValue: [])
  final List<String> flagNames;

  factory Experiment.fromJson(Map<String, dynamic> json) =>
    _$ExperimentFromJson(json);

  Map<String, dynamic> toJson() => _$ExperimentToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// All experiments that this identity is involved with.
@JsonSerializable(explicitToJson: true)
class ExperimentList{
  const ExperimentList({
    required this.experiments,
  });

  /// All experiments for this identity.
  @JsonKey(name:'experiments', defaultValue: [])
  final List<Experiment> experiments;

  factory ExperimentList.fromJson(Map<String, dynamic> json) =>
    _$ExperimentListFromJson(json);

  Map<String, dynamic> toJson() => _$ExperimentListToJson(this);

  @override
  String toString() => jsonEncode(this);
}

@JsonSerializable(explicitToJson: true)
class FlagValueChangeReason{
  const FlagValueChangeReason({
    required this.type,
    required this.name,
    required this.variantName,
  });

  /// The type of the configuration that declared the override.
  @JsonKey(name:'type', unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
  final FlagValueChangeReasonType? type;

  /// The name of the configuration that overrides the flag value.
  @JsonKey(name:'name', defaultValue: '', toJson: _emptyStringToNull)
  final String name;

  /// The variant name of the configuration that overrides the flag value.
  @JsonKey(name:'variant_name', defaultValue: '', toJson: _emptyStringToNull)
  final String variantName;

  factory FlagValueChangeReason.fromJson(Map<String, dynamic> json) =>
    _$FlagValueChangeReasonFromJson(json);

  Map<String, dynamic> toJson() => _$FlagValueChangeReasonToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Feature flag available to the identity.
@JsonSerializable(explicitToJson: true)
class Flag{
  const Flag({
    required this.name,
    required this.value,
    required this.conditionChanged,
    required this.changeReason,
    required this.labels,
  });

  /// Flag name
  @JsonKey(name:'name', defaultValue: '', toJson: _emptyStringToNull)
  final String name;

  /// Value associated with this flag.
  @JsonKey(name:'value', defaultValue: '', toJson: _emptyStringToNull)
  final String value;

  /// Whether the value for this flag has conditionally changed from the default state.
  @JsonKey(name:'condition_changed', defaultValue: false)
  final bool conditionChanged;

  /// The origin of change on the flag value returned.
  @JsonKey(name:'change_reason')
  final FlagValueChangeReason? changeReason;

  /// The labels associated with this flag.
  @JsonKey(name:'labels', defaultValue: [])
  final List<String> labels;

  factory Flag.fromJson(Map<String, dynamic> json) =>
    _$FlagFromJson(json);

  Map<String, dynamic> toJson() => _$FlagToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// All flags available to the identity
@JsonSerializable(explicitToJson: true)
class FlagList{
  const FlagList({
    required this.flags,
  });

  /// All flags
  @JsonKey(name:'flags', defaultValue: [])
  final List<Flag> flags;

  factory FlagList.fromJson(Map<String, dynamic> json) =>
    _$FlagListFromJson(json);

  Map<String, dynamic> toJson() => _$FlagListToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// The details of a flag value override.
@JsonSerializable(explicitToJson: true)
class FlagOverrideValue{
  const FlagOverrideValue({
    required this.type,
    required this.name,
    required this.variantName,
    required this.value,
    required this.createTimeSec,
  });

  /// The type of the configuration that declared the override.
  @JsonKey(name:'type', unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
  final FlagOverrideType? type;

  /// The name of the configuration that overrides the flag value.
  @JsonKey(name:'name', defaultValue: '', toJson: _emptyStringToNull)
  final String name;

  /// The variant name of the configuration that overrides the flag value.
  @JsonKey(name:'variant_name', defaultValue: '', toJson: _emptyStringToNull)
  final String variantName;

  /// The value of the configuration that overrides the flag.
  @JsonKey(name:'value', defaultValue: '', toJson: _emptyStringToNull)
  final String value;

  /// The create time of the configuration that overrides the flag.
  @JsonKey(name:'create_time_sec', defaultValue: '0')
  final String createTimeSec;

  factory FlagOverrideValue.fromJson(Map<String, dynamic> json) =>
    _$FlagOverrideValueFromJson(json);

  Map<String, dynamic> toJson() => _$FlagOverrideValueToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Feature flag available to the identity.
@JsonSerializable(explicitToJson: true)
class FlagOverride{
  const FlagOverride({
    required this.flagName,
    required this.overrides,
    required this.labels,
  });

  /// Flag name
  @JsonKey(name:'flag_name', defaultValue: '', toJson: _emptyStringToNull)
  final String flagName;

  /// The list of configuration that affect the value of the flag.
  @JsonKey(name:'overrides', defaultValue: [])
  final List<FlagOverrideValue> overrides;

  /// The labels associated with this flag.
  @JsonKey(name:'labels', defaultValue: [])
  final List<String> labels;

  factory FlagOverride.fromJson(Map<String, dynamic> json) =>
    _$FlagOverrideFromJson(json);

  Map<String, dynamic> toJson() => _$FlagOverrideToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// All flags available to the identity and their value overrides
@JsonSerializable(explicitToJson: true)
class FlagOverrideList{
  const FlagOverrideList({
    required this.flags,
  });

  /// All flags
  @JsonKey(name:'flags', defaultValue: [])
  final List<FlagOverride> flags;

  factory FlagOverrideList.fromJson(Map<String, dynamic> json) =>
    _$FlagOverrideListFromJson(json);

  Map<String, dynamic> toJson() => _$FlagOverrideListToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Request to get all experiments data.
@JsonSerializable(explicitToJson: true)
class GetExperimentsRequest{
  const GetExperimentsRequest({
    required this.names,
    required this.labels,
  });

  /// Experiment names; if empty string, all experiments are returned based on the remaining filters.
  @JsonKey(name:'names', defaultValue: [])
  final List<String> names;

  /// Label names that must be defined for each Experiment; if empty string, all experiments are returned based on the remaining filters.
  @JsonKey(name:'labels', defaultValue: [])
  final List<String> labels;

  factory GetExperimentsRequest.fromJson(Map<String, dynamic> json) =>
    _$GetExperimentsRequestFromJson(json);

  Map<String, dynamic> toJson() => _$GetExperimentsRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Request to get all flags data.
@JsonSerializable(explicitToJson: true)
class GetFlagsRequest{
  const GetFlagsRequest({
    required this.names,
    required this.labels,
  });

  /// Flag names; if empty string, all flags are returned based on the remaining filters.
  @JsonKey(name:'names', defaultValue: [])
  final List<String> names;

  /// Label names that must be defined for each Flag; if empty string, all flags are returned based on the remaining filters.
  @JsonKey(name:'labels', defaultValue: [])
  final List<String> labels;

  factory GetFlagsRequest.fromJson(Map<String, dynamic> json) =>
    _$GetFlagsRequestFromJson(json);

  Map<String, dynamic> toJson() => _$GetFlagsRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Request to get all live events.
@JsonSerializable(explicitToJson: true)
class GetLiveEventsRequest{
  const GetLiveEventsRequest({
    required this.pastRunCount,
    required this.futureRunCount,
    required this.startTimeSec,
    required this.endTimeSec,
    required this.names,
    required this.labels,
  });

  /// The maximum number of past event runs to return for each live event.
  @JsonKey(name:'past_run_count', defaultValue: 0)
  final int pastRunCount;

  /// The maximum number of future event runs to return for each live event.
  @JsonKey(name:'future_run_count', defaultValue: 0)
  final int futureRunCount;

  /// Start time of the time window filter to apply.
  @JsonKey(name:'start_time_sec', defaultValue: '0')
  final String startTimeSec;

  /// End time of the time window filter to apply.
  @JsonKey(name:'end_time_sec', defaultValue: '0')
  final String endTimeSec;

  /// Live event names; if empty string, all live events are returned based on the remaining filters.
  @JsonKey(name:'names', defaultValue: [])
  final List<String> names;

  /// Label names that must be defined for each Live Event; if empty string, all live events are returned based on the remaining filters.
  @JsonKey(name:'labels', defaultValue: [])
  final List<String> labels;

  factory GetLiveEventsRequest.fromJson(Map<String, dynamic> json) =>
    _$GetLiveEventsRequestFromJson(json);

  Map<String, dynamic> toJson() => _$GetLiveEventsRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Request to join a 'explicit join' live event.
@JsonSerializable(explicitToJson: true)
class JoinLiveEventRequest{
  const JoinLiveEventRequest({
    required this.id,
  });

  /// Live event id to join.
  @JsonKey(name:'id', defaultValue: '', toJson: _emptyStringToNull)
  final String id;

  factory JoinLiveEventRequest.fromJson(Map<String, dynamic> json) =>
    _$JoinLiveEventRequestFromJson(json);

  Map<String, dynamic> toJson() => _$JoinLiveEventRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Enrich/replace the current session with a new ID.
@JsonSerializable(explicitToJson: true)
class IdentifyRequest{
  const IdentifyRequest({
    required this.id,
    required this.default_,
    required this.custom,
  });

  /// Identity ID to enrich the current session and return a new session. Old session will no longer be usable.
  @JsonKey(name:'id', defaultValue: '', toJson: _emptyStringToNull)
  final String id;

  /// Optional default properties to update with this call. If not set, properties are left as they are on the server.
  @JsonKey(name:'default', defaultValue: {})
  final Map<String, String> default_;

  /// Optional custom properties to update with this call. If not set, properties are left as they are on the server.
  @JsonKey(name:'custom', defaultValue: {})
  final Map<String, String> custom;

  factory IdentifyRequest.fromJson(Map<String, dynamic> json) =>
    _$IdentifyRequestFromJson(json);

  Map<String, dynamic> toJson() => _$IdentifyRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// A single live event.
@JsonSerializable(explicitToJson: true)
class LiveEvent{
  const LiveEvent({
    required this.name,
    required this.description,
    required this.value,
    required this.activeStartTimeSec,
    required this.activeEndTimeSec,
    required this.id,
    required this.startTimeSec,
    required this.endTimeSec,
    required this.durationSec,
    required this.resetCron,
    required this.status,
    required this.activeParticipationEndTimeSec,
    required this.labels,
    required this.flagNames,
  });

  /// Name.
  @JsonKey(name:'name', defaultValue: '', toJson: _emptyStringToNull)
  final String name;

  /// Description.
  @JsonKey(name:'description', defaultValue: '', toJson: _emptyStringToNull)
  final String description;

  /// Event value.
  @JsonKey(name:'value', defaultValue: '', toJson: _emptyStringToNull)
  final String value;

  /// Start time of current event run.
  @JsonKey(name:'active_start_time_sec', defaultValue: '0')
  final String activeStartTimeSec;

  /// End time of current event run.
  @JsonKey(name:'active_end_time_sec', defaultValue: '0')
  final String activeEndTimeSec;

  /// The live event identifier.
  @JsonKey(name:'id', defaultValue: '', toJson: _emptyStringToNull)
  final String id;

  /// Start time.
  @JsonKey(name:'start_time_sec', defaultValue: '0')
  final String startTimeSec;

  /// End time, 0 if it repeats forever.
  @JsonKey(name:'end_time_sec', defaultValue: '0')
  final String endTimeSec;

  /// Duration in seconds.
  @JsonKey(name:'duration_sec', defaultValue: '0')
  final String durationSec;

  /// Reset CRON schedule, if configured.
  @JsonKey(name:'reset_cron', defaultValue: '', toJson: _emptyStringToNull)
  final String resetCron;

  /// The status of this live event run.
  @JsonKey(name:'status', unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
  final LiveEventStatus? status;

  /// End time of the caller's participation, if participation_duration_sec is set on the event. 0 means no limit.
  @JsonKey(name:'active_participation_end_time_sec', defaultValue: '0')
  final String activeParticipationEndTimeSec;

  /// The labels associated with this live event.
  @JsonKey(name:'labels', defaultValue: [])
  final List<String> labels;

  /// The names of the feature flags this live event overrides.
  @JsonKey(name:'flag_names', defaultValue: [])
  final List<String> flagNames;

  factory LiveEvent.fromJson(Map<String, dynamic> json) =>
    _$LiveEventFromJson(json);

  Map<String, dynamic> toJson() => _$LiveEventToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// List of Live events.
@JsonSerializable(explicitToJson: true)
class LiveEventList{
  const LiveEventList({
    required this.liveEvents,
    required this.explicitJoinLiveEvents,
  });

  /// Live events.
  @JsonKey(name:'live_events', defaultValue: [])
  final List<LiveEvent> liveEvents;

  /// Live events that require explicit join.
  @JsonKey(name:'explicit_join_live_events', defaultValue: [])
  final List<LiveEvent> explicitJoinLiveEvents;

  factory LiveEventList.fromJson(Map<String, dynamic> json) =>
    _$LiveEventListFromJson(json);

  Map<String, dynamic> toJson() => _$LiveEventListToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Properties associated with an identity.
@JsonSerializable(explicitToJson: true)
class Properties{
  const Properties({
    required this.default_,
    required this.computed,
    required this.custom,
  });

  /// Event default properties.
  @JsonKey(name:'default', defaultValue: {})
  final Map<String, String> default_;

  /// Event computed properties.
  @JsonKey(name:'computed', defaultValue: {})
  final Map<String, String> computed;

  /// Event custom properties.
  @JsonKey(name:'custom', defaultValue: {})
  final Map<String, String> custom;

  factory Properties.fromJson(Map<String, dynamic> json) =>
    _$PropertiesFromJson(json);

  Map<String, dynamic> toJson() => _$PropertiesToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// A session.
@JsonSerializable(explicitToJson: true)
class Session{
  const Session({
    required this.token,
    required this.refreshToken,
    required this.properties,
  });

  /// Token credential.
  @JsonKey(name:'token', defaultValue: '', toJson: _emptyStringToNull)
  final String token;

  /// Refresh token.
  @JsonKey(name:'refresh_token', defaultValue: '', toJson: _emptyStringToNull)
  final String refreshToken;

  /// Properties associated with this identity.
  @JsonKey(name:'properties')
  final Properties? properties;

  factory Session.fromJson(Map<String, dynamic> json) =>
    _$SessionFromJson(json);

  Map<String, dynamic> toJson() => _$SessionToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Update Properties associated with this identity.
@JsonSerializable(explicitToJson: true)
class UpdatePropertiesRequest{
  const UpdatePropertiesRequest({
    this.recompute,
    required this.default_,
    required this.custom,
  });

  /// Informs the server to recompute the audience membership of the identity.
  @JsonKey(name:'recompute')
  final bool? recompute;

  /// Event default properties.
  @JsonKey(name:'default', defaultValue: {})
  final Map<String, String> default_;

  /// Event custom properties.
  @JsonKey(name:'custom', defaultValue: {})
  final Map<String, String> custom;

  factory UpdatePropertiesRequest.fromJson(Map<String, dynamic> json) =>
    _$UpdatePropertiesRequestFromJson(json);

  Map<String, dynamic> toJson() => _$UpdatePropertiesRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

@JsonSerializable(explicitToJson: true)
class GetMessageListRequest{
  const GetMessageListRequest({
    required this.limit,
    required this.forward,
    required this.cursor,
    required this.messageIds,
  });

  /// Max number of messages to return. Between 1 and 100.
  @JsonKey(name:'limit', defaultValue: 0)
  final int limit;

  /// True if listing should be older messages to newer, false if reverse.
  @JsonKey(name:'forward', defaultValue: false)
  final bool forward;

  /// A pagination cursor, if any.
  @JsonKey(name:'cursor', defaultValue: '', toJson: _emptyStringToNull)
  final String cursor;

  /// A list of message identifiers to be returned. If these are given as inputs, the pagination will be disabled.
  @JsonKey(name:'message_ids', defaultValue: [])
  final List<String> messageIds;

  factory GetMessageListRequest.fromJson(Map<String, dynamic> json) =>
    _$GetMessageListRequestFromJson(json);

  Map<String, dynamic> toJson() => _$GetMessageListRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// A scheduled message.
@JsonSerializable(explicitToJson: true)
class Message{
  const Message({
    required this.scheduleId,
    required this.sendTime,
    required this.createTime,
    required this.updateTime,
    required this.readTime,
    required this.consumeTime,
    required this.text,
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.metadata,
  });

  /// The identifier of the schedule.
  @JsonKey(name:'schedule_id', defaultValue: '', toJson: _emptyStringToNull)
  final String scheduleId;

  /// The send time for the message.
  @JsonKey(name:'send_time', defaultValue: '0')
  final String sendTime;

  /// The time the message was created.
  @JsonKey(name:'create_time', defaultValue: '0')
  final String createTime;

  /// The time the message was updated.
  @JsonKey(name:'update_time', defaultValue: '0')
  final String updateTime;

  /// The time the message was read by the client.
  @JsonKey(name:'read_time', defaultValue: '0')
  final String readTime;

  /// The time the message was consumed by the identity.
  @JsonKey(name:'consume_time', defaultValue: '0')
  final String consumeTime;

  /// The message's text.
  @JsonKey(name:'text', defaultValue: '', toJson: _emptyStringToNull)
  final String text;

  /// The message's unique identifier.
  @JsonKey(name:'id', defaultValue: '', toJson: _emptyStringToNull)
  final String id;

  /// The message's title.
  @JsonKey(name:'title', defaultValue: '', toJson: _emptyStringToNull)
  final String title;

  /// The message's image url.
  @JsonKey(name:'image_url', defaultValue: '', toJson: _emptyStringToNull)
  final String imageUrl;

  /// A key-value pairs of metadata.
  @JsonKey(name:'metadata', defaultValue: {})
  final Map<String, String> metadata;

  factory Message.fromJson(Map<String, dynamic> json) =>
    _$MessageFromJson(json);

  Map<String, dynamic> toJson() => _$MessageToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// A response containing all the messages for an identity.
@JsonSerializable(explicitToJson: true)
class GetMessageListResponse{
  const GetMessageListResponse({
    required this.nextCursor,
    required this.prevCursor,
    required this.cacheableCursor,
    required this.messages,
  });

  /// The cursor to send when retrieving the next page, if any.
  @JsonKey(name:'next_cursor', defaultValue: '', toJson: _emptyStringToNull)
  final String nextCursor;

  /// The cursor to send when retrieving the previous page, if any.
  @JsonKey(name:'prev_cursor', defaultValue: '', toJson: _emptyStringToNull)
  final String prevCursor;

  /// Cacheable cursor to list newer messages. Durable and designed to be stored, unlike next/prev cursors.
  @JsonKey(name:'cacheable_cursor', defaultValue: '', toJson: _emptyStringToNull)
  final String cacheableCursor;

  /// The list of messages.
  @JsonKey(name:'messages', defaultValue: [])
  final List<Message> messages;

  factory GetMessageListResponse.fromJson(Map<String, dynamic> json) =>
    _$GetMessageListResponseFromJson(json);

  Map<String, dynamic> toJson() => _$GetMessageListResponseToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// The request to update the status of a message.
@JsonSerializable(explicitToJson: true)
class UpdateMessageRequest{
  const UpdateMessageRequest({
    required this.id,
    required this.readTime,
    required this.consumeTime,
  });

  /// The identifier of the messages.
  @JsonKey(name:'id', defaultValue: '', toJson: _emptyStringToNull)
  final String id;

  /// The time the message was read at the client.
  @JsonKey(name:'read_time', defaultValue: '0')
  final String readTime;

  /// The time the message was consumed by the identity.
  @JsonKey(name:'consume_time', defaultValue: '0')
  final String consumeTime;

  factory UpdateMessageRequest.fromJson(Map<String, dynamic> json) =>
    _$UpdateMessageRequestFromJson(json);

  Map<String, dynamic> toJson() => _$UpdateMessageRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// The request to delete a scheduled message.
@JsonSerializable(explicitToJson: true)
class DeleteMessageRequest{
  const DeleteMessageRequest({
    required this.id,
  });

  /// The identifier of the message.
  @JsonKey(name:'id', defaultValue: '', toJson: _emptyStringToNull)
  final String id;

  factory DeleteMessageRequest.fromJson(Map<String, dynamic> json) =>
    _$DeleteMessageRequestFromJson(json);

  Map<String, dynamic> toJson() => _$DeleteMessageRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

@RestApi()
abstract class ApiClient {
  factory ApiClient(Dio dio, {String baseUrl}) = _ApiClient;

  /// Delete the caller's identity and associated data.
  @DELETE('/v1/identity')
  Future<void> deleteIdentity();

  /// A healthcheck which load balancers can use to check the service.
  @GET('/healthcheck')
  Future<void> healthcheck();

  /// A readycheck which load balancers can use to check the service.
  @GET('/readycheck')
  Future<void> readycheck();

  /// List properties associated with this identity.
  @GET('/v1/properties')
  Future<Properties> listProperties();

  /// Authenticate against the server.
  @POST('/v1/authenticate')
  Future<Session> authenticate({
    @Body() required AuthenticateRequest body,
  });

  /// Refresh a user's session using a refresh token retrieved from a previous authentication request.
  @POST('/v1/authenticate/refresh')
  Future<Session> authenticateRefresh({
    @Body() required AuthenticateRefreshRequest body,
  });

  /// Get or list all available experiments for this identity.
  @GET('/v1/experiment')
  Future<ExperimentList> getExperiments({
    @Query('names') List<String>? names,
    @Query('labels') List<String>? labels,
  });

  /// List all available flags and their value overrides for this identity.
  @GET('/v1/flag/override')
  Future<FlagOverrideList> getFlagOverrides({
    @Query('names') List<String>? names,
    @Query('labels') List<String>? labels,
  });

  /// List all available flags for this identity.
  @GET('/v1/flag')
  Future<FlagList> getFlags({
    @Query('names') List<String>? names,
    @Query('labels') List<String>? labels,
  });

  /// List available live events.
  @GET('/v1/live-event')
  Future<LiveEventList> getLiveEvents({
    @Query('past_run_count') int? pastRunCount,
    @Query('future_run_count') int? futureRunCount,
    @Query('start_time_sec') String? startTimeSec,
    @Query('end_time_sec') String? endTimeSec,
    @Query('names') List<String>? names,
    @Query('labels') List<String>? labels,
  });

  /// Enrich/replace the current session with new identifier.
  @PUT('/v1/identify')
  Future<Session> identify({
    @Body() required IdentifyRequest body,
  });

  /// Get the list of messages for the identity.
  @GET('/v1/message')
  Future<GetMessageListResponse> getMessageList({
    @Query('limit') int? limit,
    @Query('forward') bool? forward,
    @Query('cursor') String? cursor,
    @Query('message_ids') List<String>? messageIds,
  });

  /// Log out a session, invalidate a refresh token, or log out all sessions/refresh tokens for a user.
  @POST('/v1/authenticate/logout')
  Future<void> authenticateLogout({
    @Body() required AuthenticateLogoutRequest body,
  });

  /// Publish an event for this session.
  @POST('/v1/event')
  Future<void> event({
    @Body() required EventRequest body,
  });

  /// Publish server events for multiple distinct identities.
  @POST('/v1/server-event')
  Future<void> serverEvent({
    @Body() required EventRequest body,
  });

  /// Join an 'explicit join' live event.
  @POST('/v1/live-event/{id}/participation')
  Future<void> joinLiveEvent({
    @Path('id') required String id,
  });

  /// Update identity properties.
  @PUT('/v1/properties')
  Future<void> updateProperties({
    @Body() required UpdatePropertiesRequest body,
  });

  /// Updates a message for an identity.
  @PUT('/v1/message/{id}')
  Future<void> updateMessage({
    @Path('id') required String id,
    @Body() required UpdateMessageRequest body,
  });

  /// Deletes a message for an identity.
  @DELETE('/v1/message/{id}')
  Future<void> deleteMessage({
    @Path('id') required String id,
  });
}
