// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'nakama_realtime.gen.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserPresence _$UserPresenceFromJson(Map<String, dynamic> json) => UserPresence(
  userId: json['user_id'] as String? ?? '',
  sessionId: json['session_id'] as String? ?? '',
  username: json['username'] as String? ?? '',
  persistence: json['persistence'] as bool? ?? false,
  status: json['status'] as String?,
);

Map<String, dynamic> _$UserPresenceToJson(UserPresence instance) =>
    <String, dynamic>{
      'user_id': _emptyStringToNull(instance.userId),
      'session_id': _emptyStringToNull(instance.sessionId),
      'username': _emptyStringToNull(instance.username),
      'persistence': instance.persistence,
      'status': instance.status,
    };

Channel _$ChannelFromJson(Map<String, dynamic> json) => Channel(
  id: json['id'] as String? ?? '',
  self: json['self'] == null
      ? null
      : UserPresence.fromJson(json['self'] as Map<String, dynamic>),
  roomName: json['room_name'] as String? ?? '',
  groupId: json['group_id'] as String? ?? '',
  userIdOne: json['user_id_one'] as String? ?? '',
  userIdTwo: json['user_id_two'] as String? ?? '',
  presences:
      (json['presences'] as List<dynamic>?)
          ?.map((e) => UserPresence.fromJson(e as Map<String, dynamic>))
          .toList() ??
      [],
);

Map<String, dynamic> _$ChannelToJson(Channel instance) => <String, dynamic>{
  'id': _emptyStringToNull(instance.id),
  'self': instance.self?.toJson(),
  'room_name': _emptyStringToNull(instance.roomName),
  'group_id': _emptyStringToNull(instance.groupId),
  'user_id_one': _emptyStringToNull(instance.userIdOne),
  'user_id_two': _emptyStringToNull(instance.userIdTwo),
  'presences': instance.presences.map((e) => e.toJson()).toList(),
};

ChannelJoin _$ChannelJoinFromJson(Map<String, dynamic> json) => ChannelJoin(
  target: json['target'] as String? ?? '',
  type: (json['type'] as num?)?.toInt() ?? 0,
  persistence: json['persistence'] as bool?,
  hidden: json['hidden'] as bool?,
);

Map<String, dynamic> _$ChannelJoinToJson(ChannelJoin instance) =>
    <String, dynamic>{
      'target': _emptyStringToNull(instance.target),
      'type': instance.type,
      'persistence': instance.persistence,
      'hidden': instance.hidden,
    };

ChannelLeave _$ChannelLeaveFromJson(Map<String, dynamic> json) =>
    ChannelLeave(channelId: json['channel_id'] as String? ?? '');

Map<String, dynamic> _$ChannelLeaveToJson(ChannelLeave instance) =>
    <String, dynamic>{'channel_id': _emptyStringToNull(instance.channelId)};

ChannelMessageAck _$ChannelMessageAckFromJson(Map<String, dynamic> json) =>
    ChannelMessageAck(
      channelId: json['channel_id'] as String? ?? '',
      messageId: json['message_id'] as String? ?? '',
      code: (json['code'] as num?)?.toInt(),
      username: json['username'] as String? ?? '',
      createTime: json['create_time'] == null
          ? null
          : DateTime.parse(json['create_time'] as String),
      updateTime: json['update_time'] == null
          ? null
          : DateTime.parse(json['update_time'] as String),
      persistent: json['persistent'] as bool?,
      roomName: json['room_name'] as String? ?? '',
      groupId: json['group_id'] as String? ?? '',
      userIdOne: json['user_id_one'] as String? ?? '',
      userIdTwo: json['user_id_two'] as String? ?? '',
    );

Map<String, dynamic> _$ChannelMessageAckToJson(ChannelMessageAck instance) =>
    <String, dynamic>{
      'channel_id': _emptyStringToNull(instance.channelId),
      'message_id': _emptyStringToNull(instance.messageId),
      'code': instance.code,
      'username': _emptyStringToNull(instance.username),
      'create_time': _timestampToJson(instance.createTime),
      'update_time': _timestampToJson(instance.updateTime),
      'persistent': instance.persistent,
      'room_name': _emptyStringToNull(instance.roomName),
      'group_id': _emptyStringToNull(instance.groupId),
      'user_id_one': _emptyStringToNull(instance.userIdOne),
      'user_id_two': _emptyStringToNull(instance.userIdTwo),
    };

ChannelMessageSend _$ChannelMessageSendFromJson(Map<String, dynamic> json) =>
    ChannelMessageSend(
      channelId: json['channel_id'] as String? ?? '',
      content: json['content'] as String? ?? '',
    );

Map<String, dynamic> _$ChannelMessageSendToJson(ChannelMessageSend instance) =>
    <String, dynamic>{
      'channel_id': _emptyStringToNull(instance.channelId),
      'content': _emptyStringToNull(instance.content),
    };

ChannelMessageUpdate _$ChannelMessageUpdateFromJson(
  Map<String, dynamic> json,
) => ChannelMessageUpdate(
  channelId: json['channel_id'] as String? ?? '',
  messageId: json['message_id'] as String? ?? '',
  content: json['content'] as String? ?? '',
);

Map<String, dynamic> _$ChannelMessageUpdateToJson(
  ChannelMessageUpdate instance,
) => <String, dynamic>{
  'channel_id': _emptyStringToNull(instance.channelId),
  'message_id': _emptyStringToNull(instance.messageId),
  'content': _emptyStringToNull(instance.content),
};

ChannelMessageRemove _$ChannelMessageRemoveFromJson(
  Map<String, dynamic> json,
) => ChannelMessageRemove(
  channelId: json['channel_id'] as String? ?? '',
  messageId: json['message_id'] as String? ?? '',
);

Map<String, dynamic> _$ChannelMessageRemoveToJson(
  ChannelMessageRemove instance,
) => <String, dynamic>{
  'channel_id': _emptyStringToNull(instance.channelId),
  'message_id': _emptyStringToNull(instance.messageId),
};

ChannelPresenceEvent _$ChannelPresenceEventFromJson(
  Map<String, dynamic> json,
) => ChannelPresenceEvent(
  channelId: json['channel_id'] as String? ?? '',
  roomName: json['room_name'] as String? ?? '',
  groupId: json['group_id'] as String? ?? '',
  userIdOne: json['user_id_one'] as String? ?? '',
  userIdTwo: json['user_id_two'] as String? ?? '',
  joins:
      (json['joins'] as List<dynamic>?)
          ?.map((e) => UserPresence.fromJson(e as Map<String, dynamic>))
          .toList() ??
      [],
  leaves:
      (json['leaves'] as List<dynamic>?)
          ?.map((e) => UserPresence.fromJson(e as Map<String, dynamic>))
          .toList() ??
      [],
);

Map<String, dynamic> _$ChannelPresenceEventToJson(
  ChannelPresenceEvent instance,
) => <String, dynamic>{
  'channel_id': _emptyStringToNull(instance.channelId),
  'room_name': _emptyStringToNull(instance.roomName),
  'group_id': _emptyStringToNull(instance.groupId),
  'user_id_one': _emptyStringToNull(instance.userIdOne),
  'user_id_two': _emptyStringToNull(instance.userIdTwo),
  'joins': instance.joins.map((e) => e.toJson()).toList(),
  'leaves': instance.leaves.map((e) => e.toJson()).toList(),
};

Error _$ErrorFromJson(Map<String, dynamic> json) => Error(
  code: (json['code'] as num?)?.toInt() ?? 0,
  message: json['message'] as String? ?? '',
  context:
      (json['context'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, e as String),
      ) ??
      {},
);

Map<String, dynamic> _$ErrorToJson(Error instance) => <String, dynamic>{
  'code': instance.code,
  'message': _emptyStringToNull(instance.message),
  'context': instance.context,
};

Match _$MatchFromJson(Map<String, dynamic> json) => Match(
  matchId: json['match_id'] as String? ?? '',
  authoritative: json['authoritative'] as bool? ?? false,
  label: json['label'] as String?,
  size: (json['size'] as num?)?.toInt() ?? 0,
  self: json['self'] == null
      ? null
      : UserPresence.fromJson(json['self'] as Map<String, dynamic>),
  presences:
      (json['presences'] as List<dynamic>?)
          ?.map((e) => UserPresence.fromJson(e as Map<String, dynamic>))
          .toList() ??
      [],
);

Map<String, dynamic> _$MatchToJson(Match instance) => <String, dynamic>{
  'match_id': _emptyStringToNull(instance.matchId),
  'authoritative': instance.authoritative,
  'label': instance.label,
  'size': instance.size,
  'self': instance.self?.toJson(),
  'presences': instance.presences.map((e) => e.toJson()).toList(),
};

MatchCreate _$MatchCreateFromJson(Map<String, dynamic> json) =>
    MatchCreate(name: json['name'] as String?);

Map<String, dynamic> _$MatchCreateToJson(MatchCreate instance) =>
    <String, dynamic>{'name': instance.name};

MatchData _$MatchDataFromJson(Map<String, dynamic> json) => MatchData(
  matchId: json['match_id'] as String? ?? '',
  presence: json['presence'] == null
      ? null
      : UserPresence.fromJson(json['presence'] as Map<String, dynamic>),
  opCode: json['op_code'] as String? ?? '0',
  data: _bytesFromJson(json['data'] as String?),
  reliable: json['reliable'] as bool? ?? false,
);

Map<String, dynamic> _$MatchDataToJson(MatchData instance) => <String, dynamic>{
  'match_id': _emptyStringToNull(instance.matchId),
  'presence': instance.presence?.toJson(),
  'op_code': instance.opCode,
  'data': base64Encode(instance.data),
  'reliable': instance.reliable,
};

MatchDataSend _$MatchDataSendFromJson(Map<String, dynamic> json) =>
    MatchDataSend(
      matchId: json['match_id'] as String? ?? '',
      opCode: json['op_code'] as String? ?? '0',
      data: _bytesFromJson(json['data'] as String?),
      reliable: json['reliable'] as bool? ?? false,
      presences:
          (json['presences'] as List<dynamic>?)
              ?.map((e) => UserPresence.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );

Map<String, dynamic> _$MatchDataSendToJson(MatchDataSend instance) =>
    <String, dynamic>{
      'match_id': _emptyStringToNull(instance.matchId),
      'op_code': instance.opCode,
      'data': base64Encode(instance.data),
      'reliable': instance.reliable,
      'presences': instance.presences.map((e) => e.toJson()).toList(),
    };

MatchJoin _$MatchJoinFromJson(Map<String, dynamic> json) => MatchJoin(
  metadata:
      (json['metadata'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, e as String),
      ) ??
      {},
  matchId: json['match_id'] as String?,
  token: json['token'] as String?,
);

Map<String, dynamic> _$MatchJoinToJson(MatchJoin instance) => <String, dynamic>{
  'metadata': instance.metadata,
  'match_id': ?instance.matchId,
  'token': ?instance.token,
};

MatchLeave _$MatchLeaveFromJson(Map<String, dynamic> json) =>
    MatchLeave(matchId: json['match_id'] as String? ?? '');

Map<String, dynamic> _$MatchLeaveToJson(MatchLeave instance) =>
    <String, dynamic>{'match_id': _emptyStringToNull(instance.matchId)};

MatchPresenceEvent _$MatchPresenceEventFromJson(Map<String, dynamic> json) =>
    MatchPresenceEvent(
      matchId: json['match_id'] as String? ?? '',
      joins:
          (json['joins'] as List<dynamic>?)
              ?.map((e) => UserPresence.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      leaves:
          (json['leaves'] as List<dynamic>?)
              ?.map((e) => UserPresence.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );

Map<String, dynamic> _$MatchPresenceEventToJson(MatchPresenceEvent instance) =>
    <String, dynamic>{
      'match_id': _emptyStringToNull(instance.matchId),
      'joins': instance.joins.map((e) => e.toJson()).toList(),
      'leaves': instance.leaves.map((e) => e.toJson()).toList(),
    };

MatchmakerAdd _$MatchmakerAddFromJson(Map<String, dynamic> json) =>
    MatchmakerAdd(
      minCount: (json['min_count'] as num?)?.toInt() ?? 0,
      maxCount: (json['max_count'] as num?)?.toInt() ?? 0,
      query: json['query'] as String? ?? '',
      countMultiple: (json['count_multiple'] as num?)?.toInt(),
      stringProperties:
          (json['string_properties'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, e as String),
          ) ??
          {},
      numericProperties:
          (json['numeric_properties'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, (e as num).toDouble()),
          ) ??
          {},
    );

Map<String, dynamic> _$MatchmakerAddToJson(MatchmakerAdd instance) =>
    <String, dynamic>{
      'min_count': instance.minCount,
      'max_count': instance.maxCount,
      'query': _emptyStringToNull(instance.query),
      'count_multiple': instance.countMultiple,
      'string_properties': instance.stringProperties,
      'numeric_properties': instance.numericProperties,
    };

MatchmakerMatchedMatchmakerUser _$MatchmakerMatchedMatchmakerUserFromJson(
  Map<String, dynamic> json,
) => MatchmakerMatchedMatchmakerUser(
  presence: json['presence'] == null
      ? null
      : UserPresence.fromJson(json['presence'] as Map<String, dynamic>),
  partyId: json['party_id'] as String? ?? '',
  stringProperties:
      (json['string_properties'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, e as String),
      ) ??
      {},
  numericProperties:
      (json['numeric_properties'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, (e as num).toDouble()),
      ) ??
      {},
);

Map<String, dynamic> _$MatchmakerMatchedMatchmakerUserToJson(
  MatchmakerMatchedMatchmakerUser instance,
) => <String, dynamic>{
  'presence': instance.presence?.toJson(),
  'party_id': _emptyStringToNull(instance.partyId),
  'string_properties': instance.stringProperties,
  'numeric_properties': instance.numericProperties,
};

MatchmakerMatched _$MatchmakerMatchedFromJson(Map<String, dynamic> json) =>
    MatchmakerMatched(
      ticket: json['ticket'] as String? ?? '',
      self: json['self'] == null
          ? null
          : MatchmakerMatchedMatchmakerUser.fromJson(
              json['self'] as Map<String, dynamic>,
            ),
      users:
          (json['users'] as List<dynamic>?)
              ?.map(
                (e) => MatchmakerMatchedMatchmakerUser.fromJson(
                  e as Map<String, dynamic>,
                ),
              )
              .toList() ??
          [],
      matchId: json['match_id'] as String?,
      token: json['token'] as String?,
    );

Map<String, dynamic> _$MatchmakerMatchedToJson(MatchmakerMatched instance) =>
    <String, dynamic>{
      'ticket': _emptyStringToNull(instance.ticket),
      'self': instance.self?.toJson(),
      'users': instance.users.map((e) => e.toJson()).toList(),
      'match_id': ?instance.matchId,
      'token': ?instance.token,
    };

MatchmakerRemove _$MatchmakerRemoveFromJson(Map<String, dynamic> json) =>
    MatchmakerRemove(ticket: json['ticket'] as String? ?? '');

Map<String, dynamic> _$MatchmakerRemoveToJson(MatchmakerRemove instance) =>
    <String, dynamic>{'ticket': _emptyStringToNull(instance.ticket)};

MatchmakerTicket _$MatchmakerTicketFromJson(Map<String, dynamic> json) =>
    MatchmakerTicket(ticket: json['ticket'] as String? ?? '');

Map<String, dynamic> _$MatchmakerTicketToJson(MatchmakerTicket instance) =>
    <String, dynamic>{'ticket': _emptyStringToNull(instance.ticket)};

Notifications _$NotificationsFromJson(Map<String, dynamic> json) =>
    Notifications(
      notifications:
          (json['notifications'] as List<dynamic>?)
              ?.map((e) => Notification.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );

Map<String, dynamic> _$NotificationsToJson(Notifications instance) =>
    <String, dynamic>{
      'notifications': instance.notifications.map((e) => e.toJson()).toList(),
    };

Status _$StatusFromJson(Map<String, dynamic> json) => Status(
  presences:
      (json['presences'] as List<dynamic>?)
          ?.map((e) => UserPresence.fromJson(e as Map<String, dynamic>))
          .toList() ??
      [],
);

Map<String, dynamic> _$StatusToJson(Status instance) => <String, dynamic>{
  'presences': instance.presences.map((e) => e.toJson()).toList(),
};

StatusFollow _$StatusFollowFromJson(Map<String, dynamic> json) => StatusFollow(
  userIds:
      (json['user_ids'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      [],
  usernames:
      (json['usernames'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      [],
);

Map<String, dynamic> _$StatusFollowToJson(StatusFollow instance) =>
    <String, dynamic>{
      'user_ids': instance.userIds,
      'usernames': instance.usernames,
    };

StatusPresenceEvent _$StatusPresenceEventFromJson(Map<String, dynamic> json) =>
    StatusPresenceEvent(
      joins:
          (json['joins'] as List<dynamic>?)
              ?.map((e) => UserPresence.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      leaves:
          (json['leaves'] as List<dynamic>?)
              ?.map((e) => UserPresence.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );

Map<String, dynamic> _$StatusPresenceEventToJson(
  StatusPresenceEvent instance,
) => <String, dynamic>{
  'joins': instance.joins.map((e) => e.toJson()).toList(),
  'leaves': instance.leaves.map((e) => e.toJson()).toList(),
};

StatusUnfollow _$StatusUnfollowFromJson(Map<String, dynamic> json) =>
    StatusUnfollow(
      userIds:
          (json['user_ids'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          [],
    );

Map<String, dynamic> _$StatusUnfollowToJson(StatusUnfollow instance) =>
    <String, dynamic>{'user_ids': instance.userIds};

StatusUpdate _$StatusUpdateFromJson(Map<String, dynamic> json) =>
    StatusUpdate(status: json['status'] as String?);

Map<String, dynamic> _$StatusUpdateToJson(StatusUpdate instance) =>
    <String, dynamic>{'status': instance.status};

Stream _$StreamFromJson(Map<String, dynamic> json) => Stream(
  mode: (json['mode'] as num?)?.toInt() ?? 0,
  subject: json['subject'] as String? ?? '',
  subcontext: json['subcontext'] as String? ?? '',
  label: json['label'] as String? ?? '',
);

Map<String, dynamic> _$StreamToJson(Stream instance) => <String, dynamic>{
  'mode': instance.mode,
  'subject': _emptyStringToNull(instance.subject),
  'subcontext': _emptyStringToNull(instance.subcontext),
  'label': _emptyStringToNull(instance.label),
};

StreamData _$StreamDataFromJson(Map<String, dynamic> json) => StreamData(
  stream: json['stream'] == null
      ? null
      : Stream.fromJson(json['stream'] as Map<String, dynamic>),
  sender: json['sender'] == null
      ? null
      : UserPresence.fromJson(json['sender'] as Map<String, dynamic>),
  data: json['data'] as String? ?? '',
  reliable: json['reliable'] as bool? ?? false,
);

Map<String, dynamic> _$StreamDataToJson(StreamData instance) =>
    <String, dynamic>{
      'stream': instance.stream?.toJson(),
      'sender': instance.sender?.toJson(),
      'data': _emptyStringToNull(instance.data),
      'reliable': instance.reliable,
    };

StreamPresenceEvent _$StreamPresenceEventFromJson(Map<String, dynamic> json) =>
    StreamPresenceEvent(
      stream: json['stream'] == null
          ? null
          : Stream.fromJson(json['stream'] as Map<String, dynamic>),
      joins:
          (json['joins'] as List<dynamic>?)
              ?.map((e) => UserPresence.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      leaves:
          (json['leaves'] as List<dynamic>?)
              ?.map((e) => UserPresence.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );

Map<String, dynamic> _$StreamPresenceEventToJson(
  StreamPresenceEvent instance,
) => <String, dynamic>{
  'stream': instance.stream?.toJson(),
  'joins': instance.joins.map((e) => e.toJson()).toList(),
  'leaves': instance.leaves.map((e) => e.toJson()).toList(),
};

Ping _$PingFromJson(Map<String, dynamic> json) => Ping();

Map<String, dynamic> _$PingToJson(Ping instance) => <String, dynamic>{};

Pong _$PongFromJson(Map<String, dynamic> json) => Pong();

Map<String, dynamic> _$PongToJson(Pong instance) => <String, dynamic>{};

Party _$PartyFromJson(Map<String, dynamic> json) => Party(
  partyId: json['party_id'] as String? ?? '',
  open: json['open'] as bool? ?? false,
  hidden: json['hidden'] as bool? ?? false,
  maxSize: (json['max_size'] as num?)?.toInt() ?? 0,
  self: json['self'] == null
      ? null
      : UserPresence.fromJson(json['self'] as Map<String, dynamic>),
  leader: json['leader'] == null
      ? null
      : UserPresence.fromJson(json['leader'] as Map<String, dynamic>),
  label: json['label'] as String? ?? '',
  presences:
      (json['presences'] as List<dynamic>?)
          ?.map((e) => UserPresence.fromJson(e as Map<String, dynamic>))
          .toList() ??
      [],
);

Map<String, dynamic> _$PartyToJson(Party instance) => <String, dynamic>{
  'party_id': _emptyStringToNull(instance.partyId),
  'open': instance.open,
  'hidden': instance.hidden,
  'max_size': instance.maxSize,
  'self': instance.self?.toJson(),
  'leader': instance.leader?.toJson(),
  'label': _emptyStringToNull(instance.label),
  'presences': instance.presences.map((e) => e.toJson()).toList(),
};

PartyCreate _$PartyCreateFromJson(Map<String, dynamic> json) => PartyCreate(
  open: json['open'] as bool? ?? false,
  maxSize: (json['max_size'] as num?)?.toInt() ?? 0,
  label: json['label'] as String? ?? '',
  hidden: json['hidden'] as bool? ?? false,
);

Map<String, dynamic> _$PartyCreateToJson(PartyCreate instance) =>
    <String, dynamic>{
      'open': instance.open,
      'max_size': instance.maxSize,
      'label': _emptyStringToNull(instance.label),
      'hidden': instance.hidden,
    };

PartyJoin _$PartyJoinFromJson(Map<String, dynamic> json) =>
    PartyJoin(partyId: json['party_id'] as String? ?? '');

Map<String, dynamic> _$PartyJoinToJson(PartyJoin instance) => <String, dynamic>{
  'party_id': _emptyStringToNull(instance.partyId),
};

PartyLeave _$PartyLeaveFromJson(Map<String, dynamic> json) =>
    PartyLeave(partyId: json['party_id'] as String? ?? '');

Map<String, dynamic> _$PartyLeaveToJson(PartyLeave instance) =>
    <String, dynamic>{'party_id': _emptyStringToNull(instance.partyId)};

PartyPromote _$PartyPromoteFromJson(Map<String, dynamic> json) => PartyPromote(
  partyId: json['party_id'] as String? ?? '',
  presence: json['presence'] == null
      ? null
      : UserPresence.fromJson(json['presence'] as Map<String, dynamic>),
);

Map<String, dynamic> _$PartyPromoteToJson(PartyPromote instance) =>
    <String, dynamic>{
      'party_id': _emptyStringToNull(instance.partyId),
      'presence': instance.presence?.toJson(),
    };

PartyLeader _$PartyLeaderFromJson(Map<String, dynamic> json) => PartyLeader(
  partyId: json['party_id'] as String? ?? '',
  presence: json['presence'] == null
      ? null
      : UserPresence.fromJson(json['presence'] as Map<String, dynamic>),
);

Map<String, dynamic> _$PartyLeaderToJson(PartyLeader instance) =>
    <String, dynamic>{
      'party_id': _emptyStringToNull(instance.partyId),
      'presence': instance.presence?.toJson(),
    };

PartyAccept _$PartyAcceptFromJson(Map<String, dynamic> json) => PartyAccept(
  partyId: json['party_id'] as String? ?? '',
  presence: json['presence'] == null
      ? null
      : UserPresence.fromJson(json['presence'] as Map<String, dynamic>),
);

Map<String, dynamic> _$PartyAcceptToJson(PartyAccept instance) =>
    <String, dynamic>{
      'party_id': _emptyStringToNull(instance.partyId),
      'presence': instance.presence?.toJson(),
    };

PartyRemove _$PartyRemoveFromJson(Map<String, dynamic> json) => PartyRemove(
  partyId: json['party_id'] as String? ?? '',
  presence: json['presence'] == null
      ? null
      : UserPresence.fromJson(json['presence'] as Map<String, dynamic>),
);

Map<String, dynamic> _$PartyRemoveToJson(PartyRemove instance) =>
    <String, dynamic>{
      'party_id': _emptyStringToNull(instance.partyId),
      'presence': instance.presence?.toJson(),
    };

PartyClose _$PartyCloseFromJson(Map<String, dynamic> json) =>
    PartyClose(partyId: json['party_id'] as String? ?? '');

Map<String, dynamic> _$PartyCloseToJson(PartyClose instance) =>
    <String, dynamic>{'party_id': _emptyStringToNull(instance.partyId)};

PartyJoinRequestList _$PartyJoinRequestListFromJson(
  Map<String, dynamic> json,
) => PartyJoinRequestList(partyId: json['party_id'] as String? ?? '');

Map<String, dynamic> _$PartyJoinRequestListToJson(
  PartyJoinRequestList instance,
) => <String, dynamic>{'party_id': _emptyStringToNull(instance.partyId)};

PartyJoinRequest _$PartyJoinRequestFromJson(Map<String, dynamic> json) =>
    PartyJoinRequest(
      partyId: json['party_id'] as String? ?? '',
      presences:
          (json['presences'] as List<dynamic>?)
              ?.map((e) => UserPresence.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );

Map<String, dynamic> _$PartyJoinRequestToJson(PartyJoinRequest instance) =>
    <String, dynamic>{
      'party_id': _emptyStringToNull(instance.partyId),
      'presences': instance.presences.map((e) => e.toJson()).toList(),
    };

PartyMatchmakerAdd _$PartyMatchmakerAddFromJson(Map<String, dynamic> json) =>
    PartyMatchmakerAdd(
      partyId: json['party_id'] as String? ?? '',
      minCount: (json['min_count'] as num?)?.toInt() ?? 0,
      maxCount: (json['max_count'] as num?)?.toInt() ?? 0,
      query: json['query'] as String? ?? '',
      countMultiple: (json['count_multiple'] as num?)?.toInt(),
      stringProperties:
          (json['string_properties'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, e as String),
          ) ??
          {},
      numericProperties:
          (json['numeric_properties'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, (e as num).toDouble()),
          ) ??
          {},
    );

Map<String, dynamic> _$PartyMatchmakerAddToJson(PartyMatchmakerAdd instance) =>
    <String, dynamic>{
      'party_id': _emptyStringToNull(instance.partyId),
      'min_count': instance.minCount,
      'max_count': instance.maxCount,
      'query': _emptyStringToNull(instance.query),
      'count_multiple': instance.countMultiple,
      'string_properties': instance.stringProperties,
      'numeric_properties': instance.numericProperties,
    };

PartyMatchmakerRemove _$PartyMatchmakerRemoveFromJson(
  Map<String, dynamic> json,
) => PartyMatchmakerRemove(
  partyId: json['party_id'] as String? ?? '',
  ticket: json['ticket'] as String? ?? '',
);

Map<String, dynamic> _$PartyMatchmakerRemoveToJson(
  PartyMatchmakerRemove instance,
) => <String, dynamic>{
  'party_id': _emptyStringToNull(instance.partyId),
  'ticket': _emptyStringToNull(instance.ticket),
};

PartyMatchmakerTicket _$PartyMatchmakerTicketFromJson(
  Map<String, dynamic> json,
) => PartyMatchmakerTicket(
  partyId: json['party_id'] as String? ?? '',
  ticket: json['ticket'] as String? ?? '',
);

Map<String, dynamic> _$PartyMatchmakerTicketToJson(
  PartyMatchmakerTicket instance,
) => <String, dynamic>{
  'party_id': _emptyStringToNull(instance.partyId),
  'ticket': _emptyStringToNull(instance.ticket),
};

PartyData _$PartyDataFromJson(Map<String, dynamic> json) => PartyData(
  partyId: json['party_id'] as String? ?? '',
  presence: json['presence'] == null
      ? null
      : UserPresence.fromJson(json['presence'] as Map<String, dynamic>),
  opCode: json['op_code'] as String? ?? '0',
  data: _bytesFromJson(json['data'] as String?),
);

Map<String, dynamic> _$PartyDataToJson(PartyData instance) => <String, dynamic>{
  'party_id': _emptyStringToNull(instance.partyId),
  'presence': instance.presence?.toJson(),
  'op_code': instance.opCode,
  'data': base64Encode(instance.data),
};

PartyDataSend _$PartyDataSendFromJson(Map<String, dynamic> json) =>
    PartyDataSend(
      partyId: json['party_id'] as String? ?? '',
      opCode: json['op_code'] as String? ?? '0',
      data: _bytesFromJson(json['data'] as String?),
    );

Map<String, dynamic> _$PartyDataSendToJson(PartyDataSend instance) =>
    <String, dynamic>{
      'party_id': _emptyStringToNull(instance.partyId),
      'op_code': instance.opCode,
      'data': base64Encode(instance.data),
    };

PartyPresenceEvent _$PartyPresenceEventFromJson(Map<String, dynamic> json) =>
    PartyPresenceEvent(
      partyId: json['party_id'] as String? ?? '',
      joins:
          (json['joins'] as List<dynamic>?)
              ?.map((e) => UserPresence.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      leaves:
          (json['leaves'] as List<dynamic>?)
              ?.map((e) => UserPresence.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );

Map<String, dynamic> _$PartyPresenceEventToJson(PartyPresenceEvent instance) =>
    <String, dynamic>{
      'party_id': _emptyStringToNull(instance.partyId),
      'joins': instance.joins.map((e) => e.toJson()).toList(),
      'leaves': instance.leaves.map((e) => e.toJson()).toList(),
    };

PartyUpdate _$PartyUpdateFromJson(Map<String, dynamic> json) => PartyUpdate(
  partyId: json['party_id'] as String? ?? '',
  label: json['label'] as String? ?? '',
  open: json['open'] as bool? ?? false,
  hidden: json['hidden'] as bool? ?? false,
);

Map<String, dynamic> _$PartyUpdateToJson(PartyUpdate instance) =>
    <String, dynamic>{
      'party_id': _emptyStringToNull(instance.partyId),
      'label': _emptyStringToNull(instance.label),
      'open': instance.open,
      'hidden': instance.hidden,
    };

Envelope _$EnvelopeFromJson(Map<String, dynamic> json) => Envelope(
  cid: json['cid'] as String? ?? '',
  channel: json['channel'] == null
      ? null
      : Channel.fromJson(json['channel'] as Map<String, dynamic>),
  channelJoin: json['channel_join'] == null
      ? null
      : ChannelJoin.fromJson(json['channel_join'] as Map<String, dynamic>),
  channelLeave: json['channel_leave'] == null
      ? null
      : ChannelLeave.fromJson(json['channel_leave'] as Map<String, dynamic>),
  channelMessage: json['channel_message'] == null
      ? null
      : ChannelMessage.fromJson(
          json['channel_message'] as Map<String, dynamic>,
        ),
  channelMessageAck: json['channel_message_ack'] == null
      ? null
      : ChannelMessageAck.fromJson(
          json['channel_message_ack'] as Map<String, dynamic>,
        ),
  channelMessageSend: json['channel_message_send'] == null
      ? null
      : ChannelMessageSend.fromJson(
          json['channel_message_send'] as Map<String, dynamic>,
        ),
  channelMessageUpdate: json['channel_message_update'] == null
      ? null
      : ChannelMessageUpdate.fromJson(
          json['channel_message_update'] as Map<String, dynamic>,
        ),
  channelMessageRemove: json['channel_message_remove'] == null
      ? null
      : ChannelMessageRemove.fromJson(
          json['channel_message_remove'] as Map<String, dynamic>,
        ),
  channelPresenceEvent: json['channel_presence_event'] == null
      ? null
      : ChannelPresenceEvent.fromJson(
          json['channel_presence_event'] as Map<String, dynamic>,
        ),
  error: json['error'] == null
      ? null
      : Error.fromJson(json['error'] as Map<String, dynamic>),
  match: json['match'] == null
      ? null
      : Match.fromJson(json['match'] as Map<String, dynamic>),
  matchCreate: json['match_create'] == null
      ? null
      : MatchCreate.fromJson(json['match_create'] as Map<String, dynamic>),
  matchData: json['match_data'] == null
      ? null
      : MatchData.fromJson(json['match_data'] as Map<String, dynamic>),
  matchDataSend: json['match_data_send'] == null
      ? null
      : MatchDataSend.fromJson(json['match_data_send'] as Map<String, dynamic>),
  matchJoin: json['match_join'] == null
      ? null
      : MatchJoin.fromJson(json['match_join'] as Map<String, dynamic>),
  matchLeave: json['match_leave'] == null
      ? null
      : MatchLeave.fromJson(json['match_leave'] as Map<String, dynamic>),
  matchPresenceEvent: json['match_presence_event'] == null
      ? null
      : MatchPresenceEvent.fromJson(
          json['match_presence_event'] as Map<String, dynamic>,
        ),
  matchmakerAdd: json['matchmaker_add'] == null
      ? null
      : MatchmakerAdd.fromJson(json['matchmaker_add'] as Map<String, dynamic>),
  matchmakerMatched: json['matchmaker_matched'] == null
      ? null
      : MatchmakerMatched.fromJson(
          json['matchmaker_matched'] as Map<String, dynamic>,
        ),
  matchmakerRemove: json['matchmaker_remove'] == null
      ? null
      : MatchmakerRemove.fromJson(
          json['matchmaker_remove'] as Map<String, dynamic>,
        ),
  matchmakerTicket: json['matchmaker_ticket'] == null
      ? null
      : MatchmakerTicket.fromJson(
          json['matchmaker_ticket'] as Map<String, dynamic>,
        ),
  notifications: json['notifications'] == null
      ? null
      : Notifications.fromJson(json['notifications'] as Map<String, dynamic>),
  rpc: json['rpc'] == null
      ? null
      : Rpc.fromJson(json['rpc'] as Map<String, dynamic>),
  status: json['status'] == null
      ? null
      : Status.fromJson(json['status'] as Map<String, dynamic>),
  statusFollow: json['status_follow'] == null
      ? null
      : StatusFollow.fromJson(json['status_follow'] as Map<String, dynamic>),
  statusPresenceEvent: json['status_presence_event'] == null
      ? null
      : StatusPresenceEvent.fromJson(
          json['status_presence_event'] as Map<String, dynamic>,
        ),
  statusUnfollow: json['status_unfollow'] == null
      ? null
      : StatusUnfollow.fromJson(
          json['status_unfollow'] as Map<String, dynamic>,
        ),
  statusUpdate: json['status_update'] == null
      ? null
      : StatusUpdate.fromJson(json['status_update'] as Map<String, dynamic>),
  streamData: json['stream_data'] == null
      ? null
      : StreamData.fromJson(json['stream_data'] as Map<String, dynamic>),
  streamPresenceEvent: json['stream_presence_event'] == null
      ? null
      : StreamPresenceEvent.fromJson(
          json['stream_presence_event'] as Map<String, dynamic>,
        ),
  ping: json['ping'] == null
      ? null
      : Ping.fromJson(json['ping'] as Map<String, dynamic>),
  pong: json['pong'] == null
      ? null
      : Pong.fromJson(json['pong'] as Map<String, dynamic>),
  party: json['party'] == null
      ? null
      : Party.fromJson(json['party'] as Map<String, dynamic>),
  partyCreate: json['party_create'] == null
      ? null
      : PartyCreate.fromJson(json['party_create'] as Map<String, dynamic>),
  partyJoin: json['party_join'] == null
      ? null
      : PartyJoin.fromJson(json['party_join'] as Map<String, dynamic>),
  partyLeave: json['party_leave'] == null
      ? null
      : PartyLeave.fromJson(json['party_leave'] as Map<String, dynamic>),
  partyPromote: json['party_promote'] == null
      ? null
      : PartyPromote.fromJson(json['party_promote'] as Map<String, dynamic>),
  partyLeader: json['party_leader'] == null
      ? null
      : PartyLeader.fromJson(json['party_leader'] as Map<String, dynamic>),
  partyAccept: json['party_accept'] == null
      ? null
      : PartyAccept.fromJson(json['party_accept'] as Map<String, dynamic>),
  partyRemove: json['party_remove'] == null
      ? null
      : PartyRemove.fromJson(json['party_remove'] as Map<String, dynamic>),
  partyClose: json['party_close'] == null
      ? null
      : PartyClose.fromJson(json['party_close'] as Map<String, dynamic>),
  partyJoinRequestList: json['party_join_request_list'] == null
      ? null
      : PartyJoinRequestList.fromJson(
          json['party_join_request_list'] as Map<String, dynamic>,
        ),
  partyJoinRequest: json['party_join_request'] == null
      ? null
      : PartyJoinRequest.fromJson(
          json['party_join_request'] as Map<String, dynamic>,
        ),
  partyMatchmakerAdd: json['party_matchmaker_add'] == null
      ? null
      : PartyMatchmakerAdd.fromJson(
          json['party_matchmaker_add'] as Map<String, dynamic>,
        ),
  partyMatchmakerRemove: json['party_matchmaker_remove'] == null
      ? null
      : PartyMatchmakerRemove.fromJson(
          json['party_matchmaker_remove'] as Map<String, dynamic>,
        ),
  partyMatchmakerTicket: json['party_matchmaker_ticket'] == null
      ? null
      : PartyMatchmakerTicket.fromJson(
          json['party_matchmaker_ticket'] as Map<String, dynamic>,
        ),
  partyData: json['party_data'] == null
      ? null
      : PartyData.fromJson(json['party_data'] as Map<String, dynamic>),
  partyDataSend: json['party_data_send'] == null
      ? null
      : PartyDataSend.fromJson(json['party_data_send'] as Map<String, dynamic>),
  partyPresenceEvent: json['party_presence_event'] == null
      ? null
      : PartyPresenceEvent.fromJson(
          json['party_presence_event'] as Map<String, dynamic>,
        ),
  partyUpdate: json['party_update'] == null
      ? null
      : PartyUpdate.fromJson(json['party_update'] as Map<String, dynamic>),
);

Map<String, dynamic> _$EnvelopeToJson(Envelope instance) => <String, dynamic>{
  'cid': _emptyStringToNull(instance.cid),
  'channel': ?instance.channel?.toJson(),
  'channel_join': ?instance.channelJoin?.toJson(),
  'channel_leave': ?instance.channelLeave?.toJson(),
  'channel_message': ?instance.channelMessage?.toJson(),
  'channel_message_ack': ?instance.channelMessageAck?.toJson(),
  'channel_message_send': ?instance.channelMessageSend?.toJson(),
  'channel_message_update': ?instance.channelMessageUpdate?.toJson(),
  'channel_message_remove': ?instance.channelMessageRemove?.toJson(),
  'channel_presence_event': ?instance.channelPresenceEvent?.toJson(),
  'error': ?instance.error?.toJson(),
  'match': ?instance.match?.toJson(),
  'match_create': ?instance.matchCreate?.toJson(),
  'match_data': ?instance.matchData?.toJson(),
  'match_data_send': ?instance.matchDataSend?.toJson(),
  'match_join': ?instance.matchJoin?.toJson(),
  'match_leave': ?instance.matchLeave?.toJson(),
  'match_presence_event': ?instance.matchPresenceEvent?.toJson(),
  'matchmaker_add': ?instance.matchmakerAdd?.toJson(),
  'matchmaker_matched': ?instance.matchmakerMatched?.toJson(),
  'matchmaker_remove': ?instance.matchmakerRemove?.toJson(),
  'matchmaker_ticket': ?instance.matchmakerTicket?.toJson(),
  'notifications': ?instance.notifications?.toJson(),
  'rpc': ?instance.rpc?.toJson(),
  'status': ?instance.status?.toJson(),
  'status_follow': ?instance.statusFollow?.toJson(),
  'status_presence_event': ?instance.statusPresenceEvent?.toJson(),
  'status_unfollow': ?instance.statusUnfollow?.toJson(),
  'status_update': ?instance.statusUpdate?.toJson(),
  'stream_data': ?instance.streamData?.toJson(),
  'stream_presence_event': ?instance.streamPresenceEvent?.toJson(),
  'ping': ?instance.ping?.toJson(),
  'pong': ?instance.pong?.toJson(),
  'party': ?instance.party?.toJson(),
  'party_create': ?instance.partyCreate?.toJson(),
  'party_join': ?instance.partyJoin?.toJson(),
  'party_leave': ?instance.partyLeave?.toJson(),
  'party_promote': ?instance.partyPromote?.toJson(),
  'party_leader': ?instance.partyLeader?.toJson(),
  'party_accept': ?instance.partyAccept?.toJson(),
  'party_remove': ?instance.partyRemove?.toJson(),
  'party_close': ?instance.partyClose?.toJson(),
  'party_join_request_list': ?instance.partyJoinRequestList?.toJson(),
  'party_join_request': ?instance.partyJoinRequest?.toJson(),
  'party_matchmaker_add': ?instance.partyMatchmakerAdd?.toJson(),
  'party_matchmaker_remove': ?instance.partyMatchmakerRemove?.toJson(),
  'party_matchmaker_ticket': ?instance.partyMatchmakerTicket?.toJson(),
  'party_data': ?instance.partyData?.toJson(),
  'party_data_send': ?instance.partyDataSend?.toJson(),
  'party_presence_event': ?instance.partyPresenceEvent?.toJson(),
  'party_update': ?instance.partyUpdate?.toJson(),
};
