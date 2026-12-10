// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'nakama_api.gen.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

User _$UserFromJson(Map<String, dynamic> json) => User(
  id: json['id'] as String? ?? '',
  username: json['username'] as String? ?? '',
  displayName: json['display_name'] as String? ?? '',
  avatarUrl: json['avatar_url'] as String? ?? '',
  langTag: json['lang_tag'] as String? ?? '',
  location: json['location'] as String? ?? '',
  timezone: json['timezone'] as String? ?? '',
  metadata: json['metadata'] as String? ?? '',
  facebookId: json['facebook_id'] as String? ?? '',
  googleId: json['google_id'] as String? ?? '',
  gamecenterId: json['gamecenter_id'] as String? ?? '',
  steamId: json['steam_id'] as String? ?? '',
  online: json['online'] as bool? ?? false,
  edgeCount: (json['edge_count'] as num?)?.toInt() ?? 0,
  createTime: json['create_time'] == null
      ? null
      : DateTime.parse(json['create_time'] as String),
  updateTime: json['update_time'] == null
      ? null
      : DateTime.parse(json['update_time'] as String),
  facebookInstantGameId: json['facebook_instant_game_id'] as String? ?? '',
  appleId: json['apple_id'] as String? ?? '',
);

Map<String, dynamic> _$UserToJson(User instance) => <String, dynamic>{
  'id': _emptyStringToNull(instance.id),
  'username': _emptyStringToNull(instance.username),
  'display_name': _emptyStringToNull(instance.displayName),
  'avatar_url': _emptyStringToNull(instance.avatarUrl),
  'lang_tag': _emptyStringToNull(instance.langTag),
  'location': _emptyStringToNull(instance.location),
  'timezone': _emptyStringToNull(instance.timezone),
  'metadata': _emptyStringToNull(instance.metadata),
  'facebook_id': _emptyStringToNull(instance.facebookId),
  'google_id': _emptyStringToNull(instance.googleId),
  'gamecenter_id': _emptyStringToNull(instance.gamecenterId),
  'steam_id': _emptyStringToNull(instance.steamId),
  'online': instance.online,
  'edge_count': instance.edgeCount,
  'create_time': _timestampToJson(instance.createTime),
  'update_time': _timestampToJson(instance.updateTime),
  'facebook_instant_game_id': _emptyStringToNull(
    instance.facebookInstantGameId,
  ),
  'apple_id': _emptyStringToNull(instance.appleId),
};

AccountDevice _$AccountDeviceFromJson(Map<String, dynamic> json) =>
    AccountDevice(
      id: json['id'] as String? ?? '',
      vars:
          (json['vars'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, e as String),
          ) ??
          {},
    );

Map<String, dynamic> _$AccountDeviceToJson(AccountDevice instance) =>
    <String, dynamic>{
      'id': _emptyStringToNull(instance.id),
      'vars': instance.vars,
    };

AccountProviderIdentity _$AccountProviderIdentityFromJson(
  Map<String, dynamic> json,
) => AccountProviderIdentity(
  provider: json['provider'] as String? ?? '',
  providerUserId: json['provider_user_id'] as String? ?? '',
);

Map<String, dynamic> _$AccountProviderIdentityToJson(
  AccountProviderIdentity instance,
) => <String, dynamic>{
  'provider': _emptyStringToNull(instance.provider),
  'provider_user_id': _emptyStringToNull(instance.providerUserId),
};

Account _$AccountFromJson(Map<String, dynamic> json) => Account(
  user: json['user'] == null
      ? null
      : User.fromJson(json['user'] as Map<String, dynamic>),
  wallet: json['wallet'] as String? ?? '',
  email: json['email'] as String? ?? '',
  customId: json['custom_id'] as String? ?? '',
  verifyTime: json['verify_time'] == null
      ? null
      : DateTime.parse(json['verify_time'] as String),
  disableTime: json['disable_time'] == null
      ? null
      : DateTime.parse(json['disable_time'] as String),
  devices:
      (json['devices'] as List<dynamic>?)
          ?.map((e) => AccountDevice.fromJson(e as Map<String, dynamic>))
          .toList() ??
      [],
  providers:
      (json['providers'] as List<dynamic>?)
          ?.map(
            (e) => AccountProviderIdentity.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      [],
);

Map<String, dynamic> _$AccountToJson(Account instance) => <String, dynamic>{
  'user': instance.user?.toJson(),
  'wallet': _emptyStringToNull(instance.wallet),
  'email': _emptyStringToNull(instance.email),
  'custom_id': _emptyStringToNull(instance.customId),
  'verify_time': _timestampToJson(instance.verifyTime),
  'disable_time': _timestampToJson(instance.disableTime),
  'devices': instance.devices.map((e) => e.toJson()).toList(),
  'providers': instance.providers.map((e) => e.toJson()).toList(),
};

AccountRefresh _$AccountRefreshFromJson(Map<String, dynamic> json) =>
    AccountRefresh(
      token: json['token'] as String? ?? '',
      vars:
          (json['vars'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, e as String),
          ) ??
          {},
    );

Map<String, dynamic> _$AccountRefreshToJson(AccountRefresh instance) =>
    <String, dynamic>{
      'token': _emptyStringToNull(instance.token),
      'vars': instance.vars,
    };

AccountApple _$AccountAppleFromJson(Map<String, dynamic> json) => AccountApple(
  token: json['token'] as String? ?? '',
  vars:
      (json['vars'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, e as String),
      ) ??
      {},
);

Map<String, dynamic> _$AccountAppleToJson(AccountApple instance) =>
    <String, dynamic>{
      'token': _emptyStringToNull(instance.token),
      'vars': instance.vars,
    };

AccountCustom _$AccountCustomFromJson(Map<String, dynamic> json) =>
    AccountCustom(
      id: json['id'] as String? ?? '',
      vars:
          (json['vars'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, e as String),
          ) ??
          {},
    );

Map<String, dynamic> _$AccountCustomToJson(AccountCustom instance) =>
    <String, dynamic>{
      'id': _emptyStringToNull(instance.id),
      'vars': instance.vars,
    };

AccountEmail _$AccountEmailFromJson(Map<String, dynamic> json) => AccountEmail(
  email: json['email'] as String? ?? '',
  password: json['password'] as String? ?? '',
  vars:
      (json['vars'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, e as String),
      ) ??
      {},
);

Map<String, dynamic> _$AccountEmailToJson(AccountEmail instance) =>
    <String, dynamic>{
      'email': _emptyStringToNull(instance.email),
      'password': _emptyStringToNull(instance.password),
      'vars': instance.vars,
    };

AccountFacebook _$AccountFacebookFromJson(Map<String, dynamic> json) =>
    AccountFacebook(
      token: json['token'] as String? ?? '',
      vars:
          (json['vars'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, e as String),
          ) ??
          {},
    );

Map<String, dynamic> _$AccountFacebookToJson(AccountFacebook instance) =>
    <String, dynamic>{
      'token': _emptyStringToNull(instance.token),
      'vars': instance.vars,
    };

AccountFacebookInstantGame _$AccountFacebookInstantGameFromJson(
  Map<String, dynamic> json,
) => AccountFacebookInstantGame(
  signedPlayerInfo: json['signed_player_info'] as String? ?? '',
  vars:
      (json['vars'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, e as String),
      ) ??
      {},
);

Map<String, dynamic> _$AccountFacebookInstantGameToJson(
  AccountFacebookInstantGame instance,
) => <String, dynamic>{
  'signed_player_info': _emptyStringToNull(instance.signedPlayerInfo),
  'vars': instance.vars,
};

AccountGameCenter _$AccountGameCenterFromJson(Map<String, dynamic> json) =>
    AccountGameCenter(
      playerId: json['player_id'] as String? ?? '',
      bundleId: json['bundle_id'] as String? ?? '',
      timestampSeconds: json['timestamp_seconds'] as String? ?? '0',
      salt: json['salt'] as String? ?? '',
      signature: json['signature'] as String? ?? '',
      publicKeyUrl: json['public_key_url'] as String? ?? '',
      vars:
          (json['vars'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, e as String),
          ) ??
          {},
    );

Map<String, dynamic> _$AccountGameCenterToJson(AccountGameCenter instance) =>
    <String, dynamic>{
      'player_id': _emptyStringToNull(instance.playerId),
      'bundle_id': _emptyStringToNull(instance.bundleId),
      'timestamp_seconds': instance.timestampSeconds,
      'salt': _emptyStringToNull(instance.salt),
      'signature': _emptyStringToNull(instance.signature),
      'public_key_url': _emptyStringToNull(instance.publicKeyUrl),
      'vars': instance.vars,
    };

AccountGoogle _$AccountGoogleFromJson(Map<String, dynamic> json) =>
    AccountGoogle(
      token: json['token'] as String? ?? '',
      vars:
          (json['vars'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, e as String),
          ) ??
          {},
    );

Map<String, dynamic> _$AccountGoogleToJson(AccountGoogle instance) =>
    <String, dynamic>{
      'token': _emptyStringToNull(instance.token),
      'vars': instance.vars,
    };

AccountProvider _$AccountProviderFromJson(Map<String, dynamic> json) =>
    AccountProvider(
      provider: json['provider'] as String? ?? '',
      payload: json['payload'] as Map<String, dynamic>?,
      vars:
          (json['vars'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, e as String),
          ) ??
          {},
    );

Map<String, dynamic> _$AccountProviderToJson(AccountProvider instance) =>
    <String, dynamic>{
      'provider': _emptyStringToNull(instance.provider),
      'payload': instance.payload,
      'vars': instance.vars,
    };

AccountSteam _$AccountSteamFromJson(Map<String, dynamic> json) => AccountSteam(
  token: json['token'] as String? ?? '',
  vars:
      (json['vars'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, e as String),
      ) ??
      {},
);

Map<String, dynamic> _$AccountSteamToJson(AccountSteam instance) =>
    <String, dynamic>{
      'token': _emptyStringToNull(instance.token),
      'vars': instance.vars,
    };

AddFriendsRequest _$AddFriendsRequestFromJson(
  Map<String, dynamic> json,
) => AddFriendsRequest(
  metadata: json['metadata'] as String?,
  ids: (json['ids'] as List<dynamic>?)?.map((e) => e as String).toList() ?? [],
  usernames:
      (json['usernames'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      [],
);

Map<String, dynamic> _$AddFriendsRequestToJson(AddFriendsRequest instance) =>
    <String, dynamic>{
      'metadata': instance.metadata,
      'ids': instance.ids,
      'usernames': instance.usernames,
    };

AddGroupUsersRequest _$AddGroupUsersRequestFromJson(
  Map<String, dynamic> json,
) => AddGroupUsersRequest(
  groupId: json['group_id'] as String? ?? '',
  userIds:
      (json['user_ids'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      [],
);

Map<String, dynamic> _$AddGroupUsersRequestToJson(
  AddGroupUsersRequest instance,
) => <String, dynamic>{
  'group_id': _emptyStringToNull(instance.groupId),
  'user_ids': instance.userIds,
};

SessionRefreshRequest _$SessionRefreshRequestFromJson(
  Map<String, dynamic> json,
) => SessionRefreshRequest(
  token: json['token'] as String? ?? '',
  vars:
      (json['vars'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, e as String),
      ) ??
      {},
);

Map<String, dynamic> _$SessionRefreshRequestToJson(
  SessionRefreshRequest instance,
) => <String, dynamic>{
  'token': _emptyStringToNull(instance.token),
  'vars': instance.vars,
};

SessionLogoutRequest _$SessionLogoutRequestFromJson(
  Map<String, dynamic> json,
) => SessionLogoutRequest(
  token: json['token'] as String? ?? '',
  refreshToken: json['refresh_token'] as String? ?? '',
);

Map<String, dynamic> _$SessionLogoutRequestToJson(
  SessionLogoutRequest instance,
) => <String, dynamic>{
  'token': _emptyStringToNull(instance.token),
  'refresh_token': _emptyStringToNull(instance.refreshToken),
};

AuthenticateAppleRequest _$AuthenticateAppleRequestFromJson(
  Map<String, dynamic> json,
) => AuthenticateAppleRequest(
  account: json['account'] == null
      ? null
      : AccountApple.fromJson(json['account'] as Map<String, dynamic>),
  create: json['create'] as bool?,
  username: json['username'] as String? ?? '',
  importEmail: json['import_email'] as bool?,
);

Map<String, dynamic> _$AuthenticateAppleRequestToJson(
  AuthenticateAppleRequest instance,
) => <String, dynamic>{
  'account': instance.account?.toJson(),
  'create': instance.create,
  'username': _emptyStringToNull(instance.username),
  'import_email': instance.importEmail,
};

AuthenticateCustomRequest _$AuthenticateCustomRequestFromJson(
  Map<String, dynamic> json,
) => AuthenticateCustomRequest(
  account: json['account'] == null
      ? null
      : AccountCustom.fromJson(json['account'] as Map<String, dynamic>),
  create: json['create'] as bool?,
  username: json['username'] as String? ?? '',
);

Map<String, dynamic> _$AuthenticateCustomRequestToJson(
  AuthenticateCustomRequest instance,
) => <String, dynamic>{
  'account': instance.account?.toJson(),
  'create': instance.create,
  'username': _emptyStringToNull(instance.username),
};

AuthenticateDeviceRequest _$AuthenticateDeviceRequestFromJson(
  Map<String, dynamic> json,
) => AuthenticateDeviceRequest(
  account: json['account'] == null
      ? null
      : AccountDevice.fromJson(json['account'] as Map<String, dynamic>),
  create: json['create'] as bool?,
  username: json['username'] as String? ?? '',
);

Map<String, dynamic> _$AuthenticateDeviceRequestToJson(
  AuthenticateDeviceRequest instance,
) => <String, dynamic>{
  'account': instance.account?.toJson(),
  'create': instance.create,
  'username': _emptyStringToNull(instance.username),
};

AuthenticateEmailRequest _$AuthenticateEmailRequestFromJson(
  Map<String, dynamic> json,
) => AuthenticateEmailRequest(
  account: json['account'] == null
      ? null
      : AccountEmail.fromJson(json['account'] as Map<String, dynamic>),
  create: json['create'] as bool?,
  username: json['username'] as String? ?? '',
);

Map<String, dynamic> _$AuthenticateEmailRequestToJson(
  AuthenticateEmailRequest instance,
) => <String, dynamic>{
  'account': instance.account?.toJson(),
  'create': instance.create,
  'username': _emptyStringToNull(instance.username),
};

AuthenticateFacebookRequest _$AuthenticateFacebookRequestFromJson(
  Map<String, dynamic> json,
) => AuthenticateFacebookRequest(
  account: json['account'] == null
      ? null
      : AccountFacebook.fromJson(json['account'] as Map<String, dynamic>),
  create: json['create'] as bool?,
  username: json['username'] as String? ?? '',
  sync: json['sync'] as bool?,
  importEmail: json['import_email'] as bool?,
);

Map<String, dynamic> _$AuthenticateFacebookRequestToJson(
  AuthenticateFacebookRequest instance,
) => <String, dynamic>{
  'account': instance.account?.toJson(),
  'create': instance.create,
  'username': _emptyStringToNull(instance.username),
  'sync': instance.sync,
  'import_email': instance.importEmail,
};

AuthenticateFacebookInstantGameRequest
_$AuthenticateFacebookInstantGameRequestFromJson(Map<String, dynamic> json) =>
    AuthenticateFacebookInstantGameRequest(
      account: json['account'] == null
          ? null
          : AccountFacebookInstantGame.fromJson(
              json['account'] as Map<String, dynamic>,
            ),
      create: json['create'] as bool?,
      username: json['username'] as String? ?? '',
    );

Map<String, dynamic> _$AuthenticateFacebookInstantGameRequestToJson(
  AuthenticateFacebookInstantGameRequest instance,
) => <String, dynamic>{
  'account': instance.account?.toJson(),
  'create': instance.create,
  'username': _emptyStringToNull(instance.username),
};

AuthenticateGameCenterRequest _$AuthenticateGameCenterRequestFromJson(
  Map<String, dynamic> json,
) => AuthenticateGameCenterRequest(
  account: json['account'] == null
      ? null
      : AccountGameCenter.fromJson(json['account'] as Map<String, dynamic>),
  create: json['create'] as bool?,
  username: json['username'] as String? ?? '',
);

Map<String, dynamic> _$AuthenticateGameCenterRequestToJson(
  AuthenticateGameCenterRequest instance,
) => <String, dynamic>{
  'account': instance.account?.toJson(),
  'create': instance.create,
  'username': _emptyStringToNull(instance.username),
};

AuthenticateGoogleRequest _$AuthenticateGoogleRequestFromJson(
  Map<String, dynamic> json,
) => AuthenticateGoogleRequest(
  account: json['account'] == null
      ? null
      : AccountGoogle.fromJson(json['account'] as Map<String, dynamic>),
  create: json['create'] as bool?,
  username: json['username'] as String? ?? '',
  importEmail: json['import_email'] as bool?,
);

Map<String, dynamic> _$AuthenticateGoogleRequestToJson(
  AuthenticateGoogleRequest instance,
) => <String, dynamic>{
  'account': instance.account?.toJson(),
  'create': instance.create,
  'username': _emptyStringToNull(instance.username),
  'import_email': instance.importEmail,
};

AuthenticateRequest _$AuthenticateRequestFromJson(Map<String, dynamic> json) =>
    AuthenticateRequest(
      account: json['account'] == null
          ? null
          : AccountProvider.fromJson(json['account'] as Map<String, dynamic>),
      create: json['create'] as bool?,
      username: json['username'] as String? ?? '',
    );

Map<String, dynamic> _$AuthenticateRequestToJson(
  AuthenticateRequest instance,
) => <String, dynamic>{
  'account': instance.account?.toJson(),
  'create': instance.create,
  'username': _emptyStringToNull(instance.username),
};

AuthenticateSteamRequest _$AuthenticateSteamRequestFromJson(
  Map<String, dynamic> json,
) => AuthenticateSteamRequest(
  account: json['account'] == null
      ? null
      : AccountSteam.fromJson(json['account'] as Map<String, dynamic>),
  create: json['create'] as bool?,
  username: json['username'] as String? ?? '',
  sync: json['sync'] as bool?,
);

Map<String, dynamic> _$AuthenticateSteamRequestToJson(
  AuthenticateSteamRequest instance,
) => <String, dynamic>{
  'account': instance.account?.toJson(),
  'create': instance.create,
  'username': _emptyStringToNull(instance.username),
  'sync': instance.sync,
};

BanGroupUsersRequest _$BanGroupUsersRequestFromJson(
  Map<String, dynamic> json,
) => BanGroupUsersRequest(
  groupId: json['group_id'] as String? ?? '',
  userIds:
      (json['user_ids'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      [],
);

Map<String, dynamic> _$BanGroupUsersRequestToJson(
  BanGroupUsersRequest instance,
) => <String, dynamic>{
  'group_id': _emptyStringToNull(instance.groupId),
  'user_ids': instance.userIds,
};

BlockFriendsRequest _$BlockFriendsRequestFromJson(
  Map<String, dynamic> json,
) => BlockFriendsRequest(
  ids: (json['ids'] as List<dynamic>?)?.map((e) => e as String).toList() ?? [],
  usernames:
      (json['usernames'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      [],
);

Map<String, dynamic> _$BlockFriendsRequestToJson(
  BlockFriendsRequest instance,
) => <String, dynamic>{'ids': instance.ids, 'usernames': instance.usernames};

ChannelMessage _$ChannelMessageFromJson(Map<String, dynamic> json) =>
    ChannelMessage(
      channelId: json['channel_id'] as String? ?? '',
      messageId: json['message_id'] as String? ?? '',
      code: (json['code'] as num?)?.toInt(),
      senderId: json['sender_id'] as String? ?? '',
      username: json['username'] as String? ?? '',
      content: json['content'] as String? ?? '',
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

Map<String, dynamic> _$ChannelMessageToJson(ChannelMessage instance) =>
    <String, dynamic>{
      'channel_id': _emptyStringToNull(instance.channelId),
      'message_id': _emptyStringToNull(instance.messageId),
      'code': instance.code,
      'sender_id': _emptyStringToNull(instance.senderId),
      'username': _emptyStringToNull(instance.username),
      'content': _emptyStringToNull(instance.content),
      'create_time': _timestampToJson(instance.createTime),
      'update_time': _timestampToJson(instance.updateTime),
      'persistent': instance.persistent,
      'room_name': _emptyStringToNull(instance.roomName),
      'group_id': _emptyStringToNull(instance.groupId),
      'user_id_one': _emptyStringToNull(instance.userIdOne),
      'user_id_two': _emptyStringToNull(instance.userIdTwo),
    };

ChannelMessageList _$ChannelMessageListFromJson(Map<String, dynamic> json) =>
    ChannelMessageList(
      nextCursor: json['next_cursor'] as String?,
      prevCursor: json['prev_cursor'] as String?,
      cacheableCursor: json['cacheable_cursor'] as String?,
      messages:
          (json['messages'] as List<dynamic>?)
              ?.map((e) => ChannelMessage.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );

Map<String, dynamic> _$ChannelMessageListToJson(ChannelMessageList instance) =>
    <String, dynamic>{
      'next_cursor': instance.nextCursor,
      'prev_cursor': instance.prevCursor,
      'cacheable_cursor': instance.cacheableCursor,
      'messages': instance.messages.map((e) => e.toJson()).toList(),
    };

CreateGroupRequest _$CreateGroupRequestFromJson(Map<String, dynamic> json) =>
    CreateGroupRequest(
      name: json['name'] as String? ?? '',
      description: json['description'] as String? ?? '',
      langTag: json['lang_tag'] as String? ?? '',
      avatarUrl: json['avatar_url'] as String? ?? '',
      open: json['open'] as bool? ?? false,
      maxCount: (json['max_count'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$CreateGroupRequestToJson(CreateGroupRequest instance) =>
    <String, dynamic>{
      'name': _emptyStringToNull(instance.name),
      'description': _emptyStringToNull(instance.description),
      'lang_tag': _emptyStringToNull(instance.langTag),
      'avatar_url': _emptyStringToNull(instance.avatarUrl),
      'open': instance.open,
      'max_count': instance.maxCount,
    };

DeleteFriendsRequest _$DeleteFriendsRequestFromJson(
  Map<String, dynamic> json,
) => DeleteFriendsRequest(
  ids: (json['ids'] as List<dynamic>?)?.map((e) => e as String).toList() ?? [],
  usernames:
      (json['usernames'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      [],
);

Map<String, dynamic> _$DeleteFriendsRequestToJson(
  DeleteFriendsRequest instance,
) => <String, dynamic>{'ids': instance.ids, 'usernames': instance.usernames};

DeleteGroupRequest _$DeleteGroupRequestFromJson(Map<String, dynamic> json) =>
    DeleteGroupRequest(groupId: json['group_id'] as String? ?? '');

Map<String, dynamic> _$DeleteGroupRequestToJson(DeleteGroupRequest instance) =>
    <String, dynamic>{'group_id': _emptyStringToNull(instance.groupId)};

DeleteLeaderboardRecordRequest _$DeleteLeaderboardRecordRequestFromJson(
  Map<String, dynamic> json,
) => DeleteLeaderboardRecordRequest(
  leaderboardId: json['leaderboard_id'] as String? ?? '',
);

Map<String, dynamic> _$DeleteLeaderboardRecordRequestToJson(
  DeleteLeaderboardRecordRequest instance,
) => <String, dynamic>{
  'leaderboard_id': _emptyStringToNull(instance.leaderboardId),
};

DeleteNotificationsRequest _$DeleteNotificationsRequestFromJson(
  Map<String, dynamic> json,
) => DeleteNotificationsRequest(
  ids: (json['ids'] as List<dynamic>?)?.map((e) => e as String).toList() ?? [],
);

Map<String, dynamic> _$DeleteNotificationsRequestToJson(
  DeleteNotificationsRequest instance,
) => <String, dynamic>{'ids': instance.ids};

DeleteTournamentRecordRequest _$DeleteTournamentRecordRequestFromJson(
  Map<String, dynamic> json,
) => DeleteTournamentRecordRequest(
  tournamentId: json['tournament_id'] as String? ?? '',
);

Map<String, dynamic> _$DeleteTournamentRecordRequestToJson(
  DeleteTournamentRecordRequest instance,
) => <String, dynamic>{
  'tournament_id': _emptyStringToNull(instance.tournamentId),
};

DeleteStorageObjectId _$DeleteStorageObjectIdFromJson(
  Map<String, dynamic> json,
) => DeleteStorageObjectId(
  collection: json['collection'] as String? ?? '',
  key: json['key'] as String? ?? '',
  version: json['version'] as String? ?? '',
);

Map<String, dynamic> _$DeleteStorageObjectIdToJson(
  DeleteStorageObjectId instance,
) => <String, dynamic>{
  'collection': _emptyStringToNull(instance.collection),
  'key': _emptyStringToNull(instance.key),
  'version': _emptyStringToNull(instance.version),
};

DeleteStorageObjectsRequest _$DeleteStorageObjectsRequestFromJson(
  Map<String, dynamic> json,
) => DeleteStorageObjectsRequest(
  objectIds:
      (json['object_ids'] as List<dynamic>?)
          ?.map(
            (e) => DeleteStorageObjectId.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      [],
);

Map<String, dynamic> _$DeleteStorageObjectsRequestToJson(
  DeleteStorageObjectsRequest instance,
) => <String, dynamic>{
  'object_ids': instance.objectIds.map((e) => e.toJson()).toList(),
};

Event _$EventFromJson(Map<String, dynamic> json) => Event(
  name: json['name'] as String? ?? '',
  timestamp: json['timestamp'] == null
      ? null
      : DateTime.parse(json['timestamp'] as String),
  external_: json['external'] as bool? ?? false,
  properties:
      (json['properties'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, e as String),
      ) ??
      {},
);

Map<String, dynamic> _$EventToJson(Event instance) => <String, dynamic>{
  'name': _emptyStringToNull(instance.name),
  'timestamp': _timestampToJson(instance.timestamp),
  'external': instance.external_,
  'properties': instance.properties,
};

Friend _$FriendFromJson(Map<String, dynamic> json) => Friend(
  user: json['user'] == null
      ? null
      : User.fromJson(json['user'] as Map<String, dynamic>),
  state: (json['state'] as num?)?.toInt(),
  updateTime: json['update_time'] == null
      ? null
      : DateTime.parse(json['update_time'] as String),
  metadata: json['metadata'] as String? ?? '',
);

Map<String, dynamic> _$FriendToJson(Friend instance) => <String, dynamic>{
  'user': instance.user?.toJson(),
  'state': instance.state,
  'update_time': _timestampToJson(instance.updateTime),
  'metadata': _emptyStringToNull(instance.metadata),
};

FriendList _$FriendListFromJson(Map<String, dynamic> json) => FriendList(
  cursor: json['cursor'] as String?,
  friends:
      (json['friends'] as List<dynamic>?)
          ?.map((e) => Friend.fromJson(e as Map<String, dynamic>))
          .toList() ??
      [],
);

Map<String, dynamic> _$FriendListToJson(FriendList instance) =>
    <String, dynamic>{
      'cursor': instance.cursor,
      'friends': instance.friends.map((e) => e.toJson()).toList(),
    };

FriendsOfFriendsListFriendOfFriend _$FriendsOfFriendsListFriendOfFriendFromJson(
  Map<String, dynamic> json,
) => FriendsOfFriendsListFriendOfFriend(
  referrer: json['referrer'] as String? ?? '',
  user: json['user'] == null
      ? null
      : User.fromJson(json['user'] as Map<String, dynamic>),
);

Map<String, dynamic> _$FriendsOfFriendsListFriendOfFriendToJson(
  FriendsOfFriendsListFriendOfFriend instance,
) => <String, dynamic>{
  'referrer': _emptyStringToNull(instance.referrer),
  'user': instance.user?.toJson(),
};

FriendsOfFriendsList _$FriendsOfFriendsListFromJson(
  Map<String, dynamic> json,
) => FriendsOfFriendsList(
  cursor: json['cursor'] as String?,
  friendsOfFriends:
      (json['friends_of_friends'] as List<dynamic>?)
          ?.map(
            (e) => FriendsOfFriendsListFriendOfFriend.fromJson(
              e as Map<String, dynamic>,
            ),
          )
          .toList() ??
      [],
);

Map<String, dynamic> _$FriendsOfFriendsListToJson(
  FriendsOfFriendsList instance,
) => <String, dynamic>{
  'cursor': instance.cursor,
  'friends_of_friends': instance.friendsOfFriends
      .map((e) => e.toJson())
      .toList(),
};

GetUsersRequest _$GetUsersRequestFromJson(
  Map<String, dynamic> json,
) => GetUsersRequest(
  ids: (json['ids'] as List<dynamic>?)?.map((e) => e as String).toList() ?? [],
  usernames:
      (json['usernames'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      [],
  facebookIds:
      (json['facebook_ids'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      [],
);

Map<String, dynamic> _$GetUsersRequestToJson(GetUsersRequest instance) =>
    <String, dynamic>{
      'ids': instance.ids,
      'usernames': instance.usernames,
      'facebook_ids': instance.facebookIds,
    };

GetSubscriptionRequest _$GetSubscriptionRequestFromJson(
  Map<String, dynamic> json,
) => GetSubscriptionRequest(productId: json['product_id'] as String? ?? '');

Map<String, dynamic> _$GetSubscriptionRequestToJson(
  GetSubscriptionRequest instance,
) => <String, dynamic>{'product_id': _emptyStringToNull(instance.productId)};

Group _$GroupFromJson(Map<String, dynamic> json) => Group(
  id: json['id'] as String? ?? '',
  creatorId: json['creator_id'] as String? ?? '',
  name: json['name'] as String? ?? '',
  description: json['description'] as String? ?? '',
  langTag: json['lang_tag'] as String? ?? '',
  metadata: json['metadata'] as String? ?? '',
  avatarUrl: json['avatar_url'] as String? ?? '',
  open: json['open'] as bool?,
  edgeCount: (json['edge_count'] as num?)?.toInt() ?? 0,
  maxCount: (json['max_count'] as num?)?.toInt() ?? 0,
  createTime: json['create_time'] == null
      ? null
      : DateTime.parse(json['create_time'] as String),
  updateTime: json['update_time'] == null
      ? null
      : DateTime.parse(json['update_time'] as String),
);

Map<String, dynamic> _$GroupToJson(Group instance) => <String, dynamic>{
  'id': _emptyStringToNull(instance.id),
  'creator_id': _emptyStringToNull(instance.creatorId),
  'name': _emptyStringToNull(instance.name),
  'description': _emptyStringToNull(instance.description),
  'lang_tag': _emptyStringToNull(instance.langTag),
  'metadata': _emptyStringToNull(instance.metadata),
  'avatar_url': _emptyStringToNull(instance.avatarUrl),
  'open': instance.open,
  'edge_count': instance.edgeCount,
  'max_count': instance.maxCount,
  'create_time': _timestampToJson(instance.createTime),
  'update_time': _timestampToJson(instance.updateTime),
};

GroupList _$GroupListFromJson(Map<String, dynamic> json) => GroupList(
  cursor: json['cursor'] as String?,
  groups:
      (json['groups'] as List<dynamic>?)
          ?.map((e) => Group.fromJson(e as Map<String, dynamic>))
          .toList() ??
      [],
);

Map<String, dynamic> _$GroupListToJson(GroupList instance) => <String, dynamic>{
  'cursor': instance.cursor,
  'groups': instance.groups.map((e) => e.toJson()).toList(),
};

GroupUserListGroupUser _$GroupUserListGroupUserFromJson(
  Map<String, dynamic> json,
) => GroupUserListGroupUser(
  user: json['user'] == null
      ? null
      : User.fromJson(json['user'] as Map<String, dynamic>),
  state: (json['state'] as num?)?.toInt(),
);

Map<String, dynamic> _$GroupUserListGroupUserToJson(
  GroupUserListGroupUser instance,
) => <String, dynamic>{
  'user': instance.user?.toJson(),
  'state': instance.state,
};

GroupUserList _$GroupUserListFromJson(Map<String, dynamic> json) =>
    GroupUserList(
      cursor: json['cursor'] as String?,
      groupUsers:
          (json['group_users'] as List<dynamic>?)
              ?.map(
                (e) =>
                    GroupUserListGroupUser.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          [],
    );

Map<String, dynamic> _$GroupUserListToJson(GroupUserList instance) =>
    <String, dynamic>{
      'cursor': instance.cursor,
      'group_users': instance.groupUsers.map((e) => e.toJson()).toList(),
    };

ImportFacebookFriendsRequest _$ImportFacebookFriendsRequestFromJson(
  Map<String, dynamic> json,
) => ImportFacebookFriendsRequest(
  account: json['account'] == null
      ? null
      : AccountFacebook.fromJson(json['account'] as Map<String, dynamic>),
  reset: json['reset'] as bool?,
);

Map<String, dynamic> _$ImportFacebookFriendsRequestToJson(
  ImportFacebookFriendsRequest instance,
) => <String, dynamic>{
  'account': instance.account?.toJson(),
  'reset': instance.reset,
};

ImportSteamFriendsRequest _$ImportSteamFriendsRequestFromJson(
  Map<String, dynamic> json,
) => ImportSteamFriendsRequest(
  account: json['account'] == null
      ? null
      : AccountSteam.fromJson(json['account'] as Map<String, dynamic>),
  reset: json['reset'] as bool?,
);

Map<String, dynamic> _$ImportSteamFriendsRequestToJson(
  ImportSteamFriendsRequest instance,
) => <String, dynamic>{
  'account': instance.account?.toJson(),
  'reset': instance.reset,
};

JoinGroupRequest _$JoinGroupRequestFromJson(Map<String, dynamic> json) =>
    JoinGroupRequest(groupId: json['group_id'] as String? ?? '');

Map<String, dynamic> _$JoinGroupRequestToJson(JoinGroupRequest instance) =>
    <String, dynamic>{'group_id': _emptyStringToNull(instance.groupId)};

JoinTournamentRequest _$JoinTournamentRequestFromJson(
  Map<String, dynamic> json,
) =>
    JoinTournamentRequest(tournamentId: json['tournament_id'] as String? ?? '');

Map<String, dynamic> _$JoinTournamentRequestToJson(
  JoinTournamentRequest instance,
) => <String, dynamic>{
  'tournament_id': _emptyStringToNull(instance.tournamentId),
};

KickGroupUsersRequest _$KickGroupUsersRequestFromJson(
  Map<String, dynamic> json,
) => KickGroupUsersRequest(
  groupId: json['group_id'] as String? ?? '',
  userIds:
      (json['user_ids'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      [],
);

Map<String, dynamic> _$KickGroupUsersRequestToJson(
  KickGroupUsersRequest instance,
) => <String, dynamic>{
  'group_id': _emptyStringToNull(instance.groupId),
  'user_ids': instance.userIds,
};

Leaderboard _$LeaderboardFromJson(Map<String, dynamic> json) => Leaderboard(
  id: json['id'] as String? ?? '',
  sortOrder: (json['sort_order'] as num?)?.toInt() ?? 0,
  operator_: $enumDecodeNullable(
    _$OperatorEnumMap,
    json['operator'],
    unknownValue: JsonKey.nullForUndefinedEnumValue,
  ),
  prevReset: (json['prev_reset'] as num?)?.toInt() ?? 0,
  nextReset: (json['next_reset'] as num?)?.toInt() ?? 0,
  metadata: json['metadata'] as String? ?? '',
  createTime: json['create_time'] == null
      ? null
      : DateTime.parse(json['create_time'] as String),
  authoritative: json['authoritative'] as bool? ?? false,
);

Map<String, dynamic> _$LeaderboardToJson(Leaderboard instance) =>
    <String, dynamic>{
      'id': _emptyStringToNull(instance.id),
      'sort_order': instance.sortOrder,
      'operator': instance.operator_?.toJson(),
      'prev_reset': instance.prevReset,
      'next_reset': instance.nextReset,
      'metadata': _emptyStringToNull(instance.metadata),
      'create_time': _timestampToJson(instance.createTime),
      'authoritative': instance.authoritative,
    };

const _$OperatorEnumMap = {
  Operator.noOverride: 0,
  Operator.best: 1,
  Operator.set_: 2,
  Operator.increment: 3,
  Operator.decrement: 4,
};

LeaderboardList _$LeaderboardListFromJson(Map<String, dynamic> json) =>
    LeaderboardList(
      cursor: json['cursor'] as String?,
      leaderboards:
          (json['leaderboards'] as List<dynamic>?)
              ?.map((e) => Leaderboard.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );

Map<String, dynamic> _$LeaderboardListToJson(LeaderboardList instance) =>
    <String, dynamic>{
      'cursor': instance.cursor,
      'leaderboards': instance.leaderboards.map((e) => e.toJson()).toList(),
    };

LeaderboardRecord _$LeaderboardRecordFromJson(Map<String, dynamic> json) =>
    LeaderboardRecord(
      leaderboardId: json['leaderboard_id'] as String? ?? '',
      ownerId: json['owner_id'] as String? ?? '',
      username: json['username'] as String?,
      score: json['score'] as String? ?? '0',
      subscore: json['subscore'] as String?,
      numScore: (json['num_score'] as num?)?.toInt() ?? 0,
      metadata: json['metadata'] as String? ?? '',
      createTime: json['create_time'] == null
          ? null
          : DateTime.parse(json['create_time'] as String),
      updateTime: json['update_time'] == null
          ? null
          : DateTime.parse(json['update_time'] as String),
      expiryTime: json['expiry_time'] == null
          ? null
          : DateTime.parse(json['expiry_time'] as String),
      rank: json['rank'] as String? ?? '0',
      maxNumScore: (json['max_num_score'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$LeaderboardRecordToJson(LeaderboardRecord instance) =>
    <String, dynamic>{
      'leaderboard_id': _emptyStringToNull(instance.leaderboardId),
      'owner_id': _emptyStringToNull(instance.ownerId),
      'username': instance.username,
      'score': instance.score,
      'subscore': instance.subscore,
      'num_score': instance.numScore,
      'metadata': _emptyStringToNull(instance.metadata),
      'create_time': _timestampToJson(instance.createTime),
      'update_time': _timestampToJson(instance.updateTime),
      'expiry_time': _timestampToJson(instance.expiryTime),
      'rank': instance.rank,
      'max_num_score': instance.maxNumScore,
    };

LeaderboardRecordList _$LeaderboardRecordListFromJson(
  Map<String, dynamic> json,
) => LeaderboardRecordList(
  nextCursor: json['next_cursor'] as String?,
  prevCursor: json['prev_cursor'] as String?,
  rankCount: json['rank_count'] as String? ?? '0',
  records:
      (json['records'] as List<dynamic>?)
          ?.map((e) => LeaderboardRecord.fromJson(e as Map<String, dynamic>))
          .toList() ??
      [],
  ownerRecords:
      (json['owner_records'] as List<dynamic>?)
          ?.map((e) => LeaderboardRecord.fromJson(e as Map<String, dynamic>))
          .toList() ??
      [],
);

Map<String, dynamic> _$LeaderboardRecordListToJson(
  LeaderboardRecordList instance,
) => <String, dynamic>{
  'next_cursor': instance.nextCursor,
  'prev_cursor': instance.prevCursor,
  'rank_count': instance.rankCount,
  'records': instance.records.map((e) => e.toJson()).toList(),
  'owner_records': instance.ownerRecords.map((e) => e.toJson()).toList(),
};

LeaveGroupRequest _$LeaveGroupRequestFromJson(Map<String, dynamic> json) =>
    LeaveGroupRequest(groupId: json['group_id'] as String? ?? '');

Map<String, dynamic> _$LeaveGroupRequestToJson(LeaveGroupRequest instance) =>
    <String, dynamic>{'group_id': _emptyStringToNull(instance.groupId)};

LinkAppleRequest _$LinkAppleRequestFromJson(Map<String, dynamic> json) =>
    LinkAppleRequest(
      account: json['account'] == null
          ? null
          : AccountApple.fromJson(json['account'] as Map<String, dynamic>),
      importEmail: json['import_email'] as bool?,
    );

Map<String, dynamic> _$LinkAppleRequestToJson(LinkAppleRequest instance) =>
    <String, dynamic>{
      'account': instance.account?.toJson(),
      'import_email': instance.importEmail,
    };

LinkFacebookRequest _$LinkFacebookRequestFromJson(Map<String, dynamic> json) =>
    LinkFacebookRequest(
      account: json['account'] == null
          ? null
          : AccountFacebook.fromJson(json['account'] as Map<String, dynamic>),
      sync: json['sync'] as bool?,
      importEmail: json['import_email'] as bool?,
    );

Map<String, dynamic> _$LinkFacebookRequestToJson(
  LinkFacebookRequest instance,
) => <String, dynamic>{
  'account': instance.account?.toJson(),
  'sync': instance.sync,
  'import_email': instance.importEmail,
};

LinkGoogleRequest _$LinkGoogleRequestFromJson(Map<String, dynamic> json) =>
    LinkGoogleRequest(
      account: json['account'] == null
          ? null
          : AccountGoogle.fromJson(json['account'] as Map<String, dynamic>),
      importEmail: json['import_email'] as bool?,
    );

Map<String, dynamic> _$LinkGoogleRequestToJson(LinkGoogleRequest instance) =>
    <String, dynamic>{
      'account': instance.account?.toJson(),
      'import_email': instance.importEmail,
    };

LinkSteamRequest _$LinkSteamRequestFromJson(Map<String, dynamic> json) =>
    LinkSteamRequest(
      account: json['account'] == null
          ? null
          : AccountSteam.fromJson(json['account'] as Map<String, dynamic>),
      sync: json['sync'] as bool?,
    );

Map<String, dynamic> _$LinkSteamRequestToJson(LinkSteamRequest instance) =>
    <String, dynamic>{
      'account': instance.account?.toJson(),
      'sync': instance.sync,
    };

ListChannelMessagesRequest _$ListChannelMessagesRequestFromJson(
  Map<String, dynamic> json,
) => ListChannelMessagesRequest(
  channelId: json['channel_id'] as String? ?? '',
  limit: (json['limit'] as num?)?.toInt(),
  forward: json['forward'] as bool?,
  cursor: json['cursor'] as String?,
);

Map<String, dynamic> _$ListChannelMessagesRequestToJson(
  ListChannelMessagesRequest instance,
) => <String, dynamic>{
  'channel_id': _emptyStringToNull(instance.channelId),
  'limit': instance.limit,
  'forward': instance.forward,
  'cursor': instance.cursor,
};

ListFriendsRequest _$ListFriendsRequestFromJson(Map<String, dynamic> json) =>
    ListFriendsRequest(
      limit: (json['limit'] as num?)?.toInt(),
      state: (json['state'] as num?)?.toInt(),
      cursor: json['cursor'] as String?,
    );

Map<String, dynamic> _$ListFriendsRequestToJson(ListFriendsRequest instance) =>
    <String, dynamic>{
      'limit': instance.limit,
      'state': instance.state,
      'cursor': instance.cursor,
    };

ListFriendsOfFriendsRequest _$ListFriendsOfFriendsRequestFromJson(
  Map<String, dynamic> json,
) => ListFriendsOfFriendsRequest(
  limit: (json['limit'] as num?)?.toInt(),
  cursor: json['cursor'] as String?,
);

Map<String, dynamic> _$ListFriendsOfFriendsRequestToJson(
  ListFriendsOfFriendsRequest instance,
) => <String, dynamic>{'limit': instance.limit, 'cursor': instance.cursor};

ListGroupsRequest _$ListGroupsRequestFromJson(Map<String, dynamic> json) =>
    ListGroupsRequest(
      name: json['name'] as String? ?? '',
      cursor: json['cursor'] as String?,
      limit: (json['limit'] as num?)?.toInt(),
      langTag: json['lang_tag'] as String? ?? '',
      members: (json['members'] as num?)?.toInt(),
      open: json['open'] as bool?,
    );

Map<String, dynamic> _$ListGroupsRequestToJson(ListGroupsRequest instance) =>
    <String, dynamic>{
      'name': _emptyStringToNull(instance.name),
      'cursor': instance.cursor,
      'limit': instance.limit,
      'lang_tag': _emptyStringToNull(instance.langTag),
      'members': instance.members,
      'open': instance.open,
    };

ListGroupUsersRequest _$ListGroupUsersRequestFromJson(
  Map<String, dynamic> json,
) => ListGroupUsersRequest(
  groupId: json['group_id'] as String? ?? '',
  limit: (json['limit'] as num?)?.toInt(),
  state: (json['state'] as num?)?.toInt(),
  cursor: json['cursor'] as String?,
);

Map<String, dynamic> _$ListGroupUsersRequestToJson(
  ListGroupUsersRequest instance,
) => <String, dynamic>{
  'group_id': _emptyStringToNull(instance.groupId),
  'limit': instance.limit,
  'state': instance.state,
  'cursor': instance.cursor,
};

ListLeaderboardRecordsAroundOwnerRequest
_$ListLeaderboardRecordsAroundOwnerRequestFromJson(Map<String, dynamic> json) =>
    ListLeaderboardRecordsAroundOwnerRequest(
      leaderboardId: json['leaderboard_id'] as String? ?? '',
      limit: (json['limit'] as num?)?.toInt(),
      ownerId: json['owner_id'] as String? ?? '',
      expiry: json['expiry'] as String?,
      cursor: json['cursor'] as String?,
    );

Map<String, dynamic> _$ListLeaderboardRecordsAroundOwnerRequestToJson(
  ListLeaderboardRecordsAroundOwnerRequest instance,
) => <String, dynamic>{
  'leaderboard_id': _emptyStringToNull(instance.leaderboardId),
  'limit': instance.limit,
  'owner_id': _emptyStringToNull(instance.ownerId),
  'expiry': instance.expiry,
  'cursor': instance.cursor,
};

ListLeaderboardRecordsRequest _$ListLeaderboardRecordsRequestFromJson(
  Map<String, dynamic> json,
) => ListLeaderboardRecordsRequest(
  leaderboardId: json['leaderboard_id'] as String? ?? '',
  limit: (json['limit'] as num?)?.toInt(),
  cursor: json['cursor'] as String?,
  expiry: json['expiry'] as String?,
  ownerIds:
      (json['owner_ids'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      [],
);

Map<String, dynamic> _$ListLeaderboardRecordsRequestToJson(
  ListLeaderboardRecordsRequest instance,
) => <String, dynamic>{
  'leaderboard_id': _emptyStringToNull(instance.leaderboardId),
  'limit': instance.limit,
  'cursor': instance.cursor,
  'expiry': instance.expiry,
  'owner_ids': instance.ownerIds,
};

ListMatchesRequest _$ListMatchesRequestFromJson(Map<String, dynamic> json) =>
    ListMatchesRequest(
      limit: (json['limit'] as num?)?.toInt(),
      authoritative: json['authoritative'] as bool?,
      label: json['label'] as String?,
      minSize: (json['min_size'] as num?)?.toInt(),
      maxSize: (json['max_size'] as num?)?.toInt(),
      query: json['query'] as String?,
    );

Map<String, dynamic> _$ListMatchesRequestToJson(ListMatchesRequest instance) =>
    <String, dynamic>{
      'limit': instance.limit,
      'authoritative': instance.authoritative,
      'label': instance.label,
      'min_size': instance.minSize,
      'max_size': instance.maxSize,
      'query': instance.query,
    };

ListNotificationsRequest _$ListNotificationsRequestFromJson(
  Map<String, dynamic> json,
) => ListNotificationsRequest(
  limit: (json['limit'] as num?)?.toInt(),
  cacheableCursor: json['cacheable_cursor'] as String?,
);

Map<String, dynamic> _$ListNotificationsRequestToJson(
  ListNotificationsRequest instance,
) => <String, dynamic>{
  'limit': instance.limit,
  'cacheable_cursor': instance.cacheableCursor,
};

ListStorageObjectsRequest _$ListStorageObjectsRequestFromJson(
  Map<String, dynamic> json,
) => ListStorageObjectsRequest(
  userId: json['user_id'] as String? ?? '',
  collection: json['collection'] as String? ?? '',
  limit: (json['limit'] as num?)?.toInt(),
  cursor: json['cursor'] as String?,
);

Map<String, dynamic> _$ListStorageObjectsRequestToJson(
  ListStorageObjectsRequest instance,
) => <String, dynamic>{
  'user_id': _emptyStringToNull(instance.userId),
  'collection': _emptyStringToNull(instance.collection),
  'limit': instance.limit,
  'cursor': instance.cursor,
};

ListSubscriptionsRequest _$ListSubscriptionsRequestFromJson(
  Map<String, dynamic> json,
) => ListSubscriptionsRequest(
  limit: (json['limit'] as num?)?.toInt(),
  cursor: json['cursor'] as String?,
);

Map<String, dynamic> _$ListSubscriptionsRequestToJson(
  ListSubscriptionsRequest instance,
) => <String, dynamic>{'limit': instance.limit, 'cursor': instance.cursor};

ListTournamentRecordsAroundOwnerRequest
_$ListTournamentRecordsAroundOwnerRequestFromJson(Map<String, dynamic> json) =>
    ListTournamentRecordsAroundOwnerRequest(
      tournamentId: json['tournament_id'] as String? ?? '',
      limit: (json['limit'] as num?)?.toInt(),
      ownerId: json['owner_id'] as String? ?? '',
      expiry: json['expiry'] as String?,
      cursor: json['cursor'] as String?,
    );

Map<String, dynamic> _$ListTournamentRecordsAroundOwnerRequestToJson(
  ListTournamentRecordsAroundOwnerRequest instance,
) => <String, dynamic>{
  'tournament_id': _emptyStringToNull(instance.tournamentId),
  'limit': instance.limit,
  'owner_id': _emptyStringToNull(instance.ownerId),
  'expiry': instance.expiry,
  'cursor': instance.cursor,
};

ListTournamentRecordsRequest _$ListTournamentRecordsRequestFromJson(
  Map<String, dynamic> json,
) => ListTournamentRecordsRequest(
  tournamentId: json['tournament_id'] as String? ?? '',
  limit: (json['limit'] as num?)?.toInt(),
  cursor: json['cursor'] as String?,
  expiry: json['expiry'] as String?,
  ownerIds:
      (json['owner_ids'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      [],
);

Map<String, dynamic> _$ListTournamentRecordsRequestToJson(
  ListTournamentRecordsRequest instance,
) => <String, dynamic>{
  'tournament_id': _emptyStringToNull(instance.tournamentId),
  'limit': instance.limit,
  'cursor': instance.cursor,
  'expiry': instance.expiry,
  'owner_ids': instance.ownerIds,
};

ListTournamentsRequest _$ListTournamentsRequestFromJson(
  Map<String, dynamic> json,
) => ListTournamentsRequest(
  categoryStart: (json['category_start'] as num?)?.toInt(),
  categoryEnd: (json['category_end'] as num?)?.toInt(),
  startTime: (json['start_time'] as num?)?.toInt(),
  endTime: (json['end_time'] as num?)?.toInt(),
  limit: (json['limit'] as num?)?.toInt(),
  cursor: json['cursor'] as String?,
);

Map<String, dynamic> _$ListTournamentsRequestToJson(
  ListTournamentsRequest instance,
) => <String, dynamic>{
  'category_start': instance.categoryStart,
  'category_end': instance.categoryEnd,
  'start_time': instance.startTime,
  'end_time': instance.endTime,
  'limit': instance.limit,
  'cursor': instance.cursor,
};

ListUserGroupsRequest _$ListUserGroupsRequestFromJson(
  Map<String, dynamic> json,
) => ListUserGroupsRequest(
  userId: json['user_id'] as String? ?? '',
  limit: (json['limit'] as num?)?.toInt(),
  state: (json['state'] as num?)?.toInt(),
  cursor: json['cursor'] as String?,
);

Map<String, dynamic> _$ListUserGroupsRequestToJson(
  ListUserGroupsRequest instance,
) => <String, dynamic>{
  'user_id': _emptyStringToNull(instance.userId),
  'limit': instance.limit,
  'state': instance.state,
  'cursor': instance.cursor,
};

Match _$MatchFromJson(Map<String, dynamic> json) => Match(
  matchId: json['match_id'] as String? ?? '',
  authoritative: json['authoritative'] as bool? ?? false,
  label: json['label'] as String?,
  size: (json['size'] as num?)?.toInt() ?? 0,
  tickRate: (json['tick_rate'] as num?)?.toInt() ?? 0,
  handlerName: json['handler_name'] as String? ?? '',
);

Map<String, dynamic> _$MatchToJson(Match instance) => <String, dynamic>{
  'match_id': _emptyStringToNull(instance.matchId),
  'authoritative': instance.authoritative,
  'label': instance.label,
  'size': instance.size,
  'tick_rate': instance.tickRate,
  'handler_name': _emptyStringToNull(instance.handlerName),
};

MatchList _$MatchListFromJson(Map<String, dynamic> json) => MatchList(
  matches:
      (json['matches'] as List<dynamic>?)
          ?.map((e) => Match.fromJson(e as Map<String, dynamic>))
          .toList() ??
      [],
);

Map<String, dynamic> _$MatchListToJson(MatchList instance) => <String, dynamic>{
  'matches': instance.matches.map((e) => e.toJson()).toList(),
};

MatchmakerCompletionStats _$MatchmakerCompletionStatsFromJson(
  Map<String, dynamic> json,
) => MatchmakerCompletionStats(
  createTime: json['create_time'] == null
      ? null
      : DateTime.parse(json['create_time'] as String),
  completeTime: json['complete_time'] == null
      ? null
      : DateTime.parse(json['complete_time'] as String),
);

Map<String, dynamic> _$MatchmakerCompletionStatsToJson(
  MatchmakerCompletionStats instance,
) => <String, dynamic>{
  'create_time': _timestampToJson(instance.createTime),
  'complete_time': _timestampToJson(instance.completeTime),
};

MatchmakerStats _$MatchmakerStatsFromJson(Map<String, dynamic> json) =>
    MatchmakerStats(
      ticketCount: (json['ticket_count'] as num?)?.toInt() ?? 0,
      oldestTicketCreateTime: json['oldest_ticket_create_time'] == null
          ? null
          : DateTime.parse(json['oldest_ticket_create_time'] as String),
      completions:
          (json['completions'] as List<dynamic>?)
              ?.map(
                (e) => MatchmakerCompletionStats.fromJson(
                  e as Map<String, dynamic>,
                ),
              )
              .toList() ??
          [],
    );

Map<String, dynamic> _$MatchmakerStatsToJson(MatchmakerStats instance) =>
    <String, dynamic>{
      'ticket_count': instance.ticketCount,
      'oldest_ticket_create_time': _timestampToJson(
        instance.oldestTicketCreateTime,
      ),
      'completions': instance.completions.map((e) => e.toJson()).toList(),
    };

Notification _$NotificationFromJson(Map<String, dynamic> json) => Notification(
  id: json['id'] as String? ?? '',
  subject: json['subject'] as String? ?? '',
  content: json['content'] as String? ?? '',
  code: (json['code'] as num?)?.toInt() ?? 0,
  senderId: json['sender_id'] as String? ?? '',
  createTime: json['create_time'] == null
      ? null
      : DateTime.parse(json['create_time'] as String),
  persistent: json['persistent'] as bool? ?? false,
);

Map<String, dynamic> _$NotificationToJson(Notification instance) =>
    <String, dynamic>{
      'id': _emptyStringToNull(instance.id),
      'subject': _emptyStringToNull(instance.subject),
      'content': _emptyStringToNull(instance.content),
      'code': instance.code,
      'sender_id': _emptyStringToNull(instance.senderId),
      'create_time': _timestampToJson(instance.createTime),
      'persistent': instance.persistent,
    };

NotificationList _$NotificationListFromJson(Map<String, dynamic> json) =>
    NotificationList(
      cacheableCursor: json['cacheable_cursor'] as String?,
      notifications:
          (json['notifications'] as List<dynamic>?)
              ?.map((e) => Notification.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );

Map<String, dynamic> _$NotificationListToJson(NotificationList instance) =>
    <String, dynamic>{
      'cacheable_cursor': instance.cacheableCursor,
      'notifications': instance.notifications.map((e) => e.toJson()).toList(),
    };

PromoteGroupUsersRequest _$PromoteGroupUsersRequestFromJson(
  Map<String, dynamic> json,
) => PromoteGroupUsersRequest(
  groupId: json['group_id'] as String? ?? '',
  userIds:
      (json['user_ids'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      [],
);

Map<String, dynamic> _$PromoteGroupUsersRequestToJson(
  PromoteGroupUsersRequest instance,
) => <String, dynamic>{
  'group_id': _emptyStringToNull(instance.groupId),
  'user_ids': instance.userIds,
};

DemoteGroupUsersRequest _$DemoteGroupUsersRequestFromJson(
  Map<String, dynamic> json,
) => DemoteGroupUsersRequest(
  groupId: json['group_id'] as String? ?? '',
  userIds:
      (json['user_ids'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      [],
);

Map<String, dynamic> _$DemoteGroupUsersRequestToJson(
  DemoteGroupUsersRequest instance,
) => <String, dynamic>{
  'group_id': _emptyStringToNull(instance.groupId),
  'user_ids': instance.userIds,
};

ReadStorageObjectId _$ReadStorageObjectIdFromJson(Map<String, dynamic> json) =>
    ReadStorageObjectId(
      collection: json['collection'] as String? ?? '',
      key: json['key'] as String? ?? '',
      userId: json['user_id'] as String? ?? '',
    );

Map<String, dynamic> _$ReadStorageObjectIdToJson(
  ReadStorageObjectId instance,
) => <String, dynamic>{
  'collection': _emptyStringToNull(instance.collection),
  'key': _emptyStringToNull(instance.key),
  'user_id': _emptyStringToNull(instance.userId),
};

ReadStorageObjectsRequest _$ReadStorageObjectsRequestFromJson(
  Map<String, dynamic> json,
) => ReadStorageObjectsRequest(
  objectIds:
      (json['object_ids'] as List<dynamic>?)
          ?.map((e) => ReadStorageObjectId.fromJson(e as Map<String, dynamic>))
          .toList() ??
      [],
);

Map<String, dynamic> _$ReadStorageObjectsRequestToJson(
  ReadStorageObjectsRequest instance,
) => <String, dynamic>{
  'object_ids': instance.objectIds.map((e) => e.toJson()).toList(),
};

Rpc _$RpcFromJson(Map<String, dynamic> json) => Rpc(
  id: json['id'] as String? ?? '',
  payload: json['payload'] as String? ?? '',
  httpKey: json['http_key'] as String? ?? '',
);

Map<String, dynamic> _$RpcToJson(Rpc instance) => <String, dynamic>{
  'id': _emptyStringToNull(instance.id),
  'payload': _emptyStringToNull(instance.payload),
  'http_key': _emptyStringToNull(instance.httpKey),
};

Session _$SessionFromJson(Map<String, dynamic> json) => Session(
  created: json['created'] as bool? ?? false,
  token: json['token'] as String? ?? '',
  refreshToken: json['refresh_token'] as String? ?? '',
);

Map<String, dynamic> _$SessionToJson(Session instance) => <String, dynamic>{
  'created': instance.created,
  'token': _emptyStringToNull(instance.token),
  'refresh_token': _emptyStringToNull(instance.refreshToken),
};

StorageObject _$StorageObjectFromJson(Map<String, dynamic> json) =>
    StorageObject(
      collection: json['collection'] as String? ?? '',
      key: json['key'] as String? ?? '',
      userId: json['user_id'] as String? ?? '',
      value: json['value'] as String? ?? '',
      version: json['version'] as String? ?? '',
      permissionRead: (json['permission_read'] as num?)?.toInt() ?? 0,
      permissionWrite: (json['permission_write'] as num?)?.toInt() ?? 0,
      createTime: json['create_time'] == null
          ? null
          : DateTime.parse(json['create_time'] as String),
      updateTime: json['update_time'] == null
          ? null
          : DateTime.parse(json['update_time'] as String),
    );

Map<String, dynamic> _$StorageObjectToJson(StorageObject instance) =>
    <String, dynamic>{
      'collection': _emptyStringToNull(instance.collection),
      'key': _emptyStringToNull(instance.key),
      'user_id': _emptyStringToNull(instance.userId),
      'value': _emptyStringToNull(instance.value),
      'version': _emptyStringToNull(instance.version),
      'permission_read': instance.permissionRead,
      'permission_write': instance.permissionWrite,
      'create_time': _timestampToJson(instance.createTime),
      'update_time': _timestampToJson(instance.updateTime),
    };

StorageObjectAck _$StorageObjectAckFromJson(Map<String, dynamic> json) =>
    StorageObjectAck(
      collection: json['collection'] as String? ?? '',
      key: json['key'] as String? ?? '',
      version: json['version'] as String? ?? '',
      userId: json['user_id'] as String? ?? '',
      createTime: json['create_time'] == null
          ? null
          : DateTime.parse(json['create_time'] as String),
      updateTime: json['update_time'] == null
          ? null
          : DateTime.parse(json['update_time'] as String),
    );

Map<String, dynamic> _$StorageObjectAckToJson(StorageObjectAck instance) =>
    <String, dynamic>{
      'collection': _emptyStringToNull(instance.collection),
      'key': _emptyStringToNull(instance.key),
      'version': _emptyStringToNull(instance.version),
      'user_id': _emptyStringToNull(instance.userId),
      'create_time': _timestampToJson(instance.createTime),
      'update_time': _timestampToJson(instance.updateTime),
    };

StorageObjectAcks _$StorageObjectAcksFromJson(Map<String, dynamic> json) =>
    StorageObjectAcks(
      acks:
          (json['acks'] as List<dynamic>?)
              ?.map((e) => StorageObjectAck.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );

Map<String, dynamic> _$StorageObjectAcksToJson(StorageObjectAcks instance) =>
    <String, dynamic>{'acks': instance.acks.map((e) => e.toJson()).toList()};

StorageObjects _$StorageObjectsFromJson(Map<String, dynamic> json) =>
    StorageObjects(
      objects:
          (json['objects'] as List<dynamic>?)
              ?.map((e) => StorageObject.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );

Map<String, dynamic> _$StorageObjectsToJson(StorageObjects instance) =>
    <String, dynamic>{
      'objects': instance.objects.map((e) => e.toJson()).toList(),
    };

StorageObjectList _$StorageObjectListFromJson(Map<String, dynamic> json) =>
    StorageObjectList(
      cursor: json['cursor'] as String?,
      objects:
          (json['objects'] as List<dynamic>?)
              ?.map((e) => StorageObject.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );

Map<String, dynamic> _$StorageObjectListToJson(StorageObjectList instance) =>
    <String, dynamic>{
      'cursor': instance.cursor,
      'objects': instance.objects.map((e) => e.toJson()).toList(),
    };

Tournament _$TournamentFromJson(Map<String, dynamic> json) => Tournament(
  id: json['id'] as String? ?? '',
  title: json['title'] as String? ?? '',
  description: json['description'] as String? ?? '',
  category: (json['category'] as num?)?.toInt() ?? 0,
  sortOrder: (json['sort_order'] as num?)?.toInt() ?? 0,
  size: (json['size'] as num?)?.toInt() ?? 0,
  maxSize: (json['max_size'] as num?)?.toInt() ?? 0,
  maxNumScore: (json['max_num_score'] as num?)?.toInt() ?? 0,
  canEnter: json['can_enter'] as bool? ?? false,
  endActive: (json['end_active'] as num?)?.toInt() ?? 0,
  nextReset: (json['next_reset'] as num?)?.toInt() ?? 0,
  metadata: json['metadata'] as String? ?? '',
  createTime: json['create_time'] == null
      ? null
      : DateTime.parse(json['create_time'] as String),
  startTime: json['start_time'] == null
      ? null
      : DateTime.parse(json['start_time'] as String),
  endTime: json['end_time'] == null
      ? null
      : DateTime.parse(json['end_time'] as String),
  duration: (json['duration'] as num?)?.toInt() ?? 0,
  startActive: (json['start_active'] as num?)?.toInt() ?? 0,
  prevReset: (json['prev_reset'] as num?)?.toInt() ?? 0,
  operator_: $enumDecodeNullable(
    _$OperatorEnumMap,
    json['operator'],
    unknownValue: JsonKey.nullForUndefinedEnumValue,
  ),
  authoritative: json['authoritative'] as bool? ?? false,
  joinRequired: json['join_required'] as bool? ?? false,
);

Map<String, dynamic> _$TournamentToJson(Tournament instance) =>
    <String, dynamic>{
      'id': _emptyStringToNull(instance.id),
      'title': _emptyStringToNull(instance.title),
      'description': _emptyStringToNull(instance.description),
      'category': instance.category,
      'sort_order': instance.sortOrder,
      'size': instance.size,
      'max_size': instance.maxSize,
      'max_num_score': instance.maxNumScore,
      'can_enter': instance.canEnter,
      'end_active': instance.endActive,
      'next_reset': instance.nextReset,
      'metadata': _emptyStringToNull(instance.metadata),
      'create_time': _timestampToJson(instance.createTime),
      'start_time': _timestampToJson(instance.startTime),
      'end_time': _timestampToJson(instance.endTime),
      'duration': instance.duration,
      'start_active': instance.startActive,
      'prev_reset': instance.prevReset,
      'operator': instance.operator_?.toJson(),
      'authoritative': instance.authoritative,
      'join_required': instance.joinRequired,
    };

TournamentList _$TournamentListFromJson(Map<String, dynamic> json) =>
    TournamentList(
      cursor: json['cursor'] as String?,
      tournaments:
          (json['tournaments'] as List<dynamic>?)
              ?.map((e) => Tournament.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );

Map<String, dynamic> _$TournamentListToJson(TournamentList instance) =>
    <String, dynamic>{
      'cursor': instance.cursor,
      'tournaments': instance.tournaments.map((e) => e.toJson()).toList(),
    };

TournamentRecordList _$TournamentRecordListFromJson(
  Map<String, dynamic> json,
) => TournamentRecordList(
  nextCursor: json['next_cursor'] as String?,
  prevCursor: json['prev_cursor'] as String?,
  rankCount: json['rank_count'] as String? ?? '0',
  records:
      (json['records'] as List<dynamic>?)
          ?.map((e) => LeaderboardRecord.fromJson(e as Map<String, dynamic>))
          .toList() ??
      [],
  ownerRecords:
      (json['owner_records'] as List<dynamic>?)
          ?.map((e) => LeaderboardRecord.fromJson(e as Map<String, dynamic>))
          .toList() ??
      [],
);

Map<String, dynamic> _$TournamentRecordListToJson(
  TournamentRecordList instance,
) => <String, dynamic>{
  'next_cursor': instance.nextCursor,
  'prev_cursor': instance.prevCursor,
  'rank_count': instance.rankCount,
  'records': instance.records.map((e) => e.toJson()).toList(),
  'owner_records': instance.ownerRecords.map((e) => e.toJson()).toList(),
};

UpdateAccountRequest _$UpdateAccountRequestFromJson(
  Map<String, dynamic> json,
) => UpdateAccountRequest(
  username: json['username'] as String?,
  displayName: json['display_name'] as String?,
  avatarUrl: json['avatar_url'] as String?,
  langTag: json['lang_tag'] as String?,
  location: json['location'] as String?,
  timezone: json['timezone'] as String?,
);

Map<String, dynamic> _$UpdateAccountRequestToJson(
  UpdateAccountRequest instance,
) => <String, dynamic>{
  'username': instance.username,
  'display_name': instance.displayName,
  'avatar_url': instance.avatarUrl,
  'lang_tag': instance.langTag,
  'location': instance.location,
  'timezone': instance.timezone,
};

UpdateGroupRequest _$UpdateGroupRequestFromJson(Map<String, dynamic> json) =>
    UpdateGroupRequest(
      groupId: json['group_id'] as String? ?? '',
      name: json['name'] as String?,
      description: json['description'] as String?,
      langTag: json['lang_tag'] as String?,
      avatarUrl: json['avatar_url'] as String?,
      open: json['open'] as bool?,
    );

Map<String, dynamic> _$UpdateGroupRequestToJson(UpdateGroupRequest instance) =>
    <String, dynamic>{
      'group_id': _emptyStringToNull(instance.groupId),
      'name': instance.name,
      'description': instance.description,
      'lang_tag': instance.langTag,
      'avatar_url': instance.avatarUrl,
      'open': instance.open,
    };

UserGroupListUserGroup _$UserGroupListUserGroupFromJson(
  Map<String, dynamic> json,
) => UserGroupListUserGroup(
  group: json['group'] == null
      ? null
      : Group.fromJson(json['group'] as Map<String, dynamic>),
  state: (json['state'] as num?)?.toInt(),
);

Map<String, dynamic> _$UserGroupListUserGroupToJson(
  UserGroupListUserGroup instance,
) => <String, dynamic>{
  'group': instance.group?.toJson(),
  'state': instance.state,
};

UserGroupList _$UserGroupListFromJson(Map<String, dynamic> json) =>
    UserGroupList(
      cursor: json['cursor'] as String?,
      userGroups:
          (json['user_groups'] as List<dynamic>?)
              ?.map(
                (e) =>
                    UserGroupListUserGroup.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          [],
    );

Map<String, dynamic> _$UserGroupListToJson(UserGroupList instance) =>
    <String, dynamic>{
      'cursor': instance.cursor,
      'user_groups': instance.userGroups.map((e) => e.toJson()).toList(),
    };

Users _$UsersFromJson(Map<String, dynamic> json) => Users(
  users:
      (json['users'] as List<dynamic>?)
          ?.map((e) => User.fromJson(e as Map<String, dynamic>))
          .toList() ??
      [],
);

Map<String, dynamic> _$UsersToJson(Users instance) => <String, dynamic>{
  'users': instance.users.map((e) => e.toJson()).toList(),
};

ValidatePurchaseAppleRequest _$ValidatePurchaseAppleRequestFromJson(
  Map<String, dynamic> json,
) => ValidatePurchaseAppleRequest(
  receipt: json['receipt'] as String? ?? '',
  persist: json['persist'] as bool?,
);

Map<String, dynamic> _$ValidatePurchaseAppleRequestToJson(
  ValidatePurchaseAppleRequest instance,
) => <String, dynamic>{
  'receipt': _emptyStringToNull(instance.receipt),
  'persist': instance.persist,
};

ValidateSubscriptionAppleRequest _$ValidateSubscriptionAppleRequestFromJson(
  Map<String, dynamic> json,
) => ValidateSubscriptionAppleRequest(
  receipt: json['receipt'] as String? ?? '',
  persist: json['persist'] as bool?,
);

Map<String, dynamic> _$ValidateSubscriptionAppleRequestToJson(
  ValidateSubscriptionAppleRequest instance,
) => <String, dynamic>{
  'receipt': _emptyStringToNull(instance.receipt),
  'persist': instance.persist,
};

ValidatePurchaseGoogleRequest _$ValidatePurchaseGoogleRequestFromJson(
  Map<String, dynamic> json,
) => ValidatePurchaseGoogleRequest(
  purchase: json['purchase'] as String? ?? '',
  persist: json['persist'] as bool?,
);

Map<String, dynamic> _$ValidatePurchaseGoogleRequestToJson(
  ValidatePurchaseGoogleRequest instance,
) => <String, dynamic>{
  'purchase': _emptyStringToNull(instance.purchase),
  'persist': instance.persist,
};

ValidateSubscriptionGoogleRequest _$ValidateSubscriptionGoogleRequestFromJson(
  Map<String, dynamic> json,
) => ValidateSubscriptionGoogleRequest(
  receipt: json['receipt'] as String? ?? '',
  persist: json['persist'] as bool?,
);

Map<String, dynamic> _$ValidateSubscriptionGoogleRequestToJson(
  ValidateSubscriptionGoogleRequest instance,
) => <String, dynamic>{
  'receipt': _emptyStringToNull(instance.receipt),
  'persist': instance.persist,
};

ValidatePurchaseHuaweiRequest _$ValidatePurchaseHuaweiRequestFromJson(
  Map<String, dynamic> json,
) => ValidatePurchaseHuaweiRequest(
  purchase: json['purchase'] as String? ?? '',
  signature: json['signature'] as String? ?? '',
  persist: json['persist'] as bool?,
);

Map<String, dynamic> _$ValidatePurchaseHuaweiRequestToJson(
  ValidatePurchaseHuaweiRequest instance,
) => <String, dynamic>{
  'purchase': _emptyStringToNull(instance.purchase),
  'signature': _emptyStringToNull(instance.signature),
  'persist': instance.persist,
};

ValidatePurchaseFacebookInstantRequest
_$ValidatePurchaseFacebookInstantRequestFromJson(Map<String, dynamic> json) =>
    ValidatePurchaseFacebookInstantRequest(
      signedRequest: json['signed_request'] as String? ?? '',
      persist: json['persist'] as bool?,
    );

Map<String, dynamic> _$ValidatePurchaseFacebookInstantRequestToJson(
  ValidatePurchaseFacebookInstantRequest instance,
) => <String, dynamic>{
  'signed_request': _emptyStringToNull(instance.signedRequest),
  'persist': instance.persist,
};

ValidatePurchaseSamsungRequest _$ValidatePurchaseSamsungRequestFromJson(
  Map<String, dynamic> json,
) => ValidatePurchaseSamsungRequest(
  purchaseId: json['purchase_id'] as String? ?? '',
  persist: json['persist'] as bool?,
);

Map<String, dynamic> _$ValidatePurchaseSamsungRequestToJson(
  ValidatePurchaseSamsungRequest instance,
) => <String, dynamic>{
  'purchase_id': _emptyStringToNull(instance.purchaseId),
  'persist': instance.persist,
};

ValidateIAPPurchaseRequest _$ValidateIAPPurchaseRequestFromJson(
  Map<String, dynamic> json,
) => ValidateIAPPurchaseRequest(
  provider: json['provider'] as String? ?? '',
  payload: json['payload'] as Map<String, dynamic>?,
  persist: json['persist'] as bool?,
);

Map<String, dynamic> _$ValidateIAPPurchaseRequestToJson(
  ValidateIAPPurchaseRequest instance,
) => <String, dynamic>{
  'provider': _emptyStringToNull(instance.provider),
  'payload': instance.payload,
  'persist': instance.persist,
};

ValidateIAPSubscriptionRequest _$ValidateIAPSubscriptionRequestFromJson(
  Map<String, dynamic> json,
) => ValidateIAPSubscriptionRequest(
  provider: json['provider'] as String? ?? '',
  payload: json['payload'] as Map<String, dynamic>?,
  persist: json['persist'] as bool?,
);

Map<String, dynamic> _$ValidateIAPSubscriptionRequestToJson(
  ValidateIAPSubscriptionRequest instance,
) => <String, dynamic>{
  'provider': _emptyStringToNull(instance.provider),
  'payload': instance.payload,
  'persist': instance.persist,
};

ValidatedPurchase _$ValidatedPurchaseFromJson(Map<String, dynamic> json) =>
    ValidatedPurchase(
      userId: json['user_id'] as String? ?? '',
      productId: json['product_id'] as String? ?? '',
      transactionId: json['transaction_id'] as String? ?? '',
      store: $enumDecodeNullable(
        _$StoreProviderEnumMap,
        json['store'],
        unknownValue: JsonKey.nullForUndefinedEnumValue,
      ),
      purchaseTime: json['purchase_time'] == null
          ? null
          : DateTime.parse(json['purchase_time'] as String),
      createTime: json['create_time'] == null
          ? null
          : DateTime.parse(json['create_time'] as String),
      updateTime: json['update_time'] == null
          ? null
          : DateTime.parse(json['update_time'] as String),
      refundTime: json['refund_time'] == null
          ? null
          : DateTime.parse(json['refund_time'] as String),
      providerResponse: json['provider_response'] as String? ?? '',
      environment: $enumDecodeNullable(
        _$StoreEnvironmentEnumMap,
        json['environment'],
        unknownValue: JsonKey.nullForUndefinedEnumValue,
      ),
      seenBefore: json['seen_before'] as bool? ?? false,
      provider: json['provider'] as String? ?? '',
    );

Map<String, dynamic> _$ValidatedPurchaseToJson(ValidatedPurchase instance) =>
    <String, dynamic>{
      'user_id': _emptyStringToNull(instance.userId),
      'product_id': _emptyStringToNull(instance.productId),
      'transaction_id': _emptyStringToNull(instance.transactionId),
      'store': instance.store?.toJson(),
      'purchase_time': _timestampToJson(instance.purchaseTime),
      'create_time': _timestampToJson(instance.createTime),
      'update_time': _timestampToJson(instance.updateTime),
      'refund_time': _timestampToJson(instance.refundTime),
      'provider_response': _emptyStringToNull(instance.providerResponse),
      'environment': instance.environment?.toJson(),
      'seen_before': instance.seenBefore,
      'provider': _emptyStringToNull(instance.provider),
    };

const _$StoreProviderEnumMap = {
  StoreProvider.appleAppStore: 0,
  StoreProvider.googlePlayStore: 1,
  StoreProvider.huaweiAppGallery: 2,
  StoreProvider.facebookInstantStore: 3,
  StoreProvider.samsungGalaxyStore: 4,
};

const _$StoreEnvironmentEnumMap = {
  StoreEnvironment.unknown: 0,
  StoreEnvironment.sandbox: 1,
  StoreEnvironment.production: 2,
};

ValidatePurchaseResponse _$ValidatePurchaseResponseFromJson(
  Map<String, dynamic> json,
) => ValidatePurchaseResponse(
  validatedPurchases:
      (json['validated_purchases'] as List<dynamic>?)
          ?.map((e) => ValidatedPurchase.fromJson(e as Map<String, dynamic>))
          .toList() ??
      [],
);

Map<String, dynamic> _$ValidatePurchaseResponseToJson(
  ValidatePurchaseResponse instance,
) => <String, dynamic>{
  'validated_purchases': instance.validatedPurchases
      .map((e) => e.toJson())
      .toList(),
};

ValidatedSubscription _$ValidatedSubscriptionFromJson(
  Map<String, dynamic> json,
) => ValidatedSubscription(
  userId: json['user_id'] as String? ?? '',
  productId: json['product_id'] as String? ?? '',
  originalTransactionId: json['original_transaction_id'] as String? ?? '',
  store: $enumDecodeNullable(
    _$StoreProviderEnumMap,
    json['store'],
    unknownValue: JsonKey.nullForUndefinedEnumValue,
  ),
  purchaseTime: json['purchase_time'] == null
      ? null
      : DateTime.parse(json['purchase_time'] as String),
  createTime: json['create_time'] == null
      ? null
      : DateTime.parse(json['create_time'] as String),
  updateTime: json['update_time'] == null
      ? null
      : DateTime.parse(json['update_time'] as String),
  environment: $enumDecodeNullable(
    _$StoreEnvironmentEnumMap,
    json['environment'],
    unknownValue: JsonKey.nullForUndefinedEnumValue,
  ),
  expiryTime: json['expiry_time'] == null
      ? null
      : DateTime.parse(json['expiry_time'] as String),
  refundTime: json['refund_time'] == null
      ? null
      : DateTime.parse(json['refund_time'] as String),
  providerResponse: json['provider_response'] as String? ?? '',
  providerNotification: json['provider_notification'] as String? ?? '',
  active: json['active'] as bool? ?? false,
  provider: json['provider'] as String? ?? '',
);

Map<String, dynamic> _$ValidatedSubscriptionToJson(
  ValidatedSubscription instance,
) => <String, dynamic>{
  'user_id': _emptyStringToNull(instance.userId),
  'product_id': _emptyStringToNull(instance.productId),
  'original_transaction_id': _emptyStringToNull(instance.originalTransactionId),
  'store': instance.store?.toJson(),
  'purchase_time': _timestampToJson(instance.purchaseTime),
  'create_time': _timestampToJson(instance.createTime),
  'update_time': _timestampToJson(instance.updateTime),
  'environment': instance.environment?.toJson(),
  'expiry_time': _timestampToJson(instance.expiryTime),
  'refund_time': _timestampToJson(instance.refundTime),
  'provider_response': _emptyStringToNull(instance.providerResponse),
  'provider_notification': _emptyStringToNull(instance.providerNotification),
  'active': instance.active,
  'provider': _emptyStringToNull(instance.provider),
};

ValidateSubscriptionResponse _$ValidateSubscriptionResponseFromJson(
  Map<String, dynamic> json,
) => ValidateSubscriptionResponse(
  validatedSubscription: json['validated_subscription'] == null
      ? null
      : ValidatedSubscription.fromJson(
          json['validated_subscription'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$ValidateSubscriptionResponseToJson(
  ValidateSubscriptionResponse instance,
) => <String, dynamic>{
  'validated_subscription': instance.validatedSubscription?.toJson(),
};

ValidateIAPPurchaseResponse _$ValidateIAPPurchaseResponseFromJson(
  Map<String, dynamic> json,
) => ValidateIAPPurchaseResponse(
  purchase:
      (json['purchase'] as List<dynamic>?)
          ?.map((e) => ValidatedPurchase.fromJson(e as Map<String, dynamic>))
          .toList() ??
      [],
);

Map<String, dynamic> _$ValidateIAPPurchaseResponseToJson(
  ValidateIAPPurchaseResponse instance,
) => <String, dynamic>{
  'purchase': instance.purchase.map((e) => e.toJson()).toList(),
};

ValidateIAPSubscriptionResponse _$ValidateIAPSubscriptionResponseFromJson(
  Map<String, dynamic> json,
) => ValidateIAPSubscriptionResponse(
  subscription:
      (json['subscription'] as List<dynamic>?)
          ?.map(
            (e) => ValidatedSubscription.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      [],
);

Map<String, dynamic> _$ValidateIAPSubscriptionResponseToJson(
  ValidateIAPSubscriptionResponse instance,
) => <String, dynamic>{
  'subscription': instance.subscription.map((e) => e.toJson()).toList(),
};

PurchaseList _$PurchaseListFromJson(Map<String, dynamic> json) => PurchaseList(
  cursor: json['cursor'] as String?,
  prevCursor: json['prev_cursor'] as String?,
  validatedPurchases:
      (json['validated_purchases'] as List<dynamic>?)
          ?.map((e) => ValidatedPurchase.fromJson(e as Map<String, dynamic>))
          .toList() ??
      [],
);

Map<String, dynamic> _$PurchaseListToJson(PurchaseList instance) =>
    <String, dynamic>{
      'cursor': instance.cursor,
      'prev_cursor': instance.prevCursor,
      'validated_purchases': instance.validatedPurchases
          .map((e) => e.toJson())
          .toList(),
    };

SubscriptionList _$SubscriptionListFromJson(Map<String, dynamic> json) =>
    SubscriptionList(
      cursor: json['cursor'] as String?,
      prevCursor: json['prev_cursor'] as String?,
      validatedSubscriptions:
          (json['validated_subscriptions'] as List<dynamic>?)
              ?.map(
                (e) =>
                    ValidatedSubscription.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          [],
    );

Map<String, dynamic> _$SubscriptionListToJson(SubscriptionList instance) =>
    <String, dynamic>{
      'cursor': instance.cursor,
      'prev_cursor': instance.prevCursor,
      'validated_subscriptions': instance.validatedSubscriptions
          .map((e) => e.toJson())
          .toList(),
    };

WriteLeaderboardRecordRequestLeaderboardRecordWrite
_$WriteLeaderboardRecordRequestLeaderboardRecordWriteFromJson(
  Map<String, dynamic> json,
) => WriteLeaderboardRecordRequestLeaderboardRecordWrite(
  score: json['score'] as String? ?? '0',
  subscore: json['subscore'] as String?,
  metadata: json['metadata'] as String?,
  operator_: $enumDecodeNullable(
    _$OperatorEnumMap,
    json['operator'],
    unknownValue: JsonKey.nullForUndefinedEnumValue,
  ),
);

Map<String, dynamic>
_$WriteLeaderboardRecordRequestLeaderboardRecordWriteToJson(
  WriteLeaderboardRecordRequestLeaderboardRecordWrite instance,
) => <String, dynamic>{
  'score': instance.score,
  'subscore': instance.subscore,
  'metadata': instance.metadata,
  'operator': instance.operator_?.toJson(),
};

WriteLeaderboardRecordRequest _$WriteLeaderboardRecordRequestFromJson(
  Map<String, dynamic> json,
) => WriteLeaderboardRecordRequest(
  leaderboardId: json['leaderboard_id'] as String? ?? '',
  record: json['record'] == null
      ? null
      : WriteLeaderboardRecordRequestLeaderboardRecordWrite.fromJson(
          json['record'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$WriteLeaderboardRecordRequestToJson(
  WriteLeaderboardRecordRequest instance,
) => <String, dynamic>{
  'leaderboard_id': _emptyStringToNull(instance.leaderboardId),
  'record': instance.record?.toJson(),
};

WriteStorageObject _$WriteStorageObjectFromJson(Map<String, dynamic> json) =>
    WriteStorageObject(
      collection: json['collection'] as String? ?? '',
      key: json['key'] as String? ?? '',
      value: json['value'] as String? ?? '',
      version: json['version'] as String? ?? '',
      permissionRead: (json['permission_read'] as num?)?.toInt(),
      permissionWrite: (json['permission_write'] as num?)?.toInt(),
    );

Map<String, dynamic> _$WriteStorageObjectToJson(WriteStorageObject instance) =>
    <String, dynamic>{
      'collection': _emptyStringToNull(instance.collection),
      'key': _emptyStringToNull(instance.key),
      'value': _emptyStringToNull(instance.value),
      'version': _emptyStringToNull(instance.version),
      'permission_read': instance.permissionRead,
      'permission_write': instance.permissionWrite,
    };

WriteStorageObjectsRequest _$WriteStorageObjectsRequestFromJson(
  Map<String, dynamic> json,
) => WriteStorageObjectsRequest(
  objects:
      (json['objects'] as List<dynamic>?)
          ?.map((e) => WriteStorageObject.fromJson(e as Map<String, dynamic>))
          .toList() ??
      [],
);

Map<String, dynamic> _$WriteStorageObjectsRequestToJson(
  WriteStorageObjectsRequest instance,
) => <String, dynamic>{
  'objects': instance.objects.map((e) => e.toJson()).toList(),
};

WriteTournamentRecordRequestTournamentRecordWrite
_$WriteTournamentRecordRequestTournamentRecordWriteFromJson(
  Map<String, dynamic> json,
) => WriteTournamentRecordRequestTournamentRecordWrite(
  score: json['score'] as String? ?? '0',
  subscore: json['subscore'] as String?,
  metadata: json['metadata'] as String?,
  operator_: $enumDecodeNullable(
    _$OperatorEnumMap,
    json['operator'],
    unknownValue: JsonKey.nullForUndefinedEnumValue,
  ),
);

Map<String, dynamic> _$WriteTournamentRecordRequestTournamentRecordWriteToJson(
  WriteTournamentRecordRequestTournamentRecordWrite instance,
) => <String, dynamic>{
  'score': instance.score,
  'subscore': instance.subscore,
  'metadata': instance.metadata,
  'operator': instance.operator_?.toJson(),
};

WriteTournamentRecordRequest _$WriteTournamentRecordRequestFromJson(
  Map<String, dynamic> json,
) => WriteTournamentRecordRequest(
  tournamentId: json['tournament_id'] as String? ?? '',
  record: json['record'] == null
      ? null
      : WriteTournamentRecordRequestTournamentRecordWrite.fromJson(
          json['record'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$WriteTournamentRecordRequestToJson(
  WriteTournamentRecordRequest instance,
) => <String, dynamic>{
  'tournament_id': _emptyStringToNull(instance.tournamentId),
  'record': instance.record?.toJson(),
};

ListPartiesRequest _$ListPartiesRequestFromJson(Map<String, dynamic> json) =>
    ListPartiesRequest(
      limit: (json['limit'] as num?)?.toInt(),
      open: json['open'] as bool?,
      query: json['query'] as String?,
      cursor: json['cursor'] as String?,
    );

Map<String, dynamic> _$ListPartiesRequestToJson(ListPartiesRequest instance) =>
    <String, dynamic>{
      'limit': instance.limit,
      'open': instance.open,
      'query': instance.query,
      'cursor': instance.cursor,
    };

Party _$PartyFromJson(Map<String, dynamic> json) => Party(
  partyId: json['party_id'] as String? ?? '',
  open: json['open'] as bool? ?? false,
  hidden: json['hidden'] as bool? ?? false,
  maxSize: (json['max_size'] as num?)?.toInt() ?? 0,
  label: json['label'] as String? ?? '',
);

Map<String, dynamic> _$PartyToJson(Party instance) => <String, dynamic>{
  'party_id': _emptyStringToNull(instance.partyId),
  'open': instance.open,
  'hidden': instance.hidden,
  'max_size': instance.maxSize,
  'label': _emptyStringToNull(instance.label),
};

PartyList _$PartyListFromJson(Map<String, dynamic> json) => PartyList(
  cursor: json['cursor'] as String?,
  parties:
      (json['parties'] as List<dynamic>?)
          ?.map((e) => Party.fromJson(e as Map<String, dynamic>))
          .toList() ??
      [],
);

Map<String, dynamic> _$PartyListToJson(PartyList instance) => <String, dynamic>{
  'cursor': instance.cursor,
  'parties': instance.parties.map((e) => e.toJson()).toList(),
};
