
import 'dart:convert';
import 'dart:typed_data';
import 'package:json_annotation/json_annotation.dart';

import 'package:nakama/src/rest/nakama_api.gen.dart';
part 'nakama_realtime.gen.g.dart';

// Code  generated from the Nakama protos. DO NOT EDIT.

String? _emptyStringToNull(String value) => value.isEmpty ? null : value;

String? _timestampToJson(DateTime? value) => value?.toUtc().toIso8601String();

Uint8List _bytesFromJson(String? value) =>
    value == null ? Uint8List(0) : base64Decode(value);

/// The type of chat channel.
enum ChannelJoinType {
  /// Default case. Assumed as ROOM type.
  @JsonValue(0)
  typeUnspecified,
  /// A room which anyone can join to chat.
  @JsonValue(1)
  room,
  /// A private channel for 1-on-1 chat.
  @JsonValue(2)
  directMessage,
  /// A channel for group chat.
  @JsonValue(3)
  group;

  int toJson() => switch (this) {
    ChannelJoinType.typeUnspecified => 0,
    ChannelJoinType.room => 1,
    ChannelJoinType.directMessage => 2,
    ChannelJoinType.group => 3,
  };

  @override
  String toString() => '${toJson()}';
}

/// The selection of possible error codes.
enum ErrorCode {
  /// An unexpected result from the server.
  @JsonValue(0)
  runtimeException,
  /// The server received a message which is not recognised.
  @JsonValue(1)
  unrecognizedPayload,
  /// A message was expected but contains no content.
  @JsonValue(2)
  missingPayload,
  /// Fields in the message have an invalid format.
  @JsonValue(3)
  badInput,
  /// The match id was not found.
  @JsonValue(4)
  matchNotFound,
  /// The match join was rejected.
  @JsonValue(5)
  matchJoinRejected,
  /// The runtime function does not exist on the server.
  @JsonValue(6)
  runtimeFunctionNotFound,
  /// The runtime function executed with an error.
  @JsonValue(7)
  runtimeFunctionException;

  int toJson() => switch (this) {
    ErrorCode.runtimeException => 0,
    ErrorCode.unrecognizedPayload => 1,
    ErrorCode.missingPayload => 2,
    ErrorCode.badInput => 3,
    ErrorCode.matchNotFound => 4,
    ErrorCode.matchJoinRejected => 5,
    ErrorCode.runtimeFunctionNotFound => 6,
    ErrorCode.runtimeFunctionException => 7,
  };

  @override
  String toString() => '${toJson()}';
}

/// A user session associated to a stream, usually through a list operation or a join/leave event.
@JsonSerializable(explicitToJson: true)
class UserPresence{
  const UserPresence({
    required this.userId,
    required this.sessionId,
    required this.username,
    required this.persistence,
    this.status,
  });

  /// The user this presence belongs to.
  @JsonKey(name:'user_id', defaultValue: '', toJson: _emptyStringToNull)
  final String userId;

  /// A unique session ID identifying the particular connection, because the user may have many.
  @JsonKey(name:'session_id', defaultValue: '', toJson: _emptyStringToNull)
  final String sessionId;

  /// The username for display purposes.
  @JsonKey(name:'username', defaultValue: '', toJson: _emptyStringToNull)
  final String username;

  /// Whether this presence generates persistent data/messages, if applicable for the stream type.
  @JsonKey(name:'persistence', defaultValue: false)
  final bool persistence;

  /// A user-set status message for this stream, if applicable.
  @JsonKey(name:'status')
  final String? status;

  factory UserPresence.fromJson(Map<String, dynamic> json) =>
    _$UserPresenceFromJson(json);

  Map<String, dynamic> toJson() => _$UserPresenceToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// A realtime chat channel.
@JsonSerializable(explicitToJson: true)
class Channel{
  const Channel({
    required this.id,
    required this.self,
    required this.roomName,
    required this.groupId,
    required this.userIdOne,
    required this.userIdTwo,
    required this.presences,
  });

  /// The ID of the channel.
  @JsonKey(name:'id', defaultValue: '', toJson: _emptyStringToNull)
  final String id;

  /// A reference to the current user's presence in the channel.
  @JsonKey(name:'self')
  final UserPresence? self;

  /// The name of the chat room, or an empty string if this message was not sent through a chat room.
  @JsonKey(name:'room_name', defaultValue: '', toJson: _emptyStringToNull)
  final String roomName;

  /// The ID of the group, or an empty string if this message was not sent through a group channel.
  @JsonKey(name:'group_id', defaultValue: '', toJson: _emptyStringToNull)
  final String groupId;

  /// The ID of the first DM user, or an empty string if this message was not sent through a DM chat.
  @JsonKey(name:'user_id_one', defaultValue: '', toJson: _emptyStringToNull)
  final String userIdOne;

  /// The ID of the second DM user, or an empty string if this message was not sent through a DM chat.
  @JsonKey(name:'user_id_two', defaultValue: '', toJson: _emptyStringToNull)
  final String userIdTwo;

  /// The users currently in the channel.
  @JsonKey(name:'presences', defaultValue: [])
  final List<UserPresence> presences;

  factory Channel.fromJson(Map<String, dynamic> json) =>
    _$ChannelFromJson(json);

  Map<String, dynamic> toJson() => _$ChannelToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Join operation for a realtime chat channel.
@JsonSerializable(explicitToJson: true)
class ChannelJoin{
  const ChannelJoin({
    required this.target,
    required this.type,
    this.persistence,
    this.hidden,
  });

  /// The user ID to DM with, group ID to chat with, or room channel name to join.
  @JsonKey(name:'target', defaultValue: '', toJson: _emptyStringToNull)
  final String target;

  /// The type of the chat channel.
  @JsonKey(name:'type', defaultValue: 0)
  final int type;

  /// Whether messages sent on this channel should be persistent.
  @JsonKey(name:'persistence')
  final bool? persistence;

  /// Whether the user should appear in the channel's presence list and events.
  @JsonKey(name:'hidden')
  final bool? hidden;

  factory ChannelJoin.fromJson(Map<String, dynamic> json) =>
    _$ChannelJoinFromJson(json);

  Map<String, dynamic> toJson() => _$ChannelJoinToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Leave a realtime channel.
@JsonSerializable(explicitToJson: true)
class ChannelLeave{
  const ChannelLeave({
    required this.channelId,
  });

  /// The ID of the channel to leave.
  @JsonKey(name:'channel_id', defaultValue: '', toJson: _emptyStringToNull)
  final String channelId;

  factory ChannelLeave.fromJson(Map<String, dynamic> json) =>
    _$ChannelLeaveFromJson(json);

  Map<String, dynamic> toJson() => _$ChannelLeaveToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// A receipt reply from a channel message send operation.
@JsonSerializable(explicitToJson: true)
class ChannelMessageAck{
  const ChannelMessageAck({
    required this.channelId,
    required this.messageId,
    this.code,
    required this.username,
    required this.createTime,
    required this.updateTime,
    this.persistent,
    required this.roomName,
    required this.groupId,
    required this.userIdOne,
    required this.userIdTwo,
  });

  /// The channel the message was sent to.
  @JsonKey(name:'channel_id', defaultValue: '', toJson: _emptyStringToNull)
  final String channelId;

  /// The unique ID assigned to the message.
  @JsonKey(name:'message_id', defaultValue: '', toJson: _emptyStringToNull)
  final String messageId;

  /// The code representing a message type or category.
  @JsonKey(name:'code')
  final int? code;

  /// Username of the message sender.
  @JsonKey(name:'username', defaultValue: '', toJson: _emptyStringToNull)
  final String username;

  /// The UNIX time (for gRPC clients) or ISO string (for REST clients) when the message was created.
  @JsonKey(name:'create_time', toJson: _timestampToJson)
  final DateTime? createTime;

  /// The UNIX time (for gRPC clients) or ISO string (for REST clients) when the message was last updated.
  @JsonKey(name:'update_time', toJson: _timestampToJson)
  final DateTime? updateTime;

  /// True if the message was persisted to the channel's history, false otherwise.
  @JsonKey(name:'persistent')
  final bool? persistent;

  /// The name of the chat room, or an empty string if this message was not sent through a chat room.
  @JsonKey(name:'room_name', defaultValue: '', toJson: _emptyStringToNull)
  final String roomName;

  /// The ID of the group, or an empty string if this message was not sent through a group channel.
  @JsonKey(name:'group_id', defaultValue: '', toJson: _emptyStringToNull)
  final String groupId;

  /// The ID of the first DM user, or an empty string if this message was not sent through a DM chat.
  @JsonKey(name:'user_id_one', defaultValue: '', toJson: _emptyStringToNull)
  final String userIdOne;

  /// The ID of the second DM user, or an empty string if this message was not sent through a DM chat.
  @JsonKey(name:'user_id_two', defaultValue: '', toJson: _emptyStringToNull)
  final String userIdTwo;

  factory ChannelMessageAck.fromJson(Map<String, dynamic> json) =>
    _$ChannelMessageAckFromJson(json);

  Map<String, dynamic> toJson() => _$ChannelMessageAckToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Send a message to a realtime channel.
@JsonSerializable(explicitToJson: true)
class ChannelMessageSend{
  const ChannelMessageSend({
    required this.channelId,
    required this.content,
  });

  /// The channel to sent to.
  @JsonKey(name:'channel_id', defaultValue: '', toJson: _emptyStringToNull)
  final String channelId;

  /// Message content.
  @JsonKey(name:'content', defaultValue: '', toJson: _emptyStringToNull)
  final String content;

  factory ChannelMessageSend.fromJson(Map<String, dynamic> json) =>
    _$ChannelMessageSendFromJson(json);

  Map<String, dynamic> toJson() => _$ChannelMessageSendToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Update a message previously sent to a realtime channel.
@JsonSerializable(explicitToJson: true)
class ChannelMessageUpdate{
  const ChannelMessageUpdate({
    required this.channelId,
    required this.messageId,
    required this.content,
  });

  /// The channel the message was sent to.
  @JsonKey(name:'channel_id', defaultValue: '', toJson: _emptyStringToNull)
  final String channelId;

  /// The ID assigned to the message to update.
  @JsonKey(name:'message_id', defaultValue: '', toJson: _emptyStringToNull)
  final String messageId;

  /// New message content.
  @JsonKey(name:'content', defaultValue: '', toJson: _emptyStringToNull)
  final String content;

  factory ChannelMessageUpdate.fromJson(Map<String, dynamic> json) =>
    _$ChannelMessageUpdateFromJson(json);

  Map<String, dynamic> toJson() => _$ChannelMessageUpdateToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Remove a message previously sent to a realtime channel.
@JsonSerializable(explicitToJson: true)
class ChannelMessageRemove{
  const ChannelMessageRemove({
    required this.channelId,
    required this.messageId,
  });

  /// The channel the message was sent to.
  @JsonKey(name:'channel_id', defaultValue: '', toJson: _emptyStringToNull)
  final String channelId;

  /// The ID assigned to the message to update.
  @JsonKey(name:'message_id', defaultValue: '', toJson: _emptyStringToNull)
  final String messageId;

  factory ChannelMessageRemove.fromJson(Map<String, dynamic> json) =>
    _$ChannelMessageRemoveFromJson(json);

  Map<String, dynamic> toJson() => _$ChannelMessageRemoveToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// A set of joins and leaves on a particular channel.
@JsonSerializable(explicitToJson: true)
class ChannelPresenceEvent{
  const ChannelPresenceEvent({
    required this.channelId,
    required this.roomName,
    required this.groupId,
    required this.userIdOne,
    required this.userIdTwo,
    required this.joins,
    required this.leaves,
  });

  /// The channel identifier this event is for.
  @JsonKey(name:'channel_id', defaultValue: '', toJson: _emptyStringToNull)
  final String channelId;

  /// The name of the chat room, or an empty string if this message was not sent through a chat room.
  @JsonKey(name:'room_name', defaultValue: '', toJson: _emptyStringToNull)
  final String roomName;

  /// The ID of the group, or an empty string if this message was not sent through a group channel.
  @JsonKey(name:'group_id', defaultValue: '', toJson: _emptyStringToNull)
  final String groupId;

  /// The ID of the first DM user, or an empty string if this message was not sent through a DM chat.
  @JsonKey(name:'user_id_one', defaultValue: '', toJson: _emptyStringToNull)
  final String userIdOne;

  /// The ID of the second DM user, or an empty string if this message was not sent through a DM chat.
  @JsonKey(name:'user_id_two', defaultValue: '', toJson: _emptyStringToNull)
  final String userIdTwo;

  /// Presences joining the channel as part of this event, if any.
  @JsonKey(name:'joins', defaultValue: [])
  final List<UserPresence> joins;

  /// Presences leaving the channel as part of this event, if any.
  @JsonKey(name:'leaves', defaultValue: [])
  final List<UserPresence> leaves;

  factory ChannelPresenceEvent.fromJson(Map<String, dynamic> json) =>
    _$ChannelPresenceEventFromJson(json);

  Map<String, dynamic> toJson() => _$ChannelPresenceEventToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// A logical error which may occur on the server.
@JsonSerializable(explicitToJson: true)
class Error{
  const Error({
    required this.code,
    required this.message,
    required this.context,
  });

  /// The error code which should be one of "Error.Code" enums.
  @JsonKey(name:'code', defaultValue: 0)
  final int code;

  /// A message in English to help developers debug the response.
  @JsonKey(name:'message', defaultValue: '', toJson: _emptyStringToNull)
  final String message;

  /// Additional error details which may be different for each response.
  @JsonKey(name:'context', defaultValue: {})
  final Map<String, String> context;

  factory Error.fromJson(Map<String, dynamic> json) =>
    _$ErrorFromJson(json);

  Map<String, dynamic> toJson() => _$ErrorToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// A realtime match.
@JsonSerializable(explicitToJson: true)
class Match{
  const Match({
    required this.matchId,
    required this.authoritative,
    this.label,
    required this.size,
    required this.self,
    required this.presences,
  });

  /// The match unique ID.
  @JsonKey(name:'match_id', defaultValue: '', toJson: _emptyStringToNull)
  final String matchId;

  /// True if it's an server-managed authoritative match, false otherwise.
  @JsonKey(name:'authoritative', defaultValue: false)
  final bool authoritative;

  /// Match label, if any.
  @JsonKey(name:'label')
  final String? label;

  /// The number of users currently in the match.
  @JsonKey(name:'size', defaultValue: 0)
  final int size;

  /// A reference to the current user's presence in the match.
  @JsonKey(name:'self')
  final UserPresence? self;

  /// The users currently in the match.
  @JsonKey(name:'presences', defaultValue: [])
  final List<UserPresence> presences;

  factory Match.fromJson(Map<String, dynamic> json) =>
    _$MatchFromJson(json);

  Map<String, dynamic> toJson() => _$MatchToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Create a new realtime match.
@JsonSerializable(explicitToJson: true)
class MatchCreate{
  const MatchCreate({
    this.name,
  });

  /// Optional name to use when creating the match.
  @JsonKey(name:'name')
  final String? name;

  factory MatchCreate.fromJson(Map<String, dynamic> json) =>
    _$MatchCreateFromJson(json);

  Map<String, dynamic> toJson() => _$MatchCreateToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Realtime match data received from the server.
@JsonSerializable(explicitToJson: true)
class MatchData{
  const MatchData({
    required this.matchId,
    required this.presence,
    required this.opCode,
    required this.data,
    required this.reliable,
  });

  /// The match unique ID.
  @JsonKey(name:'match_id', defaultValue: '', toJson: _emptyStringToNull)
  final String matchId;

  /// A reference to the user presence that sent this data, if any.
  @JsonKey(name:'presence')
  final UserPresence? presence;

  /// Op code value.
  @JsonKey(name:'op_code', defaultValue: '0')
  final String opCode;

  /// Data payload, if any.
  @JsonKey(name:'data', fromJson: _bytesFromJson, toJson: base64Encode)
  final Uint8List data;

  /// True if this data was delivered reliably, false otherwise.
  @JsonKey(name:'reliable', defaultValue: false)
  final bool reliable;

  factory MatchData.fromJson(Map<String, dynamic> json) =>
    _$MatchDataFromJson(json);

  Map<String, dynamic> toJson() => _$MatchDataToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Send realtime match data to the server.
@JsonSerializable(explicitToJson: true)
class MatchDataSend{
  const MatchDataSend({
    required this.matchId,
    required this.opCode,
    required this.data,
    required this.reliable,
    required this.presences,
  });

  /// The match unique ID.
  @JsonKey(name:'match_id', defaultValue: '', toJson: _emptyStringToNull)
  final String matchId;

  /// Op code value.
  @JsonKey(name:'op_code', defaultValue: '0')
  final String opCode;

  /// Data payload, if any.
  @JsonKey(name:'data', fromJson: _bytesFromJson, toJson: base64Encode)
  final Uint8List data;

  /// True if the data should be sent reliably, false otherwise.
  @JsonKey(name:'reliable', defaultValue: false)
  final bool reliable;

  /// List of presences in the match to deliver to, if filtering is required. Otherwise deliver to everyone in the match.
  @JsonKey(name:'presences', defaultValue: [])
  final List<UserPresence> presences;

  factory MatchDataSend.fromJson(Map<String, dynamic> json) =>
    _$MatchDataSendFromJson(json);

  Map<String, dynamic> toJson() => _$MatchDataSendToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Join an existing realtime match.
@JsonSerializable(explicitToJson: true)
class MatchJoin{
  const MatchJoin({
    required this.metadata,
    this.matchId,
    this.token,
  });

  /// An optional set of key-value metadata pairs to be passed to the match handler, if any.
  @JsonKey(name:'metadata', defaultValue: {})
  final Map<String, String> metadata;

  /// The match unique ID.
  @JsonKey(name:'match_id', includeIfNull: false)
  final String? matchId;

  /// A matchmaking result token.
  @JsonKey(name:'token', includeIfNull: false)
  final String? token;

  factory MatchJoin.fromJson(Map<String, dynamic> json) =>
    _$MatchJoinFromJson(json);

  Map<String, dynamic> toJson() => _$MatchJoinToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Leave a realtime match.
@JsonSerializable(explicitToJson: true)
class MatchLeave{
  const MatchLeave({
    required this.matchId,
  });

  /// The match unique ID.
  @JsonKey(name:'match_id', defaultValue: '', toJson: _emptyStringToNull)
  final String matchId;

  factory MatchLeave.fromJson(Map<String, dynamic> json) =>
    _$MatchLeaveFromJson(json);

  Map<String, dynamic> toJson() => _$MatchLeaveToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// A set of joins and leaves on a particular realtime match.
@JsonSerializable(explicitToJson: true)
class MatchPresenceEvent{
  const MatchPresenceEvent({
    required this.matchId,
    required this.joins,
    required this.leaves,
  });

  /// The match unique ID.
  @JsonKey(name:'match_id', defaultValue: '', toJson: _emptyStringToNull)
  final String matchId;

  /// User presences that have just joined the match.
  @JsonKey(name:'joins', defaultValue: [])
  final List<UserPresence> joins;

  /// User presences that have just left the match.
  @JsonKey(name:'leaves', defaultValue: [])
  final List<UserPresence> leaves;

  factory MatchPresenceEvent.fromJson(Map<String, dynamic> json) =>
    _$MatchPresenceEventFromJson(json);

  Map<String, dynamic> toJson() => _$MatchPresenceEventToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Start a new matchmaking process.
@JsonSerializable(explicitToJson: true)
class MatchmakerAdd{
  const MatchmakerAdd({
    required this.minCount,
    required this.maxCount,
    required this.query,
    this.countMultiple,
    required this.stringProperties,
    required this.numericProperties,
  });

  /// Minimum total user count to match together.
  @JsonKey(name:'min_count', defaultValue: 0)
  final int minCount;

  /// Maximum total user count to match together.
  @JsonKey(name:'max_count', defaultValue: 0)
  final int maxCount;

  /// Filter query used to identify suitable users.
  @JsonKey(name:'query', defaultValue: '', toJson: _emptyStringToNull)
  final String query;

  /// Optional multiple of the count that must be satisfied.
  @JsonKey(name:'count_multiple')
  final int? countMultiple;

  /// String properties.
  @JsonKey(name:'string_properties', defaultValue: {})
  final Map<String, String> stringProperties;

  /// Numeric properties.
  @JsonKey(name:'numeric_properties', defaultValue: {})
  final Map<String, double> numericProperties;

  factory MatchmakerAdd.fromJson(Map<String, dynamic> json) =>
    _$MatchmakerAddFromJson(json);

  Map<String, dynamic> toJson() => _$MatchmakerAddToJson(this);

  @override
  String toString() => jsonEncode(this);
}

@JsonSerializable(explicitToJson: true)
class MatchmakerMatchedMatchmakerUser{
  const MatchmakerMatchedMatchmakerUser({
    required this.presence,
    required this.partyId,
    required this.stringProperties,
    required this.numericProperties,
  });

  /// User info.
  @JsonKey(name:'presence')
  final UserPresence? presence;

  /// Party identifier, if this user was matched as a party member.
  @JsonKey(name:'party_id', defaultValue: '', toJson: _emptyStringToNull)
  final String partyId;

  /// String properties.
  @JsonKey(name:'string_properties', defaultValue: {})
  final Map<String, String> stringProperties;

  /// Numeric properties.
  @JsonKey(name:'numeric_properties', defaultValue: {})
  final Map<String, double> numericProperties;

  factory MatchmakerMatchedMatchmakerUser.fromJson(Map<String, dynamic> json) =>
    _$MatchmakerMatchedMatchmakerUserFromJson(json);

  Map<String, dynamic> toJson() => _$MatchmakerMatchedMatchmakerUserToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// A successful matchmaking result.
@JsonSerializable(explicitToJson: true)
class MatchmakerMatched{
  const MatchmakerMatched({
    required this.ticket,
    required this.self,
    required this.users,
    this.matchId,
    this.token,
  });

  /// The matchmaking ticket that has completed.
  @JsonKey(name:'ticket', defaultValue: '', toJson: _emptyStringToNull)
  final String ticket;

  /// A reference to the current user and their properties.
  @JsonKey(name:'self')
  final MatchmakerMatchedMatchmakerUser? self;

  /// The users that have been matched together, and information about their matchmaking data.
  @JsonKey(name:'users', defaultValue: [])
  final List<MatchmakerMatchedMatchmakerUser> users;

  /// Match ID.
  @JsonKey(name:'match_id', includeIfNull: false)
  final String? matchId;

  /// Match join token.
  @JsonKey(name:'token', includeIfNull: false)
  final String? token;

  factory MatchmakerMatched.fromJson(Map<String, dynamic> json) =>
    _$MatchmakerMatchedFromJson(json);

  Map<String, dynamic> toJson() => _$MatchmakerMatchedToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Cancel an existing ongoing matchmaking process.
@JsonSerializable(explicitToJson: true)
class MatchmakerRemove{
  const MatchmakerRemove({
    required this.ticket,
  });

  /// The ticket to cancel.
  @JsonKey(name:'ticket', defaultValue: '', toJson: _emptyStringToNull)
  final String ticket;

  factory MatchmakerRemove.fromJson(Map<String, dynamic> json) =>
    _$MatchmakerRemoveFromJson(json);

  Map<String, dynamic> toJson() => _$MatchmakerRemoveToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// A ticket representing a new matchmaking process.
@JsonSerializable(explicitToJson: true)
class MatchmakerTicket{
  const MatchmakerTicket({
    required this.ticket,
  });

  /// The ticket that can be used to cancel matchmaking.
  @JsonKey(name:'ticket', defaultValue: '', toJson: _emptyStringToNull)
  final String ticket;

  factory MatchmakerTicket.fromJson(Map<String, dynamic> json) =>
    _$MatchmakerTicketFromJson(json);

  Map<String, dynamic> toJson() => _$MatchmakerTicketToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// A collection of zero or more notifications.
@JsonSerializable(explicitToJson: true)
class Notifications{
  const Notifications({
    required this.notifications,
  });

  /// Collection of notifications.
  @JsonKey(name:'notifications', defaultValue: [])
  final List<Notification> notifications;

  factory Notifications.fromJson(Map<String, dynamic> json) =>
    _$NotificationsFromJson(json);

  Map<String, dynamic> toJson() => _$NotificationsToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// A snapshot of statuses for some set of users.
@JsonSerializable(explicitToJson: true)
class Status{
  const Status({
    required this.presences,
  });

  /// User statuses.
  @JsonKey(name:'presences', defaultValue: [])
  final List<UserPresence> presences;

  factory Status.fromJson(Map<String, dynamic> json) =>
    _$StatusFromJson(json);

  Map<String, dynamic> toJson() => _$StatusToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Start receiving status updates for some set of users.
@JsonSerializable(explicitToJson: true)
class StatusFollow{
  const StatusFollow({
    required this.userIds,
    required this.usernames,
  });

  /// User IDs to follow.
  @JsonKey(name:'user_ids', defaultValue: [])
  final List<String> userIds;

  /// Usernames to follow.
  @JsonKey(name:'usernames', defaultValue: [])
  final List<String> usernames;

  factory StatusFollow.fromJson(Map<String, dynamic> json) =>
    _$StatusFollowFromJson(json);

  Map<String, dynamic> toJson() => _$StatusFollowToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// A batch of status updates for a given user.
@JsonSerializable(explicitToJson: true)
class StatusPresenceEvent{
  const StatusPresenceEvent({
    required this.joins,
    required this.leaves,
  });

  /// New statuses for the user.
  @JsonKey(name:'joins', defaultValue: [])
  final List<UserPresence> joins;

  /// Previous statuses for the user.
  @JsonKey(name:'leaves', defaultValue: [])
  final List<UserPresence> leaves;

  factory StatusPresenceEvent.fromJson(Map<String, dynamic> json) =>
    _$StatusPresenceEventFromJson(json);

  Map<String, dynamic> toJson() => _$StatusPresenceEventToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Stop receiving status updates for some set of users.
@JsonSerializable(explicitToJson: true)
class StatusUnfollow{
  const StatusUnfollow({
    required this.userIds,
  });

  /// Users to unfollow.
  @JsonKey(name:'user_ids', defaultValue: [])
  final List<String> userIds;

  factory StatusUnfollow.fromJson(Map<String, dynamic> json) =>
    _$StatusUnfollowFromJson(json);

  Map<String, dynamic> toJson() => _$StatusUnfollowToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Set the user's own status.
@JsonSerializable(explicitToJson: true)
class StatusUpdate{
  const StatusUpdate({
    this.status,
  });

  /// Status string to set, if not present the user will appear offline.
  @JsonKey(name:'status')
  final String? status;

  factory StatusUpdate.fromJson(Map<String, dynamic> json) =>
    _$StatusUpdateFromJson(json);

  Map<String, dynamic> toJson() => _$StatusUpdateToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Represents identifying information for a stream.
@JsonSerializable(explicitToJson: true)
class Stream{
  const Stream({
    required this.mode,
    required this.subject,
    required this.subcontext,
    required this.label,
  });

  /// Mode identifies the type of stream.
  @JsonKey(name:'mode', defaultValue: 0)
  final int mode;

  /// Subject is the primary identifier, if any.
  @JsonKey(name:'subject', defaultValue: '', toJson: _emptyStringToNull)
  final String subject;

  /// Subcontext is a secondary identifier, if any.
  @JsonKey(name:'subcontext', defaultValue: '', toJson: _emptyStringToNull)
  final String subcontext;

  /// The label is an arbitrary identifying string, if the stream has one.
  @JsonKey(name:'label', defaultValue: '', toJson: _emptyStringToNull)
  final String label;

  factory Stream.fromJson(Map<String, dynamic> json) =>
    _$StreamFromJson(json);

  Map<String, dynamic> toJson() => _$StreamToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// A data message delivered over a stream.
@JsonSerializable(explicitToJson: true)
class StreamData{
  const StreamData({
    required this.stream,
    required this.sender,
    required this.data,
    required this.reliable,
  });

  /// The stream this data message relates to.
  @JsonKey(name:'stream')
  final Stream? stream;

  /// The sender, if any.
  @JsonKey(name:'sender')
  final UserPresence? sender;

  /// Arbitrary contents of the data message.
  @JsonKey(name:'data', defaultValue: '', toJson: _emptyStringToNull)
  final String data;

  /// True if this data was delivered reliably, false otherwise.
  @JsonKey(name:'reliable', defaultValue: false)
  final bool reliable;

  factory StreamData.fromJson(Map<String, dynamic> json) =>
    _$StreamDataFromJson(json);

  Map<String, dynamic> toJson() => _$StreamDataToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// A set of joins and leaves on a particular stream.
@JsonSerializable(explicitToJson: true)
class StreamPresenceEvent{
  const StreamPresenceEvent({
    required this.stream,
    required this.joins,
    required this.leaves,
  });

  /// The stream this event relates to.
  @JsonKey(name:'stream')
  final Stream? stream;

  /// Presences joining the stream as part of this event, if any.
  @JsonKey(name:'joins', defaultValue: [])
  final List<UserPresence> joins;

  /// Presences leaving the stream as part of this event, if any.
  @JsonKey(name:'leaves', defaultValue: [])
  final List<UserPresence> leaves;

  factory StreamPresenceEvent.fromJson(Map<String, dynamic> json) =>
    _$StreamPresenceEventFromJson(json);

  Map<String, dynamic> toJson() => _$StreamPresenceEventToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Application-level heartbeat and connection check.
@JsonSerializable(explicitToJson: true)
class Ping{
  const Ping();

  factory Ping.fromJson(Map<String, dynamic> json) =>
    _$PingFromJson(json);

  Map<String, dynamic> toJson() => _$PingToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Application-level heartbeat and connection check response.
@JsonSerializable(explicitToJson: true)
class Pong{
  const Pong();

  factory Pong.fromJson(Map<String, dynamic> json) =>
    _$PongFromJson(json);

  Map<String, dynamic> toJson() => _$PongToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Incoming information about a party.
@JsonSerializable(explicitToJson: true)
class Party{
  const Party({
    required this.partyId,
    required this.open,
    required this.hidden,
    required this.maxSize,
    required this.self,
    required this.leader,
    required this.label,
    required this.presences,
  });

  /// Unique party identifier.
  @JsonKey(name:'party_id', defaultValue: '', toJson: _emptyStringToNull)
  final String partyId;

  /// Open flag.
  @JsonKey(name:'open', defaultValue: false)
  final bool open;

  /// Hidden flag.
  @JsonKey(name:'hidden', defaultValue: false)
  final bool hidden;

  /// Maximum number of party members.
  @JsonKey(name:'max_size', defaultValue: 0)
  final int maxSize;

  /// Self.
  @JsonKey(name:'self')
  final UserPresence? self;

  /// Leader.
  @JsonKey(name:'leader')
  final UserPresence? leader;

  /// Label for party listing.
  @JsonKey(name:'label', defaultValue: '', toJson: _emptyStringToNull)
  final String label;

  /// All current party members.
  @JsonKey(name:'presences', defaultValue: [])
  final List<UserPresence> presences;

  factory Party.fromJson(Map<String, dynamic> json) =>
    _$PartyFromJson(json);

  Map<String, dynamic> toJson() => _$PartyToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Create a party.
@JsonSerializable(explicitToJson: true)
class PartyCreate{
  const PartyCreate({
    required this.open,
    required this.maxSize,
    required this.label,
    required this.hidden,
  });

  /// Whether or not the party will require join requests to be approved by the party leader.
  @JsonKey(name:'open', defaultValue: false)
  final bool open;

  /// Maximum number of party members.
  @JsonKey(name:'max_size', defaultValue: 0)
  final int maxSize;

  /// Label
  @JsonKey(name:'label', defaultValue: '', toJson: _emptyStringToNull)
  final String label;

  /// Whether the party is visible in party listings.
  @JsonKey(name:'hidden', defaultValue: false)
  final bool hidden;

  factory PartyCreate.fromJson(Map<String, dynamic> json) =>
    _$PartyCreateFromJson(json);

  Map<String, dynamic> toJson() => _$PartyCreateToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Join a party, or request to join if the party is not open.
@JsonSerializable(explicitToJson: true)
class PartyJoin{
  const PartyJoin({
    required this.partyId,
  });

  /// Party ID to join.
  @JsonKey(name:'party_id', defaultValue: '', toJson: _emptyStringToNull)
  final String partyId;

  factory PartyJoin.fromJson(Map<String, dynamic> json) =>
    _$PartyJoinFromJson(json);

  Map<String, dynamic> toJson() => _$PartyJoinToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Leave a party.
@JsonSerializable(explicitToJson: true)
class PartyLeave{
  const PartyLeave({
    required this.partyId,
  });

  /// Party ID to leave.
  @JsonKey(name:'party_id', defaultValue: '', toJson: _emptyStringToNull)
  final String partyId;

  factory PartyLeave.fromJson(Map<String, dynamic> json) =>
    _$PartyLeaveFromJson(json);

  Map<String, dynamic> toJson() => _$PartyLeaveToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Promote a new party leader.
@JsonSerializable(explicitToJson: true)
class PartyPromote{
  const PartyPromote({
    required this.partyId,
    required this.presence,
  });

  /// Party ID to promote a new leader for.
  @JsonKey(name:'party_id', defaultValue: '', toJson: _emptyStringToNull)
  final String partyId;

  /// The presence of an existing party member to promote as the new leader.
  @JsonKey(name:'presence')
  final UserPresence? presence;

  factory PartyPromote.fromJson(Map<String, dynamic> json) =>
    _$PartyPromoteFromJson(json);

  Map<String, dynamic> toJson() => _$PartyPromoteToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Announcement of a new party leader.
@JsonSerializable(explicitToJson: true)
class PartyLeader{
  const PartyLeader({
    required this.partyId,
    required this.presence,
  });

  /// Party ID to announce the new leader for.
  @JsonKey(name:'party_id', defaultValue: '', toJson: _emptyStringToNull)
  final String partyId;

  /// The presence of the new party leader.
  @JsonKey(name:'presence')
  final UserPresence? presence;

  factory PartyLeader.fromJson(Map<String, dynamic> json) =>
    _$PartyLeaderFromJson(json);

  Map<String, dynamic> toJson() => _$PartyLeaderToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Accept a request to join.
@JsonSerializable(explicitToJson: true)
class PartyAccept{
  const PartyAccept({
    required this.partyId,
    required this.presence,
  });

  /// Party ID to accept a join request for.
  @JsonKey(name:'party_id', defaultValue: '', toJson: _emptyStringToNull)
  final String partyId;

  /// The presence to accept as a party member.
  @JsonKey(name:'presence')
  final UserPresence? presence;

  factory PartyAccept.fromJson(Map<String, dynamic> json) =>
    _$PartyAcceptFromJson(json);

  Map<String, dynamic> toJson() => _$PartyAcceptToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Kick a party member, or decline a request to join.
@JsonSerializable(explicitToJson: true)
class PartyRemove{
  const PartyRemove({
    required this.partyId,
    required this.presence,
  });

  /// Party ID to remove/reject from.
  @JsonKey(name:'party_id', defaultValue: '', toJson: _emptyStringToNull)
  final String partyId;

  /// The presence to remove or reject.
  @JsonKey(name:'presence')
  final UserPresence? presence;

  factory PartyRemove.fromJson(Map<String, dynamic> json) =>
    _$PartyRemoveFromJson(json);

  Map<String, dynamic> toJson() => _$PartyRemoveToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// End a party, kicking all party members and closing it.
@JsonSerializable(explicitToJson: true)
class PartyClose{
  const PartyClose({
    required this.partyId,
  });

  /// Party ID to close.
  @JsonKey(name:'party_id', defaultValue: '', toJson: _emptyStringToNull)
  final String partyId;

  factory PartyClose.fromJson(Map<String, dynamic> json) =>
    _$PartyCloseFromJson(json);

  Map<String, dynamic> toJson() => _$PartyCloseToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Request a list of pending join requests for a party.
@JsonSerializable(explicitToJson: true)
class PartyJoinRequestList{
  const PartyJoinRequestList({
    required this.partyId,
  });

  /// Party ID to get a list of join requests for.
  @JsonKey(name:'party_id', defaultValue: '', toJson: _emptyStringToNull)
  final String partyId;

  factory PartyJoinRequestList.fromJson(Map<String, dynamic> json) =>
    _$PartyJoinRequestListFromJson(json);

  Map<String, dynamic> toJson() => _$PartyJoinRequestListToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Incoming notification for one or more new presences attempting to join the party.
@JsonSerializable(explicitToJson: true)
class PartyJoinRequest{
  const PartyJoinRequest({
    required this.partyId,
    required this.presences,
  });

  /// Party ID these presences are attempting to join.
  @JsonKey(name:'party_id', defaultValue: '', toJson: _emptyStringToNull)
  final String partyId;

  /// Presences attempting to join.
  @JsonKey(name:'presences', defaultValue: [])
  final List<UserPresence> presences;

  factory PartyJoinRequest.fromJson(Map<String, dynamic> json) =>
    _$PartyJoinRequestFromJson(json);

  Map<String, dynamic> toJson() => _$PartyJoinRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Begin matchmaking as a party.
@JsonSerializable(explicitToJson: true)
class PartyMatchmakerAdd{
  const PartyMatchmakerAdd({
    required this.partyId,
    required this.minCount,
    required this.maxCount,
    required this.query,
    this.countMultiple,
    required this.stringProperties,
    required this.numericProperties,
  });

  /// Party ID.
  @JsonKey(name:'party_id', defaultValue: '', toJson: _emptyStringToNull)
  final String partyId;

  /// Minimum total user count to match together.
  @JsonKey(name:'min_count', defaultValue: 0)
  final int minCount;

  /// Maximum total user count to match together.
  @JsonKey(name:'max_count', defaultValue: 0)
  final int maxCount;

  /// Filter query used to identify suitable users.
  @JsonKey(name:'query', defaultValue: '', toJson: _emptyStringToNull)
  final String query;

  /// Optional multiple of the count that must be satisfied.
  @JsonKey(name:'count_multiple')
  final int? countMultiple;

  /// String properties.
  @JsonKey(name:'string_properties', defaultValue: {})
  final Map<String, String> stringProperties;

  /// Numeric properties.
  @JsonKey(name:'numeric_properties', defaultValue: {})
  final Map<String, double> numericProperties;

  factory PartyMatchmakerAdd.fromJson(Map<String, dynamic> json) =>
    _$PartyMatchmakerAddFromJson(json);

  Map<String, dynamic> toJson() => _$PartyMatchmakerAddToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Cancel a party matchmaking process using a ticket.
@JsonSerializable(explicitToJson: true)
class PartyMatchmakerRemove{
  const PartyMatchmakerRemove({
    required this.partyId,
    required this.ticket,
  });

  /// Party ID.
  @JsonKey(name:'party_id', defaultValue: '', toJson: _emptyStringToNull)
  final String partyId;

  /// The ticket to cancel.
  @JsonKey(name:'ticket', defaultValue: '', toJson: _emptyStringToNull)
  final String ticket;

  factory PartyMatchmakerRemove.fromJson(Map<String, dynamic> json) =>
    _$PartyMatchmakerRemoveFromJson(json);

  Map<String, dynamic> toJson() => _$PartyMatchmakerRemoveToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// A response from starting a new party matchmaking process.
@JsonSerializable(explicitToJson: true)
class PartyMatchmakerTicket{
  const PartyMatchmakerTicket({
    required this.partyId,
    required this.ticket,
  });

  /// Party ID.
  @JsonKey(name:'party_id', defaultValue: '', toJson: _emptyStringToNull)
  final String partyId;

  /// The ticket that can be used to cancel matchmaking.
  @JsonKey(name:'ticket', defaultValue: '', toJson: _emptyStringToNull)
  final String ticket;

  factory PartyMatchmakerTicket.fromJson(Map<String, dynamic> json) =>
    _$PartyMatchmakerTicketFromJson(json);

  Map<String, dynamic> toJson() => _$PartyMatchmakerTicketToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Incoming party data delivered from the server.
@JsonSerializable(explicitToJson: true)
class PartyData{
  const PartyData({
    required this.partyId,
    required this.presence,
    required this.opCode,
    required this.data,
  });

  /// The party ID.
  @JsonKey(name:'party_id', defaultValue: '', toJson: _emptyStringToNull)
  final String partyId;

  /// A reference to the user presence that sent this data, if any.
  @JsonKey(name:'presence')
  final UserPresence? presence;

  /// Op code value.
  @JsonKey(name:'op_code', defaultValue: '0')
  final String opCode;

  /// Data payload, if any.
  @JsonKey(name:'data', fromJson: _bytesFromJson, toJson: base64Encode)
  final Uint8List data;

  factory PartyData.fromJson(Map<String, dynamic> json) =>
    _$PartyDataFromJson(json);

  Map<String, dynamic> toJson() => _$PartyDataToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Send data to a party.
@JsonSerializable(explicitToJson: true)
class PartyDataSend{
  const PartyDataSend({
    required this.partyId,
    required this.opCode,
    required this.data,
  });

  /// Party ID to send to.
  @JsonKey(name:'party_id', defaultValue: '', toJson: _emptyStringToNull)
  final String partyId;

  /// Op code value.
  @JsonKey(name:'op_code', defaultValue: '0')
  final String opCode;

  /// Data payload, if any.
  @JsonKey(name:'data', fromJson: _bytesFromJson, toJson: base64Encode)
  final Uint8List data;

  factory PartyDataSend.fromJson(Map<String, dynamic> json) =>
    _$PartyDataSendFromJson(json);

  Map<String, dynamic> toJson() => _$PartyDataSendToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Presence update for a particular party.
@JsonSerializable(explicitToJson: true)
class PartyPresenceEvent{
  const PartyPresenceEvent({
    required this.partyId,
    required this.joins,
    required this.leaves,
  });

  /// The party ID.
  @JsonKey(name:'party_id', defaultValue: '', toJson: _emptyStringToNull)
  final String partyId;

  /// User presences that have just joined the party.
  @JsonKey(name:'joins', defaultValue: [])
  final List<UserPresence> joins;

  /// User presences that have just left the party.
  @JsonKey(name:'leaves', defaultValue: [])
  final List<UserPresence> leaves;

  factory PartyPresenceEvent.fromJson(Map<String, dynamic> json) =>
    _$PartyPresenceEventFromJson(json);

  Map<String, dynamic> toJson() => _$PartyPresenceEventToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Update a party label.
@JsonSerializable(explicitToJson: true)
class PartyUpdate{
  const PartyUpdate({
    required this.partyId,
    required this.label,
    required this.open,
    required this.hidden,
  });

  /// Party ID.
  @JsonKey(name:'party_id', defaultValue: '', toJson: _emptyStringToNull)
  final String partyId;

  /// Label to set.
  @JsonKey(name:'label', defaultValue: '', toJson: _emptyStringToNull)
  final String label;

  /// Change the party to open or closed.
  @JsonKey(name:'open', defaultValue: false)
  final bool open;

  /// Whether the party is visible in party listings.
  @JsonKey(name:'hidden', defaultValue: false)
  final bool hidden;

  factory PartyUpdate.fromJson(Map<String, dynamic> json) =>
    _$PartyUpdateFromJson(json);

  Map<String, dynamic> toJson() => _$PartyUpdateToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// An envelope for a realtime message.
@JsonSerializable(explicitToJson: true)
class Envelope{
  const Envelope({
    required this.cid,
    this.channel,
    this.channelJoin,
    this.channelLeave,
    this.channelMessage,
    this.channelMessageAck,
    this.channelMessageSend,
    this.channelMessageUpdate,
    this.channelMessageRemove,
    this.channelPresenceEvent,
    this.error,
    this.match,
    this.matchCreate,
    this.matchData,
    this.matchDataSend,
    this.matchJoin,
    this.matchLeave,
    this.matchPresenceEvent,
    this.matchmakerAdd,
    this.matchmakerMatched,
    this.matchmakerRemove,
    this.matchmakerTicket,
    this.notifications,
    this.rpc,
    this.status,
    this.statusFollow,
    this.statusPresenceEvent,
    this.statusUnfollow,
    this.statusUpdate,
    this.streamData,
    this.streamPresenceEvent,
    this.ping,
    this.pong,
    this.party,
    this.partyCreate,
    this.partyJoin,
    this.partyLeave,
    this.partyPromote,
    this.partyLeader,
    this.partyAccept,
    this.partyRemove,
    this.partyClose,
    this.partyJoinRequestList,
    this.partyJoinRequest,
    this.partyMatchmakerAdd,
    this.partyMatchmakerRemove,
    this.partyMatchmakerTicket,
    this.partyData,
    this.partyDataSend,
    this.partyPresenceEvent,
    this.partyUpdate,
  });

  @JsonKey(name:'cid', defaultValue: '', toJson: _emptyStringToNull)
  final String cid;

  /// A response from a channel join operation.
  @JsonKey(name:'channel', includeIfNull: false)
  final Channel? channel;

  /// Join a realtime chat channel.
  @JsonKey(name:'channel_join', includeIfNull: false)
  final ChannelJoin? channelJoin;

  /// Leave a realtime chat channel.
  @JsonKey(name:'channel_leave', includeIfNull: false)
  final ChannelLeave? channelLeave;

  /// An incoming message on a realtime chat channel.
  @JsonKey(name:'channel_message', includeIfNull: false)
  final ChannelMessage? channelMessage;

  /// An acknowledgement received in response to sending a message on a chat channel.
  @JsonKey(name:'channel_message_ack', includeIfNull: false)
  final ChannelMessageAck? channelMessageAck;

  /// Send a message to a realtime chat channel.
  @JsonKey(name:'channel_message_send', includeIfNull: false)
  final ChannelMessageSend? channelMessageSend;

  /// Update a message previously sent to a realtime chat channel.
  @JsonKey(name:'channel_message_update', includeIfNull: false)
  final ChannelMessageUpdate? channelMessageUpdate;

  /// Remove a message previously sent to a realtime chat channel.
  @JsonKey(name:'channel_message_remove', includeIfNull: false)
  final ChannelMessageRemove? channelMessageRemove;

  /// Presence update for a particular realtime chat channel.
  @JsonKey(name:'channel_presence_event', includeIfNull: false)
  final ChannelPresenceEvent? channelPresenceEvent;

  /// Describes an error which occurred on the server.
  @JsonKey(name:'error', includeIfNull: false)
  final Error? error;

  /// Incoming information about a realtime match.
  @JsonKey(name:'match', includeIfNull: false)
  final Match? match;

  /// A client to server request to create a realtime match.
  @JsonKey(name:'match_create', includeIfNull: false)
  final MatchCreate? matchCreate;

  /// Incoming realtime match data delivered from the server.
  @JsonKey(name:'match_data', includeIfNull: false)
  final MatchData? matchData;

  /// A client to server request to send data to a realtime match.
  @JsonKey(name:'match_data_send', includeIfNull: false)
  final MatchDataSend? matchDataSend;

  /// A client to server request to join a realtime match.
  @JsonKey(name:'match_join', includeIfNull: false)
  final MatchJoin? matchJoin;

  /// A client to server request to leave a realtime match.
  @JsonKey(name:'match_leave', includeIfNull: false)
  final MatchLeave? matchLeave;

  /// Presence update for a particular realtime match.
  @JsonKey(name:'match_presence_event', includeIfNull: false)
  final MatchPresenceEvent? matchPresenceEvent;

  /// Submit a new matchmaking process request.
  @JsonKey(name:'matchmaker_add', includeIfNull: false)
  final MatchmakerAdd? matchmakerAdd;

  /// A successful matchmaking result.
  @JsonKey(name:'matchmaker_matched', includeIfNull: false)
  final MatchmakerMatched? matchmakerMatched;

  /// Cancel a matchmaking process using a ticket.
  @JsonKey(name:'matchmaker_remove', includeIfNull: false)
  final MatchmakerRemove? matchmakerRemove;

  /// A response from starting a new matchmaking process.
  @JsonKey(name:'matchmaker_ticket', includeIfNull: false)
  final MatchmakerTicket? matchmakerTicket;

  /// Notifications send by the server.
  @JsonKey(name:'notifications', includeIfNull: false)
  final Notifications? notifications;

  /// RPC call or response.
  @JsonKey(name:'rpc', includeIfNull: false)
  final Rpc? rpc;

  /// An incoming status snapshot for some set of users.
  @JsonKey(name:'status', includeIfNull: false)
  final Status? status;

  /// Start following some set of users to receive their status updates.
  @JsonKey(name:'status_follow', includeIfNull: false)
  final StatusFollow? statusFollow;

  /// An incoming status update.
  @JsonKey(name:'status_presence_event', includeIfNull: false)
  final StatusPresenceEvent? statusPresenceEvent;

  /// Stop following some set of users to no longer receive their status updates.
  @JsonKey(name:'status_unfollow', includeIfNull: false)
  final StatusUnfollow? statusUnfollow;

  /// Set the user's own status.
  @JsonKey(name:'status_update', includeIfNull: false)
  final StatusUpdate? statusUpdate;

  /// A data message delivered over a stream.
  @JsonKey(name:'stream_data', includeIfNull: false)
  final StreamData? streamData;

  /// Presence update for a particular stream.
  @JsonKey(name:'stream_presence_event', includeIfNull: false)
  final StreamPresenceEvent? streamPresenceEvent;

  /// Application-level heartbeat and connection check.
  @JsonKey(name:'ping', includeIfNull: false)
  final Ping? ping;

  /// Application-level heartbeat and connection check response.
  @JsonKey(name:'pong', includeIfNull: false)
  final Pong? pong;

  /// Incoming information about a party.
  @JsonKey(name:'party', includeIfNull: false)
  final Party? party;

  /// Create a party.
  @JsonKey(name:'party_create', includeIfNull: false)
  final PartyCreate? partyCreate;

  /// Join a party, or request to join if the party is not open.
  @JsonKey(name:'party_join', includeIfNull: false)
  final PartyJoin? partyJoin;

  /// Leave a party.
  @JsonKey(name:'party_leave', includeIfNull: false)
  final PartyLeave? partyLeave;

  /// Promote a new party leader.
  @JsonKey(name:'party_promote', includeIfNull: false)
  final PartyPromote? partyPromote;

  /// Announcement of a new party leader.
  @JsonKey(name:'party_leader', includeIfNull: false)
  final PartyLeader? partyLeader;

  /// Accept a request to join.
  @JsonKey(name:'party_accept', includeIfNull: false)
  final PartyAccept? partyAccept;

  /// Kick a party member, or decline a request to join.
  @JsonKey(name:'party_remove', includeIfNull: false)
  final PartyRemove? partyRemove;

  /// End a party, kicking all party members and closing it.
  @JsonKey(name:'party_close', includeIfNull: false)
  final PartyClose? partyClose;

  /// Request a list of pending join requests for a party.
  @JsonKey(name:'party_join_request_list', includeIfNull: false)
  final PartyJoinRequestList? partyJoinRequestList;

  /// Incoming notification for one or more new presences attempting to join the party.
  @JsonKey(name:'party_join_request', includeIfNull: false)
  final PartyJoinRequest? partyJoinRequest;

  /// Begin matchmaking as a party.
  @JsonKey(name:'party_matchmaker_add', includeIfNull: false)
  final PartyMatchmakerAdd? partyMatchmakerAdd;

  /// Cancel a party matchmaking process using a ticket.
  @JsonKey(name:'party_matchmaker_remove', includeIfNull: false)
  final PartyMatchmakerRemove? partyMatchmakerRemove;

  /// A response from starting a new party matchmaking process.
  @JsonKey(name:'party_matchmaker_ticket', includeIfNull: false)
  final PartyMatchmakerTicket? partyMatchmakerTicket;

  /// Incoming party data delivered from the server.
  @JsonKey(name:'party_data', includeIfNull: false)
  final PartyData? partyData;

  /// A client to server request to send data to a party.
  @JsonKey(name:'party_data_send', includeIfNull: false)
  final PartyDataSend? partyDataSend;

  /// Presence update for a particular party.
  @JsonKey(name:'party_presence_event', includeIfNull: false)
  final PartyPresenceEvent? partyPresenceEvent;

  /// Update Party label and whether it's open or closed.
  @JsonKey(name:'party_update', includeIfNull: false)
  final PartyUpdate? partyUpdate;

  factory Envelope.fromJson(Map<String, dynamic> json) =>
    _$EnvelopeFromJson(json);

  Map<String, dynamic> toJson() => _$EnvelopeToJson(this);

  @override
  String toString() => jsonEncode(this);
}
