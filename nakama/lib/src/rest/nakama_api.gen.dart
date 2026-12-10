
import 'dart:convert';
import 'package:json_annotation/json_annotation.dart';

part 'nakama_api.gen.g.dart';

// Code  generated from the Nakama protos. DO NOT EDIT.

String? _emptyStringToNull(String value) => value.isEmpty ? null : value;

String? _timestampToJson(DateTime? value) => value?.toUtc().toIso8601String();

/// The friendship status.
enum FriendState {
  /// The user is a friend of the current user.
  @JsonValue(0)
  friend,
  /// The current user has sent an invite to the user.
  @JsonValue(1)
  inviteSent,
  /// The current user has received an invite from this user.
  @JsonValue(2)
  inviteReceived,
  /// The current user has blocked this user.
  @JsonValue(3)
  blocked;

  int toJson() => switch (this) {
    FriendState.friend => 0,
    FriendState.inviteSent => 1,
    FriendState.inviteReceived => 2,
    FriendState.blocked => 3,
  };

  @override
  String toString() => '${toJson()}';
}

/// The group role status.
enum GroupUserListGroupUserState {
  /// The user is a superadmin with full control of the group.
  @JsonValue(0)
  superadmin,
  /// The user is an admin with additional privileges.
  @JsonValue(1)
  admin,
  /// The user is a regular member.
  @JsonValue(2)
  member,
  /// The user has requested to join the group
  @JsonValue(3)
  joinRequest;

  int toJson() => switch (this) {
    GroupUserListGroupUserState.superadmin => 0,
    GroupUserListGroupUserState.admin => 1,
    GroupUserListGroupUserState.member => 2,
    GroupUserListGroupUserState.joinRequest => 3,
  };

  @override
  String toString() => '${toJson()}';
}

/// The group role status.
enum UserGroupListUserGroupState {
  /// The user is a superadmin with full control of the group.
  @JsonValue(0)
  superadmin,
  /// The user is an admin with additional privileges.
  @JsonValue(1)
  admin,
  /// The user is a regular member.
  @JsonValue(2)
  member,
  /// The user has requested to join the group
  @JsonValue(3)
  joinRequest;

  int toJson() => switch (this) {
    UserGroupListUserGroupState.superadmin => 0,
    UserGroupListUserGroupState.admin => 1,
    UserGroupListUserGroupState.member => 2,
    UserGroupListUserGroupState.joinRequest => 3,
  };

  @override
  String toString() => '${toJson()}';
}

/// Validation Provider,
enum StoreProvider {
  /// Apple App Store
  @JsonValue(0)
  appleAppStore,
  /// Google Play Store
  @JsonValue(1)
  googlePlayStore,
  /// Huawei App Gallery
  @JsonValue(2)
  huaweiAppGallery,
  /// Facebook Instant Store
  @JsonValue(3)
  facebookInstantStore,
  /// Samsung Galaxy Store
  @JsonValue(4)
  samsungGalaxyStore;

  int toJson() => switch (this) {
    StoreProvider.appleAppStore => 0,
    StoreProvider.googlePlayStore => 1,
    StoreProvider.huaweiAppGallery => 2,
    StoreProvider.facebookInstantStore => 3,
    StoreProvider.samsungGalaxyStore => 4,
  };

  @override
  String toString() => '${toJson()}';
}

/// Environment where a purchase/subscription took place,
enum StoreEnvironment {
  /// Unknown environment.
  @JsonValue(0)
  unknown,
  /// Sandbox/test environment.
  @JsonValue(1)
  sandbox,
  /// Production environment.
  @JsonValue(2)
  production;

  int toJson() => switch (this) {
    StoreEnvironment.unknown => 0,
    StoreEnvironment.sandbox => 1,
    StoreEnvironment.production => 2,
  };

  @override
  String toString() => '${toJson()}';
}

/// Operator that can be used to override the one set in the leaderboard.
enum Operator {
  /// Do not override the leaderboard operator.
  @JsonValue(0)
  noOverride,
  /// Override the leaderboard operator with BEST.
  @JsonValue(1)
  best,
  /// Override the leaderboard operator with SET.
  @JsonValue(2)
  set_,
  /// Override the leaderboard operator with INCREMENT.
  @JsonValue(3)
  increment,
  /// Override the leaderboard operator with DECREMENT.
  @JsonValue(4)
  decrement;

  int toJson() => switch (this) {
    Operator.noOverride => 0,
    Operator.best => 1,
    Operator.set_ => 2,
    Operator.increment => 3,
    Operator.decrement => 4,
  };

  @override
  String toString() => '${toJson()}';
}

/// A user in the server.
@JsonSerializable(explicitToJson: true)
class User{
  const User({
    required this.id,
    required this.username,
    required this.displayName,
    required this.avatarUrl,
    required this.langTag,
    required this.location,
    required this.timezone,
    required this.metadata,
    required this.facebookId,
    required this.googleId,
    required this.gamecenterId,
    required this.steamId,
    required this.online,
    required this.edgeCount,
    required this.createTime,
    required this.updateTime,
    required this.facebookInstantGameId,
    required this.appleId,
  });

  /// The id of the user's account.
  @JsonKey(name:'id', defaultValue: '', toJson: _emptyStringToNull)
  final String id;

  /// The username of the user's account.
  @JsonKey(name:'username', defaultValue: '', toJson: _emptyStringToNull)
  final String username;

  /// The display name of the user.
  @JsonKey(name:'display_name', defaultValue: '', toJson: _emptyStringToNull)
  final String displayName;

  /// A URL for an avatar image.
  @JsonKey(name:'avatar_url', defaultValue: '', toJson: _emptyStringToNull)
  final String avatarUrl;

  /// The language expected to be a tag which follows the BCP-47 spec.
  @JsonKey(name:'lang_tag', defaultValue: '', toJson: _emptyStringToNull)
  final String langTag;

  /// The location set by the user.
  @JsonKey(name:'location', defaultValue: '', toJson: _emptyStringToNull)
  final String location;

  /// The timezone set by the user.
  @JsonKey(name:'timezone', defaultValue: '', toJson: _emptyStringToNull)
  final String timezone;

  /// Additional information stored as a JSON object.
  @JsonKey(name:'metadata', defaultValue: '', toJson: _emptyStringToNull)
  final String metadata;

  /// The Facebook id in the user's account.
  @JsonKey(name:'facebook_id', defaultValue: '', toJson: _emptyStringToNull)
  final String facebookId;

  /// The Google id in the user's account.
  @JsonKey(name:'google_id', defaultValue: '', toJson: _emptyStringToNull)
  final String googleId;

  /// The Apple Game Center in of the user's account.
  @JsonKey(name:'gamecenter_id', defaultValue: '', toJson: _emptyStringToNull)
  final String gamecenterId;

  /// The Steam id in the user's account.
  @JsonKey(name:'steam_id', defaultValue: '', toJson: _emptyStringToNull)
  final String steamId;

  /// Indicates whether the user is currently online.
  @JsonKey(name:'online', defaultValue: false)
  final bool online;

  /// Number of related edges to this user.
  @JsonKey(name:'edge_count', defaultValue: 0)
  final int edgeCount;

  /// The UNIX time (for gRPC clients) or ISO string (for REST clients) when the user was created.
  @JsonKey(name:'create_time', toJson: _timestampToJson)
  final DateTime? createTime;

  /// The UNIX time (for gRPC clients) or ISO string (for REST clients) when the user was last updated.
  @JsonKey(name:'update_time', toJson: _timestampToJson)
  final DateTime? updateTime;

  /// The Facebook Instant Game ID in the user's account.
  @JsonKey(name:'facebook_instant_game_id', defaultValue: '', toJson: _emptyStringToNull)
  final String facebookInstantGameId;

  /// The Apple Sign In ID in the user's account.
  @JsonKey(name:'apple_id', defaultValue: '', toJson: _emptyStringToNull)
  final String appleId;

  factory User.fromJson(Map<String, dynamic> json) =>
    _$UserFromJson(json);

  Map<String, dynamic> toJson() => _$UserToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Send a device to the server. Used with authenticate/link/unlink and user.
@JsonSerializable(explicitToJson: true)
class AccountDevice{
  const AccountDevice({
    required this.id,
    required this.vars,
  });

  /// A device identifier. Should be obtained by a platform-specific device API.
  @JsonKey(name:'id', defaultValue: '', toJson: _emptyStringToNull)
  final String id;

  /// Extra information that will be bundled in the session token.
  @JsonKey(name:'vars', defaultValue: {})
  final Map<String, String> vars;

  factory AccountDevice.fromJson(Map<String, dynamic> json) =>
    _$AccountDeviceFromJson(json);

  Map<String, dynamic> toJson() => _$AccountDeviceToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// A provider identity linked to a user's account.
@JsonSerializable(explicitToJson: true)
class AccountProviderIdentity{
  const AccountProviderIdentity({
    required this.provider,
    required this.providerUserId,
  });

  /// The name the provider was registered under during runtime initialization.
  @JsonKey(name:'provider', defaultValue: '', toJson: _emptyStringToNull)
  final String provider;

  /// The user's ID with that provider.
  @JsonKey(name:'provider_user_id', defaultValue: '', toJson: _emptyStringToNull)
  final String providerUserId;

  factory AccountProviderIdentity.fromJson(Map<String, dynamic> json) =>
    _$AccountProviderIdentityFromJson(json);

  Map<String, dynamic> toJson() => _$AccountProviderIdentityToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// A user with additional account details. Always the current user.
@JsonSerializable(explicitToJson: true)
class Account{
  const Account({
    required this.user,
    required this.wallet,
    required this.email,
    required this.customId,
    required this.verifyTime,
    required this.disableTime,
    required this.devices,
    required this.providers,
  });

  /// The user object.
  @JsonKey(name:'user')
  final User? user;

  /// The user's wallet data.
  @JsonKey(name:'wallet', defaultValue: '', toJson: _emptyStringToNull)
  final String wallet;

  /// The email address of the user.
  @JsonKey(name:'email', defaultValue: '', toJson: _emptyStringToNull)
  final String email;

  /// The custom id in the user's account.
  @JsonKey(name:'custom_id', defaultValue: '', toJson: _emptyStringToNull)
  final String customId;

  /// The UNIX time (for gRPC clients) or ISO string (for REST clients) when the user's email was verified.
  @JsonKey(name:'verify_time', toJson: _timestampToJson)
  final DateTime? verifyTime;

  /// The UNIX time (for gRPC clients) or ISO string (for REST clients) when the user's account was disabled/banned.
  @JsonKey(name:'disable_time', toJson: _timestampToJson)
  final DateTime? disableTime;

  /// The devices which belong to the user's account.
  @JsonKey(name:'devices', defaultValue: [])
  final List<AccountDevice> devices;

  /// The authentication provider identities linked to the user's account.
  @JsonKey(name:'providers', defaultValue: [])
  final List<AccountProviderIdentity> providers;

  factory Account.fromJson(Map<String, dynamic> json) =>
    _$AccountFromJson(json);

  Map<String, dynamic> toJson() => _$AccountToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Obtain a new authentication token using a refresh token.
@JsonSerializable(explicitToJson: true)
class AccountRefresh{
  const AccountRefresh({
    required this.token,
    required this.vars,
  });

  /// Refresh token.
  @JsonKey(name:'token', defaultValue: '', toJson: _emptyStringToNull)
  final String token;

  /// Extra information that will be bundled in the session token.
  @JsonKey(name:'vars', defaultValue: {})
  final Map<String, String> vars;

  factory AccountRefresh.fromJson(Map<String, dynamic> json) =>
    _$AccountRefreshFromJson(json);

  Map<String, dynamic> toJson() => _$AccountRefreshToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Send a Apple Sign In token to the server. Used with authenticate/link/unlink.
@JsonSerializable(explicitToJson: true)
class AccountApple{
  const AccountApple({
    required this.token,
    required this.vars,
  });

  /// The ID token received from Apple to validate.
  @JsonKey(name:'token', defaultValue: '', toJson: _emptyStringToNull)
  final String token;

  /// Extra information that will be bundled in the session token.
  @JsonKey(name:'vars', defaultValue: {})
  final Map<String, String> vars;

  factory AccountApple.fromJson(Map<String, dynamic> json) =>
    _$AccountAppleFromJson(json);

  Map<String, dynamic> toJson() => _$AccountAppleToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Send a custom ID to the server. Used with authenticate/link/unlink.
@JsonSerializable(explicitToJson: true)
class AccountCustom{
  const AccountCustom({
    required this.id,
    required this.vars,
  });

  /// A custom identifier.
  @JsonKey(name:'id', defaultValue: '', toJson: _emptyStringToNull)
  final String id;

  /// Extra information that will be bundled in the session token.
  @JsonKey(name:'vars', defaultValue: {})
  final Map<String, String> vars;

  factory AccountCustom.fromJson(Map<String, dynamic> json) =>
    _$AccountCustomFromJson(json);

  Map<String, dynamic> toJson() => _$AccountCustomToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Send an email with password to the server. Used with authenticate/link/unlink.
@JsonSerializable(explicitToJson: true)
class AccountEmail{
  const AccountEmail({
    required this.email,
    required this.password,
    required this.vars,
  });

  /// A valid RFC-5322 email address.
  @JsonKey(name:'email', defaultValue: '', toJson: _emptyStringToNull)
  final String email;

  /// A password for the user account.
  @JsonKey(name:'password', defaultValue: '', toJson: _emptyStringToNull)
  final String password;

  /// Extra information that will be bundled in the session token.
  @JsonKey(name:'vars', defaultValue: {})
  final Map<String, String> vars;

  factory AccountEmail.fromJson(Map<String, dynamic> json) =>
    _$AccountEmailFromJson(json);

  Map<String, dynamic> toJson() => _$AccountEmailToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Send a Facebook token to the server. Used with authenticate/link/unlink.
@JsonSerializable(explicitToJson: true)
class AccountFacebook{
  const AccountFacebook({
    required this.token,
    required this.vars,
  });

  /// The OAuth token received from Facebook to access their profile API.
  @JsonKey(name:'token', defaultValue: '', toJson: _emptyStringToNull)
  final String token;

  /// Extra information that will be bundled in the session token.
  @JsonKey(name:'vars', defaultValue: {})
  final Map<String, String> vars;

  factory AccountFacebook.fromJson(Map<String, dynamic> json) =>
    _$AccountFacebookFromJson(json);

  Map<String, dynamic> toJson() => _$AccountFacebookToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Send a Facebook Instant Game token to the server. Used with authenticate/link/unlink.
@JsonSerializable(explicitToJson: true)
class AccountFacebookInstantGame{
  const AccountFacebookInstantGame({
    required this.signedPlayerInfo,
    required this.vars,
  });

  /// The OAuth token received from a Facebook Instant Game that may be decoded with the Application Secret (must be available with the nakama configuration)
  @JsonKey(name:'signed_player_info', defaultValue: '', toJson: _emptyStringToNull)
  final String signedPlayerInfo;

  /// Extra information that will be bundled in the session token.
  @JsonKey(name:'vars', defaultValue: {})
  final Map<String, String> vars;

  factory AccountFacebookInstantGame.fromJson(Map<String, dynamic> json) =>
    _$AccountFacebookInstantGameFromJson(json);

  Map<String, dynamic> toJson() => _$AccountFacebookInstantGameToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Send Apple's Game Center account credentials to the server. Used with authenticate/link/unlink.
@JsonSerializable(explicitToJson: true)
class AccountGameCenter{
  const AccountGameCenter({
    required this.playerId,
    required this.bundleId,
    required this.timestampSeconds,
    required this.salt,
    required this.signature,
    required this.publicKeyUrl,
    required this.vars,
  });

  /// Player ID (generated by GameCenter).
  @JsonKey(name:'player_id', defaultValue: '', toJson: _emptyStringToNull)
  final String playerId;

  /// Bundle ID (generated by GameCenter).
  @JsonKey(name:'bundle_id', defaultValue: '', toJson: _emptyStringToNull)
  final String bundleId;

  /// Time since UNIX epoch when the signature was created.
  @JsonKey(name:'timestamp_seconds', defaultValue: '0')
  final String timestampSeconds;

  /// A random "NSString" used to compute the hash and keep it randomized.
  @JsonKey(name:'salt', defaultValue: '', toJson: _emptyStringToNull)
  final String salt;

  /// The verification signature data generated.
  @JsonKey(name:'signature', defaultValue: '', toJson: _emptyStringToNull)
  final String signature;

  /// The URL for the public encryption key.
  @JsonKey(name:'public_key_url', defaultValue: '', toJson: _emptyStringToNull)
  final String publicKeyUrl;

  /// Extra information that will be bundled in the session token.
  @JsonKey(name:'vars', defaultValue: {})
  final Map<String, String> vars;

  factory AccountGameCenter.fromJson(Map<String, dynamic> json) =>
    _$AccountGameCenterFromJson(json);

  Map<String, dynamic> toJson() => _$AccountGameCenterToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Send a Google token to the server. Used with authenticate/link/unlink.
@JsonSerializable(explicitToJson: true)
class AccountGoogle{
  const AccountGoogle({
    required this.token,
    required this.vars,
  });

  /// The OAuth token received from Google to access their profile API.
  @JsonKey(name:'token', defaultValue: '', toJson: _emptyStringToNull)
  final String token;

  /// Extra information that will be bundled in the session token.
  @JsonKey(name:'vars', defaultValue: {})
  final Map<String, String> vars;

  factory AccountGoogle.fromJson(Map<String, dynamic> json) =>
    _$AccountGoogleFromJson(json);

  Map<String, dynamic> toJson() => _$AccountGoogleToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Send credentials for a runtime-registered authentication provider. Used with authenticate/link/unlink.
@JsonSerializable(explicitToJson: true)
class AccountProvider{
  const AccountProvider({
    required this.provider,
    required this.payload,
    required this.vars,
  });

  /// The name the provider was registered under during runtime initialization.
  @JsonKey(name:'provider', defaultValue: '', toJson: _emptyStringToNull)
  final String provider;

  /// Opaque JSON passed through to the registered provider function.
  @JsonKey(name:'payload')
  final Map<String, Object?>? payload;

  /// Extra information that will be bundled in the session token.
  @JsonKey(name:'vars', defaultValue: {})
  final Map<String, String> vars;

  factory AccountProvider.fromJson(Map<String, dynamic> json) =>
    _$AccountProviderFromJson(json);

  Map<String, dynamic> toJson() => _$AccountProviderToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Send a Steam token to the server. Used with authenticate/link/unlink.
@JsonSerializable(explicitToJson: true)
class AccountSteam{
  const AccountSteam({
    required this.token,
    required this.vars,
  });

  /// The account token received from Steam to access their profile API.
  @JsonKey(name:'token', defaultValue: '', toJson: _emptyStringToNull)
  final String token;

  /// Extra information that will be bundled in the session token.
  @JsonKey(name:'vars', defaultValue: {})
  final Map<String, String> vars;

  factory AccountSteam.fromJson(Map<String, dynamic> json) =>
    _$AccountSteamFromJson(json);

  Map<String, dynamic> toJson() => _$AccountSteamToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Add one or more friends to the current user.
@JsonSerializable(explicitToJson: true)
class AddFriendsRequest{
  const AddFriendsRequest({
    this.metadata,
    required this.ids,
    required this.usernames,
  });

  /// Optional metadata to add to friends.
  @JsonKey(name:'metadata')
  final String? metadata;

  /// The account id of a user.
  @JsonKey(name:'ids', defaultValue: [])
  final List<String> ids;

  /// The account username of a user.
  @JsonKey(name:'usernames', defaultValue: [])
  final List<String> usernames;

  factory AddFriendsRequest.fromJson(Map<String, dynamic> json) =>
    _$AddFriendsRequestFromJson(json);

  Map<String, dynamic> toJson() => _$AddFriendsRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Add users to a group.
@JsonSerializable(explicitToJson: true)
class AddGroupUsersRequest{
  const AddGroupUsersRequest({
    required this.groupId,
    required this.userIds,
  });

  /// The group to add users to.
  @JsonKey(name:'group_id', defaultValue: '', toJson: _emptyStringToNull)
  final String groupId;

  /// The users to add.
  @JsonKey(name:'user_ids', defaultValue: [])
  final List<String> userIds;

  factory AddGroupUsersRequest.fromJson(Map<String, dynamic> json) =>
    _$AddGroupUsersRequestFromJson(json);

  Map<String, dynamic> toJson() => _$AddGroupUsersRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Authenticate against the server with a refresh token.
@JsonSerializable(explicitToJson: true)
class SessionRefreshRequest{
  const SessionRefreshRequest({
    required this.token,
    required this.vars,
  });

  /// Refresh token.
  @JsonKey(name:'token', defaultValue: '', toJson: _emptyStringToNull)
  final String token;

  /// Extra information that will be bundled in the session token.
  @JsonKey(name:'vars', defaultValue: {})
  final Map<String, String> vars;

  factory SessionRefreshRequest.fromJson(Map<String, dynamic> json) =>
    _$SessionRefreshRequestFromJson(json);

  Map<String, dynamic> toJson() => _$SessionRefreshRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Log out a session, invalidate a refresh token, or log out all sessions/refresh tokens for a user.
@JsonSerializable(explicitToJson: true)
class SessionLogoutRequest{
  const SessionLogoutRequest({
    required this.token,
    required this.refreshToken,
  });

  /// Session token to log out.
  @JsonKey(name:'token', defaultValue: '', toJson: _emptyStringToNull)
  final String token;

  /// Refresh token to invalidate.
  @JsonKey(name:'refresh_token', defaultValue: '', toJson: _emptyStringToNull)
  final String refreshToken;

  factory SessionLogoutRequest.fromJson(Map<String, dynamic> json) =>
    _$SessionLogoutRequestFromJson(json);

  Map<String, dynamic> toJson() => _$SessionLogoutRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Authenticate against the server with Apple Sign In.
@JsonSerializable(explicitToJson: true)
class AuthenticateAppleRequest{
  const AuthenticateAppleRequest({
    required this.account,
    this.create,
    required this.username,
    this.importEmail,
  });

  /// The Apple account details.
  @JsonKey(name:'account')
  final AccountApple? account;

  /// Register the account if the user does not already exist.
  @JsonKey(name:'create')
  final bool? create;

  /// Set the username on the account at register. Must be unique.
  @JsonKey(name:'username', defaultValue: '', toJson: _emptyStringToNull)
  final String username;

  /// Import an email coming from the provider, if available, and if no other email is already set.
  @JsonKey(name:'import_email')
  final bool? importEmail;

  factory AuthenticateAppleRequest.fromJson(Map<String, dynamic> json) =>
    _$AuthenticateAppleRequestFromJson(json);

  Map<String, dynamic> toJson() => _$AuthenticateAppleRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Authenticate against the server with a custom ID.
@JsonSerializable(explicitToJson: true)
class AuthenticateCustomRequest{
  const AuthenticateCustomRequest({
    required this.account,
    this.create,
    required this.username,
  });

  /// The custom account details.
  @JsonKey(name:'account')
  final AccountCustom? account;

  /// Register the account if the user does not already exist.
  @JsonKey(name:'create')
  final bool? create;

  /// Set the username on the account at register. Must be unique.
  @JsonKey(name:'username', defaultValue: '', toJson: _emptyStringToNull)
  final String username;

  factory AuthenticateCustomRequest.fromJson(Map<String, dynamic> json) =>
    _$AuthenticateCustomRequestFromJson(json);

  Map<String, dynamic> toJson() => _$AuthenticateCustomRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Authenticate against the server with a device ID.
@JsonSerializable(explicitToJson: true)
class AuthenticateDeviceRequest{
  const AuthenticateDeviceRequest({
    required this.account,
    this.create,
    required this.username,
  });

  /// The device account details.
  @JsonKey(name:'account')
  final AccountDevice? account;

  /// Register the account if the user does not already exist.
  @JsonKey(name:'create')
  final bool? create;

  /// Set the username on the account at register. Must be unique.
  @JsonKey(name:'username', defaultValue: '', toJson: _emptyStringToNull)
  final String username;

  factory AuthenticateDeviceRequest.fromJson(Map<String, dynamic> json) =>
    _$AuthenticateDeviceRequestFromJson(json);

  Map<String, dynamic> toJson() => _$AuthenticateDeviceRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Authenticate against the server with email+password.
@JsonSerializable(explicitToJson: true)
class AuthenticateEmailRequest{
  const AuthenticateEmailRequest({
    required this.account,
    this.create,
    required this.username,
  });

  /// The email account details.
  @JsonKey(name:'account')
  final AccountEmail? account;

  /// Register the account if the user does not already exist.
  @JsonKey(name:'create')
  final bool? create;

  /// Set the username on the account at register. Must be unique.
  @JsonKey(name:'username', defaultValue: '', toJson: _emptyStringToNull)
  final String username;

  factory AuthenticateEmailRequest.fromJson(Map<String, dynamic> json) =>
    _$AuthenticateEmailRequestFromJson(json);

  Map<String, dynamic> toJson() => _$AuthenticateEmailRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Authenticate against the server with Facebook.
@JsonSerializable(explicitToJson: true)
class AuthenticateFacebookRequest{
  const AuthenticateFacebookRequest({
    required this.account,
    this.create,
    required this.username,
    this.sync,
    this.importEmail,
  });

  /// The Facebook account details.
  @JsonKey(name:'account')
  final AccountFacebook? account;

  /// Register the account if the user does not already exist.
  @JsonKey(name:'create')
  final bool? create;

  /// Set the username on the account at register. Must be unique.
  @JsonKey(name:'username', defaultValue: '', toJson: _emptyStringToNull)
  final String username;

  /// Import Facebook friends for the user.
  @JsonKey(name:'sync')
  final bool? sync;

  /// Import an email coming from the provider, if available, and if no other email is already set.
  @JsonKey(name:'import_email')
  final bool? importEmail;

  factory AuthenticateFacebookRequest.fromJson(Map<String, dynamic> json) =>
    _$AuthenticateFacebookRequestFromJson(json);

  Map<String, dynamic> toJson() => _$AuthenticateFacebookRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Authenticate against the server with Facebook Instant Game token.
@JsonSerializable(explicitToJson: true)
class AuthenticateFacebookInstantGameRequest{
  const AuthenticateFacebookInstantGameRequest({
    required this.account,
    this.create,
    required this.username,
  });

  /// The Facebook Instant Game account details.
  @JsonKey(name:'account')
  final AccountFacebookInstantGame? account;

  /// Register the account if the user does not already exist.
  @JsonKey(name:'create')
  final bool? create;

  /// Set the username on the account at register. Must be unique.
  @JsonKey(name:'username', defaultValue: '', toJson: _emptyStringToNull)
  final String username;

  factory AuthenticateFacebookInstantGameRequest.fromJson(Map<String, dynamic> json) =>
    _$AuthenticateFacebookInstantGameRequestFromJson(json);

  Map<String, dynamic> toJson() => _$AuthenticateFacebookInstantGameRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Authenticate against the server with Apple's Game Center.
@JsonSerializable(explicitToJson: true)
class AuthenticateGameCenterRequest{
  const AuthenticateGameCenterRequest({
    required this.account,
    this.create,
    required this.username,
  });

  /// The Game Center account details.
  @JsonKey(name:'account')
  final AccountGameCenter? account;

  /// Register the account if the user does not already exist.
  @JsonKey(name:'create')
  final bool? create;

  /// Set the username on the account at register. Must be unique.
  @JsonKey(name:'username', defaultValue: '', toJson: _emptyStringToNull)
  final String username;

  factory AuthenticateGameCenterRequest.fromJson(Map<String, dynamic> json) =>
    _$AuthenticateGameCenterRequestFromJson(json);

  Map<String, dynamic> toJson() => _$AuthenticateGameCenterRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Authenticate against the server with Google.
@JsonSerializable(explicitToJson: true)
class AuthenticateGoogleRequest{
  const AuthenticateGoogleRequest({
    required this.account,
    this.create,
    required this.username,
    this.importEmail,
  });

  /// The Google account details.
  @JsonKey(name:'account')
  final AccountGoogle? account;

  /// Register the account if the user does not already exist.
  @JsonKey(name:'create')
  final bool? create;

  /// Set the username on the account at register. Must be unique.
  @JsonKey(name:'username', defaultValue: '', toJson: _emptyStringToNull)
  final String username;

  /// Import an email coming from the provider, if available, and if no other email is already set.
  @JsonKey(name:'import_email')
  final bool? importEmail;

  factory AuthenticateGoogleRequest.fromJson(Map<String, dynamic> json) =>
    _$AuthenticateGoogleRequestFromJson(json);

  Map<String, dynamic> toJson() => _$AuthenticateGoogleRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Authenticate against the server with a runtime-registered provider.
@JsonSerializable(explicitToJson: true)
class AuthenticateRequest{
  const AuthenticateRequest({
    required this.account,
    this.create,
    required this.username,
  });

  /// The provider account details.
  @JsonKey(name:'account')
  final AccountProvider? account;

  /// Register the account if the user does not already exist.
  @JsonKey(name:'create')
  final bool? create;

  /// Set the username on the account at register. Must be unique.
  @JsonKey(name:'username', defaultValue: '', toJson: _emptyStringToNull)
  final String username;

  factory AuthenticateRequest.fromJson(Map<String, dynamic> json) =>
    _$AuthenticateRequestFromJson(json);

  Map<String, dynamic> toJson() => _$AuthenticateRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Authenticate against the server with Steam.
@JsonSerializable(explicitToJson: true)
class AuthenticateSteamRequest{
  const AuthenticateSteamRequest({
    required this.account,
    this.create,
    required this.username,
    this.sync,
  });

  /// The Steam account details.
  @JsonKey(name:'account')
  final AccountSteam? account;

  /// Register the account if the user does not already exist.
  @JsonKey(name:'create')
  final bool? create;

  /// Set the username on the account at register. Must be unique.
  @JsonKey(name:'username', defaultValue: '', toJson: _emptyStringToNull)
  final String username;

  /// Import Steam friends for the user.
  @JsonKey(name:'sync')
  final bool? sync;

  factory AuthenticateSteamRequest.fromJson(Map<String, dynamic> json) =>
    _$AuthenticateSteamRequestFromJson(json);

  Map<String, dynamic> toJson() => _$AuthenticateSteamRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Ban users from a group.
@JsonSerializable(explicitToJson: true)
class BanGroupUsersRequest{
  const BanGroupUsersRequest({
    required this.groupId,
    required this.userIds,
  });

  /// The group to ban users from.
  @JsonKey(name:'group_id', defaultValue: '', toJson: _emptyStringToNull)
  final String groupId;

  /// The users to ban.
  @JsonKey(name:'user_ids', defaultValue: [])
  final List<String> userIds;

  factory BanGroupUsersRequest.fromJson(Map<String, dynamic> json) =>
    _$BanGroupUsersRequestFromJson(json);

  Map<String, dynamic> toJson() => _$BanGroupUsersRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Block one or more friends for the current user.
@JsonSerializable(explicitToJson: true)
class BlockFriendsRequest{
  const BlockFriendsRequest({
    required this.ids,
    required this.usernames,
  });

  /// The account id of a user.
  @JsonKey(name:'ids', defaultValue: [])
  final List<String> ids;

  /// The account username of a user.
  @JsonKey(name:'usernames', defaultValue: [])
  final List<String> usernames;

  factory BlockFriendsRequest.fromJson(Map<String, dynamic> json) =>
    _$BlockFriendsRequestFromJson(json);

  Map<String, dynamic> toJson() => _$BlockFriendsRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// A message sent on a channel.
@JsonSerializable(explicitToJson: true)
class ChannelMessage{
  const ChannelMessage({
    required this.channelId,
    required this.messageId,
    this.code,
    required this.senderId,
    required this.username,
    required this.content,
    required this.createTime,
    required this.updateTime,
    this.persistent,
    required this.roomName,
    required this.groupId,
    required this.userIdOne,
    required this.userIdTwo,
  });

  /// The channel this message belongs to.
  @JsonKey(name:'channel_id', defaultValue: '', toJson: _emptyStringToNull)
  final String channelId;

  /// The unique ID of this message.
  @JsonKey(name:'message_id', defaultValue: '', toJson: _emptyStringToNull)
  final String messageId;

  /// The code representing a message type or category.
  @JsonKey(name:'code')
  final int? code;

  /// Message sender, usually a user ID.
  @JsonKey(name:'sender_id', defaultValue: '', toJson: _emptyStringToNull)
  final String senderId;

  /// The username of the message sender, if any.
  @JsonKey(name:'username', defaultValue: '', toJson: _emptyStringToNull)
  final String username;

  /// The content payload.
  @JsonKey(name:'content', defaultValue: '', toJson: _emptyStringToNull)
  final String content;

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

  factory ChannelMessage.fromJson(Map<String, dynamic> json) =>
    _$ChannelMessageFromJson(json);

  Map<String, dynamic> toJson() => _$ChannelMessageToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// A list of channel messages, usually a result of a list operation.
@JsonSerializable(explicitToJson: true)
class ChannelMessageList{
  const ChannelMessageList({
    this.nextCursor,
    this.prevCursor,
    this.cacheableCursor,
    required this.messages,
  });

  /// The cursor to send when retrieving the next page, if any.
  @JsonKey(name:'next_cursor')
  final String? nextCursor;

  /// The cursor to send when retrieving the previous page, if any.
  @JsonKey(name:'prev_cursor')
  final String? prevCursor;

  /// Cacheable cursor to list newer messages. Durable and designed to be stored, unlike next/prev cursors.
  @JsonKey(name:'cacheable_cursor')
  final String? cacheableCursor;

  /// A list of messages.
  @JsonKey(name:'messages', defaultValue: [])
  final List<ChannelMessage> messages;

  factory ChannelMessageList.fromJson(Map<String, dynamic> json) =>
    _$ChannelMessageListFromJson(json);

  Map<String, dynamic> toJson() => _$ChannelMessageListToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Create a group with the current user as owner.
@JsonSerializable(explicitToJson: true)
class CreateGroupRequest{
  const CreateGroupRequest({
    required this.name,
    required this.description,
    required this.langTag,
    required this.avatarUrl,
    required this.open,
    required this.maxCount,
  });

  /// A unique name for the group.
  @JsonKey(name:'name', defaultValue: '', toJson: _emptyStringToNull)
  final String name;

  /// A description for the group.
  @JsonKey(name:'description', defaultValue: '', toJson: _emptyStringToNull)
  final String description;

  /// The language expected to be a tag which follows the BCP-47 spec.
  @JsonKey(name:'lang_tag', defaultValue: '', toJson: _emptyStringToNull)
  final String langTag;

  /// A URL for an avatar image.
  @JsonKey(name:'avatar_url', defaultValue: '', toJson: _emptyStringToNull)
  final String avatarUrl;

  /// Mark a group as open or not where only admins can accept members.
  @JsonKey(name:'open', defaultValue: false)
  final bool open;

  /// Maximum number of group members.
  @JsonKey(name:'max_count', defaultValue: 0)
  final int maxCount;

  factory CreateGroupRequest.fromJson(Map<String, dynamic> json) =>
    _$CreateGroupRequestFromJson(json);

  Map<String, dynamic> toJson() => _$CreateGroupRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Delete one or more friends for the current user.
@JsonSerializable(explicitToJson: true)
class DeleteFriendsRequest{
  const DeleteFriendsRequest({
    required this.ids,
    required this.usernames,
  });

  /// The account id of a user.
  @JsonKey(name:'ids', defaultValue: [])
  final List<String> ids;

  /// The account username of a user.
  @JsonKey(name:'usernames', defaultValue: [])
  final List<String> usernames;

  factory DeleteFriendsRequest.fromJson(Map<String, dynamic> json) =>
    _$DeleteFriendsRequestFromJson(json);

  Map<String, dynamic> toJson() => _$DeleteFriendsRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Delete a group the user has access to.
@JsonSerializable(explicitToJson: true)
class DeleteGroupRequest{
  const DeleteGroupRequest({
    required this.groupId,
  });

  /// The id of a group.
  @JsonKey(name:'group_id', defaultValue: '', toJson: _emptyStringToNull)
  final String groupId;

  factory DeleteGroupRequest.fromJson(Map<String, dynamic> json) =>
    _$DeleteGroupRequestFromJson(json);

  Map<String, dynamic> toJson() => _$DeleteGroupRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Delete a leaderboard record.
@JsonSerializable(explicitToJson: true)
class DeleteLeaderboardRecordRequest{
  const DeleteLeaderboardRecordRequest({
    required this.leaderboardId,
  });

  /// The leaderboard ID to delete from.
  @JsonKey(name:'leaderboard_id', defaultValue: '', toJson: _emptyStringToNull)
  final String leaderboardId;

  factory DeleteLeaderboardRecordRequest.fromJson(Map<String, dynamic> json) =>
    _$DeleteLeaderboardRecordRequestFromJson(json);

  Map<String, dynamic> toJson() => _$DeleteLeaderboardRecordRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Delete one or more notifications for the current user.
@JsonSerializable(explicitToJson: true)
class DeleteNotificationsRequest{
  const DeleteNotificationsRequest({
    required this.ids,
  });

  /// The id of notifications.
  @JsonKey(name:'ids', defaultValue: [])
  final List<String> ids;

  factory DeleteNotificationsRequest.fromJson(Map<String, dynamic> json) =>
    _$DeleteNotificationsRequestFromJson(json);

  Map<String, dynamic> toJson() => _$DeleteNotificationsRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Delete a leaderboard record.
@JsonSerializable(explicitToJson: true)
class DeleteTournamentRecordRequest{
  const DeleteTournamentRecordRequest({
    required this.tournamentId,
  });

  /// The tournament ID to delete from.
  @JsonKey(name:'tournament_id', defaultValue: '', toJson: _emptyStringToNull)
  final String tournamentId;

  factory DeleteTournamentRecordRequest.fromJson(Map<String, dynamic> json) =>
    _$DeleteTournamentRecordRequestFromJson(json);

  Map<String, dynamic> toJson() => _$DeleteTournamentRecordRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Storage objects to delete.
@JsonSerializable(explicitToJson: true)
class DeleteStorageObjectId{
  const DeleteStorageObjectId({
    required this.collection,
    required this.key,
    required this.version,
  });

  /// The collection which stores the object.
  @JsonKey(name:'collection', defaultValue: '', toJson: _emptyStringToNull)
  final String collection;

  /// The key of the object within the collection.
  @JsonKey(name:'key', defaultValue: '', toJson: _emptyStringToNull)
  final String key;

  /// The version hash of the object.
  @JsonKey(name:'version', defaultValue: '', toJson: _emptyStringToNull)
  final String version;

  factory DeleteStorageObjectId.fromJson(Map<String, dynamic> json) =>
    _$DeleteStorageObjectIdFromJson(json);

  Map<String, dynamic> toJson() => _$DeleteStorageObjectIdToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Batch delete storage objects.
@JsonSerializable(explicitToJson: true)
class DeleteStorageObjectsRequest{
  const DeleteStorageObjectsRequest({
    required this.objectIds,
  });

  /// Batch of storage objects.
  @JsonKey(name:'object_ids', defaultValue: [])
  final List<DeleteStorageObjectId> objectIds;

  factory DeleteStorageObjectsRequest.fromJson(Map<String, dynamic> json) =>
    _$DeleteStorageObjectsRequestFromJson(json);

  Map<String, dynamic> toJson() => _$DeleteStorageObjectsRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Represents an event to be passed through the server to registered event handlers.
@JsonSerializable(explicitToJson: true)
class Event{
  const Event({
    required this.name,
    required this.timestamp,
    required this.external_,
    required this.properties,
  });

  /// An event name, type, category, or identifier.
  @JsonKey(name:'name', defaultValue: '', toJson: _emptyStringToNull)
  final String name;

  /// The time when the event was triggered.
  @JsonKey(name:'timestamp', toJson: _timestampToJson)
  final DateTime? timestamp;

  /// True if the event came directly from a client call, false otherwise.
  @JsonKey(name:'external', defaultValue: false)
  final bool external_;

  /// Arbitrary event property values.
  @JsonKey(name:'properties', defaultValue: {})
  final Map<String, String> properties;

  factory Event.fromJson(Map<String, dynamic> json) =>
    _$EventFromJson(json);

  Map<String, dynamic> toJson() => _$EventToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// A friend of a user.
@JsonSerializable(explicitToJson: true)
class Friend{
  const Friend({
    required this.user,
    this.state,
    required this.updateTime,
    required this.metadata,
  });

  /// The user object.
  @JsonKey(name:'user')
  final User? user;

  /// The friend status.
  @JsonKey(name:'state')
  final int? state;

  /// Time of the latest relationship update.
  @JsonKey(name:'update_time', toJson: _timestampToJson)
  final DateTime? updateTime;

  /// Metadata.
  @JsonKey(name:'metadata', defaultValue: '', toJson: _emptyStringToNull)
  final String metadata;

  factory Friend.fromJson(Map<String, dynamic> json) =>
    _$FriendFromJson(json);

  Map<String, dynamic> toJson() => _$FriendToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// A collection of zero or more friends of the user.
@JsonSerializable(explicitToJson: true)
class FriendList{
  const FriendList({
    this.cursor,
    required this.friends,
  });

  /// Cursor for the next page of results, if any.
  @JsonKey(name:'cursor')
  final String? cursor;

  /// The Friend objects.
  @JsonKey(name:'friends', defaultValue: [])
  final List<Friend> friends;

  factory FriendList.fromJson(Map<String, dynamic> json) =>
    _$FriendListFromJson(json);

  Map<String, dynamic> toJson() => _$FriendListToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// A friend of a friend.
@JsonSerializable(explicitToJson: true)
class FriendsOfFriendsListFriendOfFriend{
  const FriendsOfFriendsListFriendOfFriend({
    required this.referrer,
    required this.user,
  });

  /// The user who referred its friend.
  @JsonKey(name:'referrer', defaultValue: '', toJson: _emptyStringToNull)
  final String referrer;

  /// User.
  @JsonKey(name:'user')
  final User? user;

  factory FriendsOfFriendsListFriendOfFriend.fromJson(Map<String, dynamic> json) =>
    _$FriendsOfFriendsListFriendOfFriendFromJson(json);

  Map<String, dynamic> toJson() => _$FriendsOfFriendsListFriendOfFriendToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// A List of friends of friends
@JsonSerializable(explicitToJson: true)
class FriendsOfFriendsList{
  const FriendsOfFriendsList({
    this.cursor,
    required this.friendsOfFriends,
  });

  /// Cursor for the next page of results, if any.
  @JsonKey(name:'cursor')
  final String? cursor;

  /// User friends of friends.
  @JsonKey(name:'friends_of_friends', defaultValue: [])
  final List<FriendsOfFriendsListFriendOfFriend> friendsOfFriends;

  factory FriendsOfFriendsList.fromJson(Map<String, dynamic> json) =>
    _$FriendsOfFriendsListFromJson(json);

  Map<String, dynamic> toJson() => _$FriendsOfFriendsListToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Fetch a batch of zero or more users from the server.
@JsonSerializable(explicitToJson: true)
class GetUsersRequest{
  const GetUsersRequest({
    required this.ids,
    required this.usernames,
    required this.facebookIds,
  });

  /// The account id of a user.
  @JsonKey(name:'ids', defaultValue: [])
  final List<String> ids;

  /// The account username of a user.
  @JsonKey(name:'usernames', defaultValue: [])
  final List<String> usernames;

  /// The Facebook ID of a user.
  @JsonKey(name:'facebook_ids', defaultValue: [])
  final List<String> facebookIds;

  factory GetUsersRequest.fromJson(Map<String, dynamic> json) =>
    _$GetUsersRequestFromJson(json);

  Map<String, dynamic> toJson() => _$GetUsersRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Fetch a subscription by product id.
@JsonSerializable(explicitToJson: true)
class GetSubscriptionRequest{
  const GetSubscriptionRequest({
    required this.productId,
  });

  /// Product id of the subscription
  @JsonKey(name:'product_id', defaultValue: '', toJson: _emptyStringToNull)
  final String productId;

  factory GetSubscriptionRequest.fromJson(Map<String, dynamic> json) =>
    _$GetSubscriptionRequestFromJson(json);

  Map<String, dynamic> toJson() => _$GetSubscriptionRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// A group in the server.
@JsonSerializable(explicitToJson: true)
class Group{
  const Group({
    required this.id,
    required this.creatorId,
    required this.name,
    required this.description,
    required this.langTag,
    required this.metadata,
    required this.avatarUrl,
    this.open,
    required this.edgeCount,
    required this.maxCount,
    required this.createTime,
    required this.updateTime,
  });

  /// The id of a group.
  @JsonKey(name:'id', defaultValue: '', toJson: _emptyStringToNull)
  final String id;

  /// The id of the user who created the group.
  @JsonKey(name:'creator_id', defaultValue: '', toJson: _emptyStringToNull)
  final String creatorId;

  /// The unique name of the group.
  @JsonKey(name:'name', defaultValue: '', toJson: _emptyStringToNull)
  final String name;

  /// A description for the group.
  @JsonKey(name:'description', defaultValue: '', toJson: _emptyStringToNull)
  final String description;

  /// The language expected to be a tag which follows the BCP-47 spec.
  @JsonKey(name:'lang_tag', defaultValue: '', toJson: _emptyStringToNull)
  final String langTag;

  /// Additional information stored as a JSON object.
  @JsonKey(name:'metadata', defaultValue: '', toJson: _emptyStringToNull)
  final String metadata;

  /// A URL for an avatar image.
  @JsonKey(name:'avatar_url', defaultValue: '', toJson: _emptyStringToNull)
  final String avatarUrl;

  /// Anyone can join open groups, otherwise only admins can accept members.
  @JsonKey(name:'open')
  final bool? open;

  /// The current count of all members in the group.
  @JsonKey(name:'edge_count', defaultValue: 0)
  final int edgeCount;

  /// The maximum number of members allowed.
  @JsonKey(name:'max_count', defaultValue: 0)
  final int maxCount;

  /// The UNIX time (for gRPC clients) or ISO string (for REST clients) when the group was created.
  @JsonKey(name:'create_time', toJson: _timestampToJson)
  final DateTime? createTime;

  /// The UNIX time (for gRPC clients) or ISO string (for REST clients) when the group was last updated.
  @JsonKey(name:'update_time', toJson: _timestampToJson)
  final DateTime? updateTime;

  factory Group.fromJson(Map<String, dynamic> json) =>
    _$GroupFromJson(json);

  Map<String, dynamic> toJson() => _$GroupToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// One or more groups returned from a listing operation.
@JsonSerializable(explicitToJson: true)
class GroupList{
  const GroupList({
    this.cursor,
    required this.groups,
  });

  /// A cursor used to get the next page.
  @JsonKey(name:'cursor')
  final String? cursor;

  /// One or more groups.
  @JsonKey(name:'groups', defaultValue: [])
  final List<Group> groups;

  factory GroupList.fromJson(Map<String, dynamic> json) =>
    _$GroupListFromJson(json);

  Map<String, dynamic> toJson() => _$GroupListToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// A single user-role pair.
@JsonSerializable(explicitToJson: true)
class GroupUserListGroupUser{
  const GroupUserListGroupUser({
    required this.user,
    this.state,
  });

  /// User.
  @JsonKey(name:'user')
  final User? user;

  /// Their relationship to the group.
  @JsonKey(name:'state')
  final int? state;

  factory GroupUserListGroupUser.fromJson(Map<String, dynamic> json) =>
    _$GroupUserListGroupUserFromJson(json);

  Map<String, dynamic> toJson() => _$GroupUserListGroupUserToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// A list of users belonging to a group, along with their role.
@JsonSerializable(explicitToJson: true)
class GroupUserList{
  const GroupUserList({
    this.cursor,
    required this.groupUsers,
  });

  /// Cursor for the next page of results, if any.
  @JsonKey(name:'cursor')
  final String? cursor;

  /// User-role pairs for a group.
  @JsonKey(name:'group_users', defaultValue: [])
  final List<GroupUserListGroupUser> groupUsers;

  factory GroupUserList.fromJson(Map<String, dynamic> json) =>
    _$GroupUserListFromJson(json);

  Map<String, dynamic> toJson() => _$GroupUserListToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Import Facebook friends into the current user's account.
@JsonSerializable(explicitToJson: true)
class ImportFacebookFriendsRequest{
  const ImportFacebookFriendsRequest({
    required this.account,
    this.reset,
  });

  /// The Facebook account details.
  @JsonKey(name:'account')
  final AccountFacebook? account;

  /// Reset the current user's friends list.
  @JsonKey(name:'reset')
  final bool? reset;

  factory ImportFacebookFriendsRequest.fromJson(Map<String, dynamic> json) =>
    _$ImportFacebookFriendsRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ImportFacebookFriendsRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Import Facebook friends into the current user's account.
@JsonSerializable(explicitToJson: true)
class ImportSteamFriendsRequest{
  const ImportSteamFriendsRequest({
    required this.account,
    this.reset,
  });

  /// The Facebook account details.
  @JsonKey(name:'account')
  final AccountSteam? account;

  /// Reset the current user's friends list.
  @JsonKey(name:'reset')
  final bool? reset;

  factory ImportSteamFriendsRequest.fromJson(Map<String, dynamic> json) =>
    _$ImportSteamFriendsRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ImportSteamFriendsRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Immediately join an open group, or request to join a closed one.
@JsonSerializable(explicitToJson: true)
class JoinGroupRequest{
  const JoinGroupRequest({
    required this.groupId,
  });

  /// The group ID to join. The group must already exist.
  @JsonKey(name:'group_id', defaultValue: '', toJson: _emptyStringToNull)
  final String groupId;

  factory JoinGroupRequest.fromJson(Map<String, dynamic> json) =>
    _$JoinGroupRequestFromJson(json);

  Map<String, dynamic> toJson() => _$JoinGroupRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// The request to join a tournament.
@JsonSerializable(explicitToJson: true)
class JoinTournamentRequest{
  const JoinTournamentRequest({
    required this.tournamentId,
  });

  /// The ID of the tournament to join. The tournament must already exist.
  @JsonKey(name:'tournament_id', defaultValue: '', toJson: _emptyStringToNull)
  final String tournamentId;

  factory JoinTournamentRequest.fromJson(Map<String, dynamic> json) =>
    _$JoinTournamentRequestFromJson(json);

  Map<String, dynamic> toJson() => _$JoinTournamentRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Kick a set of users from a group.
@JsonSerializable(explicitToJson: true)
class KickGroupUsersRequest{
  const KickGroupUsersRequest({
    required this.groupId,
    required this.userIds,
  });

  /// The group ID to kick from.
  @JsonKey(name:'group_id', defaultValue: '', toJson: _emptyStringToNull)
  final String groupId;

  /// The users to kick.
  @JsonKey(name:'user_ids', defaultValue: [])
  final List<String> userIds;

  factory KickGroupUsersRequest.fromJson(Map<String, dynamic> json) =>
    _$KickGroupUsersRequestFromJson(json);

  Map<String, dynamic> toJson() => _$KickGroupUsersRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// A leaderboard on the server.
@JsonSerializable(explicitToJson: true)
class Leaderboard{
  const Leaderboard({
    required this.id,
    required this.sortOrder,
    required this.operator_,
    required this.prevReset,
    required this.nextReset,
    required this.metadata,
    required this.createTime,
    required this.authoritative,
  });

  /// The ID of the leaderboard.
  @JsonKey(name:'id', defaultValue: '', toJson: _emptyStringToNull)
  final String id;

  /// ASC(0) or DESC(1) sort mode of scores in the leaderboard.
  @JsonKey(name:'sort_order', defaultValue: 0)
  final int sortOrder;

  /// BEST, SET, INCREMENT or DECREMENT operator mode of the leaderboard.
  @JsonKey(name:'operator', unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
  final Operator? operator_;

  /// The UNIX time when the leaderboard was previously reset. A computed value.
  @JsonKey(name:'prev_reset', defaultValue: 0)
  final int prevReset;

  /// The UNIX time when the leaderboard is next playable. A computed value.
  @JsonKey(name:'next_reset', defaultValue: 0)
  final int nextReset;

  /// Additional information stored as a JSON object.
  @JsonKey(name:'metadata', defaultValue: '', toJson: _emptyStringToNull)
  final String metadata;

  /// The UNIX time (for gRPC clients) or ISO string (for REST clients) when the leaderboard was created.
  @JsonKey(name:'create_time', toJson: _timestampToJson)
  final DateTime? createTime;

  /// Whether the leaderboard was created authoritatively or not.
  @JsonKey(name:'authoritative', defaultValue: false)
  final bool authoritative;

  factory Leaderboard.fromJson(Map<String, dynamic> json) =>
    _$LeaderboardFromJson(json);

  Map<String, dynamic> toJson() => _$LeaderboardToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// A list of leaderboards
@JsonSerializable(explicitToJson: true)
class LeaderboardList{
  const LeaderboardList({
    this.cursor,
    required this.leaderboards,
  });

  /// A pagination cursor (optional).
  @JsonKey(name:'cursor')
  final String? cursor;

  /// The list of leaderboards returned.
  @JsonKey(name:'leaderboards', defaultValue: [])
  final List<Leaderboard> leaderboards;

  factory LeaderboardList.fromJson(Map<String, dynamic> json) =>
    _$LeaderboardListFromJson(json);

  Map<String, dynamic> toJson() => _$LeaderboardListToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Represents a complete leaderboard record with all scores and associated metadata.
@JsonSerializable(explicitToJson: true)
class LeaderboardRecord{
  const LeaderboardRecord({
    required this.leaderboardId,
    required this.ownerId,
    this.username,
    required this.score,
    this.subscore,
    required this.numScore,
    required this.metadata,
    required this.createTime,
    required this.updateTime,
    required this.expiryTime,
    required this.rank,
    required this.maxNumScore,
  });

  /// The ID of the leaderboard this score belongs to.
  @JsonKey(name:'leaderboard_id', defaultValue: '', toJson: _emptyStringToNull)
  final String leaderboardId;

  /// The ID of the score owner, usually a user or group.
  @JsonKey(name:'owner_id', defaultValue: '', toJson: _emptyStringToNull)
  final String ownerId;

  /// The username of the score owner, if the owner is a user.
  @JsonKey(name:'username')
  final String? username;

  /// The score value.
  @JsonKey(name:'score', defaultValue: '0')
  final String score;

  /// An optional subscore value.
  @JsonKey(name:'subscore')
  final String? subscore;

  /// The number of submissions to this score record.
  @JsonKey(name:'num_score', defaultValue: 0)
  final int numScore;

  /// Metadata.
  @JsonKey(name:'metadata', defaultValue: '', toJson: _emptyStringToNull)
  final String metadata;

  /// The UNIX time (for gRPC clients) or ISO string (for REST clients) when the leaderboard record was created.
  @JsonKey(name:'create_time', toJson: _timestampToJson)
  final DateTime? createTime;

  /// The UNIX time (for gRPC clients) or ISO string (for REST clients) when the leaderboard record was updated.
  @JsonKey(name:'update_time', toJson: _timestampToJson)
  final DateTime? updateTime;

  /// The UNIX time (for gRPC clients) or ISO string (for REST clients) when the leaderboard record expires.
  @JsonKey(name:'expiry_time', toJson: _timestampToJson)
  final DateTime? expiryTime;

  /// The rank of this record.
  @JsonKey(name:'rank', defaultValue: '0')
  final String rank;

  /// The maximum number of score updates allowed by the owner.
  @JsonKey(name:'max_num_score', defaultValue: 0)
  final int maxNumScore;

  factory LeaderboardRecord.fromJson(Map<String, dynamic> json) =>
    _$LeaderboardRecordFromJson(json);

  Map<String, dynamic> toJson() => _$LeaderboardRecordToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// A set of leaderboard records, may be part of a leaderboard records page or a batch of individual records.
@JsonSerializable(explicitToJson: true)
class LeaderboardRecordList{
  const LeaderboardRecordList({
    this.nextCursor,
    this.prevCursor,
    required this.rankCount,
    required this.records,
    required this.ownerRecords,
  });

  /// The cursor to send when retrieving the next page, if any.
  @JsonKey(name:'next_cursor')
  final String? nextCursor;

  /// The cursor to send when retrieving the previous page, if any.
  @JsonKey(name:'prev_cursor')
  final String? prevCursor;

  /// The total number of ranks available.
  @JsonKey(name:'rank_count', defaultValue: '0')
  final String rankCount;

  /// A list of leaderboard records.
  @JsonKey(name:'records', defaultValue: [])
  final List<LeaderboardRecord> records;

  /// A batched set of leaderboard records belonging to specified owners.
  @JsonKey(name:'owner_records', defaultValue: [])
  final List<LeaderboardRecord> ownerRecords;

  factory LeaderboardRecordList.fromJson(Map<String, dynamic> json) =>
    _$LeaderboardRecordListFromJson(json);

  Map<String, dynamic> toJson() => _$LeaderboardRecordListToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Leave a group.
@JsonSerializable(explicitToJson: true)
class LeaveGroupRequest{
  const LeaveGroupRequest({
    required this.groupId,
  });

  /// The group ID to leave.
  @JsonKey(name:'group_id', defaultValue: '', toJson: _emptyStringToNull)
  final String groupId;

  factory LeaveGroupRequest.fromJson(Map<String, dynamic> json) =>
    _$LeaveGroupRequestFromJson(json);

  Map<String, dynamic> toJson() => _$LeaveGroupRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Link Apple to the current user's account.
@JsonSerializable(explicitToJson: true)
class LinkAppleRequest{
  const LinkAppleRequest({
    required this.account,
    this.importEmail,
  });

  /// The Apple account details.
  @JsonKey(name:'account')
  final AccountApple? account;

  /// Import an email coming from the provider, if available, and if no other email is already set.
  @JsonKey(name:'import_email')
  final bool? importEmail;

  factory LinkAppleRequest.fromJson(Map<String, dynamic> json) =>
    _$LinkAppleRequestFromJson(json);

  Map<String, dynamic> toJson() => _$LinkAppleRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Link Facebook to the current user's account.
@JsonSerializable(explicitToJson: true)
class LinkFacebookRequest{
  const LinkFacebookRequest({
    required this.account,
    this.sync,
    this.importEmail,
  });

  /// The Facebook account details.
  @JsonKey(name:'account')
  final AccountFacebook? account;

  /// Import Facebook friends for the user.
  @JsonKey(name:'sync')
  final bool? sync;

  /// Import an email coming from the provider, if available, and if no other email is already set.
  @JsonKey(name:'import_email')
  final bool? importEmail;

  factory LinkFacebookRequest.fromJson(Map<String, dynamic> json) =>
    _$LinkFacebookRequestFromJson(json);

  Map<String, dynamic> toJson() => _$LinkFacebookRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Link Google to the current user's account.
@JsonSerializable(explicitToJson: true)
class LinkGoogleRequest{
  const LinkGoogleRequest({
    required this.account,
    this.importEmail,
  });

  /// The Google account details.
  @JsonKey(name:'account')
  final AccountGoogle? account;

  /// Import an email coming from the provider, if available, and if no other email is already set.
  @JsonKey(name:'import_email')
  final bool? importEmail;

  factory LinkGoogleRequest.fromJson(Map<String, dynamic> json) =>
    _$LinkGoogleRequestFromJson(json);

  Map<String, dynamic> toJson() => _$LinkGoogleRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Link Steam to the current user's account.
@JsonSerializable(explicitToJson: true)
class LinkSteamRequest{
  const LinkSteamRequest({
    required this.account,
    this.sync,
  });

  /// The Facebook account details.
  @JsonKey(name:'account')
  final AccountSteam? account;

  /// Import Steam friends for the user.
  @JsonKey(name:'sync')
  final bool? sync;

  factory LinkSteamRequest.fromJson(Map<String, dynamic> json) =>
    _$LinkSteamRequestFromJson(json);

  Map<String, dynamic> toJson() => _$LinkSteamRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// List a channel's message history.
@JsonSerializable(explicitToJson: true)
class ListChannelMessagesRequest{
  const ListChannelMessagesRequest({
    required this.channelId,
    this.limit,
    this.forward,
    this.cursor,
  });

  /// The channel ID to list from.
  @JsonKey(name:'channel_id', defaultValue: '', toJson: _emptyStringToNull)
  final String channelId;

  /// Max number of records to return. Between 1 and 100.
  @JsonKey(name:'limit')
  final int? limit;

  /// True if listing should be older messages to newer, false if reverse.
  @JsonKey(name:'forward')
  final bool? forward;

  /// A pagination cursor, if any.
  @JsonKey(name:'cursor')
  final String? cursor;

  factory ListChannelMessagesRequest.fromJson(Map<String, dynamic> json) =>
    _$ListChannelMessagesRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ListChannelMessagesRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// List friends for a user.
@JsonSerializable(explicitToJson: true)
class ListFriendsRequest{
  const ListFriendsRequest({
    this.limit,
    this.state,
    this.cursor,
  });

  /// Max number of records to return. Between 1 and 1000.
  @JsonKey(name:'limit')
  final int? limit;

  /// The friend state to list.
  @JsonKey(name:'state')
  final int? state;

  /// An optional next page cursor.
  @JsonKey(name:'cursor')
  final String? cursor;

  factory ListFriendsRequest.fromJson(Map<String, dynamic> json) =>
    _$ListFriendsRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ListFriendsRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

@JsonSerializable(explicitToJson: true)
class ListFriendsOfFriendsRequest{
  const ListFriendsOfFriendsRequest({
    this.limit,
    this.cursor,
  });

  /// Max number of records to return. Between 1 and 100.
  @JsonKey(name:'limit')
  final int? limit;

  /// An optional next page cursor.
  @JsonKey(name:'cursor')
  final String? cursor;

  factory ListFriendsOfFriendsRequest.fromJson(Map<String, dynamic> json) =>
    _$ListFriendsOfFriendsRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ListFriendsOfFriendsRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// List groups based on given filters.
@JsonSerializable(explicitToJson: true)
class ListGroupsRequest{
  const ListGroupsRequest({
    required this.name,
    this.cursor,
    this.limit,
    required this.langTag,
    this.members,
    this.open,
  });

  /// List groups that contain this value in their names.
  @JsonKey(name:'name', defaultValue: '', toJson: _emptyStringToNull)
  final String name;

  /// Optional pagination cursor.
  @JsonKey(name:'cursor')
  final String? cursor;

  /// Max number of groups to return. Between 1 and 100.
  @JsonKey(name:'limit')
  final int? limit;

  /// Language tag filter
  @JsonKey(name:'lang_tag', defaultValue: '', toJson: _emptyStringToNull)
  final String langTag;

  /// Number of group members
  @JsonKey(name:'members')
  final int? members;

  /// Optional Open/Closed filter.
  @JsonKey(name:'open')
  final bool? open;

  factory ListGroupsRequest.fromJson(Map<String, dynamic> json) =>
    _$ListGroupsRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ListGroupsRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// List all users that are part of a group.
@JsonSerializable(explicitToJson: true)
class ListGroupUsersRequest{
  const ListGroupUsersRequest({
    required this.groupId,
    this.limit,
    this.state,
    this.cursor,
  });

  /// The group ID to list from.
  @JsonKey(name:'group_id', defaultValue: '', toJson: _emptyStringToNull)
  final String groupId;

  /// Max number of records to return. Between 1 and 100.
  @JsonKey(name:'limit')
  final int? limit;

  /// The group user state to list.
  @JsonKey(name:'state')
  final int? state;

  /// An optional next page cursor.
  @JsonKey(name:'cursor')
  final String? cursor;

  factory ListGroupUsersRequest.fromJson(Map<String, dynamic> json) =>
    _$ListGroupUsersRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ListGroupUsersRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// List leaerboard records from a given leaderboard around the owner.
@JsonSerializable(explicitToJson: true)
class ListLeaderboardRecordsAroundOwnerRequest{
  const ListLeaderboardRecordsAroundOwnerRequest({
    required this.leaderboardId,
    this.limit,
    required this.ownerId,
    this.expiry,
    this.cursor,
  });

  /// The ID of the tournament to list for.
  @JsonKey(name:'leaderboard_id', defaultValue: '', toJson: _emptyStringToNull)
  final String leaderboardId;

  /// Max number of records to return. Between 1 and 100.
  @JsonKey(name:'limit')
  final int? limit;

  /// The owner to retrieve records around.
  @JsonKey(name:'owner_id', defaultValue: '', toJson: _emptyStringToNull)
  final String ownerId;

  /// Expiry in seconds (since epoch) to begin fetching records from.
  @JsonKey(name:'expiry')
  final String? expiry;

  /// A next or previous page cursor.
  @JsonKey(name:'cursor')
  final String? cursor;

  factory ListLeaderboardRecordsAroundOwnerRequest.fromJson(Map<String, dynamic> json) =>
    _$ListLeaderboardRecordsAroundOwnerRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ListLeaderboardRecordsAroundOwnerRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// List leaderboard records from a given leaderboard.
@JsonSerializable(explicitToJson: true)
class ListLeaderboardRecordsRequest{
  const ListLeaderboardRecordsRequest({
    required this.leaderboardId,
    this.limit,
    this.cursor,
    this.expiry,
    required this.ownerIds,
  });

  /// The ID of the leaderboard to list for.
  @JsonKey(name:'leaderboard_id', defaultValue: '', toJson: _emptyStringToNull)
  final String leaderboardId;

  /// Max number of records to return. Between 1 and 100.
  @JsonKey(name:'limit')
  final int? limit;

  /// A next or previous page cursor.
  @JsonKey(name:'cursor')
  final String? cursor;

  /// Expiry in seconds (since epoch) to begin fetching records from. Optional. 0 means from current time.
  @JsonKey(name:'expiry')
  final String? expiry;

  /// One or more owners to retrieve records for.
  @JsonKey(name:'owner_ids', defaultValue: [])
  final List<String> ownerIds;

  factory ListLeaderboardRecordsRequest.fromJson(Map<String, dynamic> json) =>
    _$ListLeaderboardRecordsRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ListLeaderboardRecordsRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// List realtime matches.
@JsonSerializable(explicitToJson: true)
class ListMatchesRequest{
  const ListMatchesRequest({
    this.limit,
    this.authoritative,
    this.label,
    this.minSize,
    this.maxSize,
    this.query,
  });

  /// Limit the number of returned matches.
  @JsonKey(name:'limit')
  final int? limit;

  /// Authoritative or relayed matches.
  @JsonKey(name:'authoritative')
  final bool? authoritative;

  /// Label filter.
  @JsonKey(name:'label')
  final String? label;

  /// Minimum user count.
  @JsonKey(name:'min_size')
  final int? minSize;

  /// Maximum user count.
  @JsonKey(name:'max_size')
  final int? maxSize;

  /// Arbitrary label query.
  @JsonKey(name:'query')
  final String? query;

  factory ListMatchesRequest.fromJson(Map<String, dynamic> json) =>
    _$ListMatchesRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ListMatchesRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Get a list of unexpired notifications.
@JsonSerializable(explicitToJson: true)
class ListNotificationsRequest{
  const ListNotificationsRequest({
    this.limit,
    this.cacheableCursor,
  });

  /// The number of notifications to get. Between 1 and 100.
  @JsonKey(name:'limit')
  final int? limit;

  /// A cursor to page through notifications. May be cached by clients to get from point in time forwards.
  @JsonKey(name:'cacheable_cursor')
  final String? cacheableCursor;

  factory ListNotificationsRequest.fromJson(Map<String, dynamic> json) =>
    _$ListNotificationsRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ListNotificationsRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// List publicly readable storage objects in a given collection.
@JsonSerializable(explicitToJson: true)
class ListStorageObjectsRequest{
  const ListStorageObjectsRequest({
    required this.userId,
    required this.collection,
    this.limit,
    this.cursor,
  });

  /// ID of the user.
  @JsonKey(name:'user_id', defaultValue: '', toJson: _emptyStringToNull)
  final String userId;

  /// The collection which stores the object.
  @JsonKey(name:'collection', defaultValue: '', toJson: _emptyStringToNull)
  final String collection;

  /// The number of storage objects to list. Between 1 and 100.
  @JsonKey(name:'limit')
  final int? limit;

  /// The cursor to page through results from.
  @JsonKey(name:'cursor')
  final String? cursor;

  factory ListStorageObjectsRequest.fromJson(Map<String, dynamic> json) =>
    _$ListStorageObjectsRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ListStorageObjectsRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// List user subscriptions.
@JsonSerializable(explicitToJson: true)
class ListSubscriptionsRequest{
  const ListSubscriptionsRequest({
    this.limit,
    this.cursor,
  });

  /// Max number of results per page
  @JsonKey(name:'limit')
  final int? limit;

  /// Cursor to retrieve a page of records from
  @JsonKey(name:'cursor')
  final String? cursor;

  factory ListSubscriptionsRequest.fromJson(Map<String, dynamic> json) =>
    _$ListSubscriptionsRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ListSubscriptionsRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// List tournament records from a given tournament around the owner.
@JsonSerializable(explicitToJson: true)
class ListTournamentRecordsAroundOwnerRequest{
  const ListTournamentRecordsAroundOwnerRequest({
    required this.tournamentId,
    this.limit,
    required this.ownerId,
    this.expiry,
    this.cursor,
  });

  /// The ID of the tournament to list for.
  @JsonKey(name:'tournament_id', defaultValue: '', toJson: _emptyStringToNull)
  final String tournamentId;

  /// Max number of records to return. Between 1 and 100.
  @JsonKey(name:'limit')
  final int? limit;

  /// The owner to retrieve records around.
  @JsonKey(name:'owner_id', defaultValue: '', toJson: _emptyStringToNull)
  final String ownerId;

  /// Expiry in seconds (since epoch) to begin fetching records from.
  @JsonKey(name:'expiry')
  final String? expiry;

  /// A next or previous page cursor.
  @JsonKey(name:'cursor')
  final String? cursor;

  factory ListTournamentRecordsAroundOwnerRequest.fromJson(Map<String, dynamic> json) =>
    _$ListTournamentRecordsAroundOwnerRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ListTournamentRecordsAroundOwnerRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// List tournament records from a given tournament.
@JsonSerializable(explicitToJson: true)
class ListTournamentRecordsRequest{
  const ListTournamentRecordsRequest({
    required this.tournamentId,
    this.limit,
    this.cursor,
    this.expiry,
    required this.ownerIds,
  });

  /// The ID of the tournament to list for.
  @JsonKey(name:'tournament_id', defaultValue: '', toJson: _emptyStringToNull)
  final String tournamentId;

  /// Max number of records to return. Between 1 and 100.
  @JsonKey(name:'limit')
  final int? limit;

  /// A next or previous page cursor.
  @JsonKey(name:'cursor')
  final String? cursor;

  /// Expiry in seconds (since epoch) to begin fetching records from.
  @JsonKey(name:'expiry')
  final String? expiry;

  /// One or more owners to retrieve records for.
  @JsonKey(name:'owner_ids', defaultValue: [])
  final List<String> ownerIds;

  factory ListTournamentRecordsRequest.fromJson(Map<String, dynamic> json) =>
    _$ListTournamentRecordsRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ListTournamentRecordsRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// List active/upcoming tournaments based on given filters.
@JsonSerializable(explicitToJson: true)
class ListTournamentsRequest{
  const ListTournamentsRequest({
    this.categoryStart,
    this.categoryEnd,
    this.startTime,
    this.endTime,
    this.limit,
    this.cursor,
  });

  /// The start of the categories to include. Defaults to 0.
  @JsonKey(name:'category_start')
  final int? categoryStart;

  /// The end of the categories to include. Defaults to 128.
  @JsonKey(name:'category_end')
  final int? categoryEnd;

  /// The start time for tournaments. Defaults to epoch.
  @JsonKey(name:'start_time')
  final int? startTime;

  /// The end time for tournaments. Defaults to +1 year from current Unix time.
  @JsonKey(name:'end_time')
  final int? endTime;

  /// Max number of records to return. Between 1 and 100.
  @JsonKey(name:'limit')
  final int? limit;

  /// A next page cursor for listings (optional).
  @JsonKey(name:'cursor')
  final String? cursor;

  factory ListTournamentsRequest.fromJson(Map<String, dynamic> json) =>
    _$ListTournamentsRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ListTournamentsRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// List the groups a user is part of, and their relationship to each.
@JsonSerializable(explicitToJson: true)
class ListUserGroupsRequest{
  const ListUserGroupsRequest({
    required this.userId,
    this.limit,
    this.state,
    this.cursor,
  });

  /// ID of the user.
  @JsonKey(name:'user_id', defaultValue: '', toJson: _emptyStringToNull)
  final String userId;

  /// Max number of records to return. Between 1 and 100.
  @JsonKey(name:'limit')
  final int? limit;

  /// The user group state to list.
  @JsonKey(name:'state')
  final int? state;

  /// An optional next page cursor.
  @JsonKey(name:'cursor')
  final String? cursor;

  factory ListUserGroupsRequest.fromJson(Map<String, dynamic> json) =>
    _$ListUserGroupsRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ListUserGroupsRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Represents a realtime match.
@JsonSerializable(explicitToJson: true)
class Match{
  const Match({
    required this.matchId,
    required this.authoritative,
    this.label,
    required this.size,
    required this.tickRate,
    required this.handlerName,
  });

  /// The ID of the match, can be used to join.
  @JsonKey(name:'match_id', defaultValue: '', toJson: _emptyStringToNull)
  final String matchId;

  /// True if it's an server-managed authoritative match, false otherwise.
  @JsonKey(name:'authoritative', defaultValue: false)
  final bool authoritative;

  /// Match label, if any.
  @JsonKey(name:'label')
  final String? label;

  /// Current number of users in the match.
  @JsonKey(name:'size', defaultValue: 0)
  final int size;

  /// Tick Rate
  @JsonKey(name:'tick_rate', defaultValue: 0)
  final int tickRate;

  /// Handler name
  @JsonKey(name:'handler_name', defaultValue: '', toJson: _emptyStringToNull)
  final String handlerName;

  factory Match.fromJson(Map<String, dynamic> json) =>
    _$MatchFromJson(json);

  Map<String, dynamic> toJson() => _$MatchToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// A list of realtime matches.
@JsonSerializable(explicitToJson: true)
class MatchList{
  const MatchList({
    required this.matches,
  });

  /// A number of matches corresponding to a list operation.
  @JsonKey(name:'matches', defaultValue: [])
  final List<Match> matches;

  factory MatchList.fromJson(Map<String, dynamic> json) =>
    _$MatchListFromJson(json);

  Map<String, dynamic> toJson() => _$MatchListToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Matchmaker ticket completion stats
@JsonSerializable(explicitToJson: true)
class MatchmakerCompletionStats{
  const MatchmakerCompletionStats({
    required this.createTime,
    required this.completeTime,
  });

  @JsonKey(name:'create_time', toJson: _timestampToJson)
  final DateTime? createTime;

  @JsonKey(name:'complete_time', toJson: _timestampToJson)
  final DateTime? completeTime;

  factory MatchmakerCompletionStats.fromJson(Map<String, dynamic> json) =>
    _$MatchmakerCompletionStatsFromJson(json);

  Map<String, dynamic> toJson() => _$MatchmakerCompletionStatsToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Matchmaker stats
@JsonSerializable(explicitToJson: true)
class MatchmakerStats{
  const MatchmakerStats({
    required this.ticketCount,
    required this.oldestTicketCreateTime,
    required this.completions,
  });

  @JsonKey(name:'ticket_count', defaultValue: 0)
  final int ticketCount;

  @JsonKey(name:'oldest_ticket_create_time', toJson: _timestampToJson)
  final DateTime? oldestTicketCreateTime;

  @JsonKey(name:'completions', defaultValue: [])
  final List<MatchmakerCompletionStats> completions;

  factory MatchmakerStats.fromJson(Map<String, dynamic> json) =>
    _$MatchmakerStatsFromJson(json);

  Map<String, dynamic> toJson() => _$MatchmakerStatsToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// A notification in the server.
@JsonSerializable(explicitToJson: true)
class Notification{
  const Notification({
    required this.id,
    required this.subject,
    required this.content,
    required this.code,
    required this.senderId,
    required this.createTime,
    required this.persistent,
  });

  /// ID of the Notification.
  @JsonKey(name:'id', defaultValue: '', toJson: _emptyStringToNull)
  final String id;

  /// Subject of the notification.
  @JsonKey(name:'subject', defaultValue: '', toJson: _emptyStringToNull)
  final String subject;

  /// Content of the notification in JSON.
  @JsonKey(name:'content', defaultValue: '', toJson: _emptyStringToNull)
  final String content;

  /// Category code for this notification.
  @JsonKey(name:'code', defaultValue: 0)
  final int code;

  /// ID of the sender, if a user. Otherwise 'null'.
  @JsonKey(name:'sender_id', defaultValue: '', toJson: _emptyStringToNull)
  final String senderId;

  /// The UNIX time (for gRPC clients) or ISO string (for REST clients) when the notification was created.
  @JsonKey(name:'create_time', toJson: _timestampToJson)
  final DateTime? createTime;

  /// True if this notification was persisted to the database.
  @JsonKey(name:'persistent', defaultValue: false)
  final bool persistent;

  factory Notification.fromJson(Map<String, dynamic> json) =>
    _$NotificationFromJson(json);

  Map<String, dynamic> toJson() => _$NotificationToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// A collection of zero or more notifications.
@JsonSerializable(explicitToJson: true)
class NotificationList{
  const NotificationList({
    this.cacheableCursor,
    required this.notifications,
  });

  /// Use this cursor to paginate notifications. Cache this to catch up to new notifications.
  @JsonKey(name:'cacheable_cursor')
  final String? cacheableCursor;

  /// Collection of notifications.
  @JsonKey(name:'notifications', defaultValue: [])
  final List<Notification> notifications;

  factory NotificationList.fromJson(Map<String, dynamic> json) =>
    _$NotificationListFromJson(json);

  Map<String, dynamic> toJson() => _$NotificationListToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Promote a set of users in a group to the next role up.
@JsonSerializable(explicitToJson: true)
class PromoteGroupUsersRequest{
  const PromoteGroupUsersRequest({
    required this.groupId,
    required this.userIds,
  });

  /// The group ID to promote in.
  @JsonKey(name:'group_id', defaultValue: '', toJson: _emptyStringToNull)
  final String groupId;

  /// The users to promote.
  @JsonKey(name:'user_ids', defaultValue: [])
  final List<String> userIds;

  factory PromoteGroupUsersRequest.fromJson(Map<String, dynamic> json) =>
    _$PromoteGroupUsersRequestFromJson(json);

  Map<String, dynamic> toJson() => _$PromoteGroupUsersRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Demote a set of users in a group to the next role down.
@JsonSerializable(explicitToJson: true)
class DemoteGroupUsersRequest{
  const DemoteGroupUsersRequest({
    required this.groupId,
    required this.userIds,
  });

  /// The group ID to demote in.
  @JsonKey(name:'group_id', defaultValue: '', toJson: _emptyStringToNull)
  final String groupId;

  /// The users to demote.
  @JsonKey(name:'user_ids', defaultValue: [])
  final List<String> userIds;

  factory DemoteGroupUsersRequest.fromJson(Map<String, dynamic> json) =>
    _$DemoteGroupUsersRequestFromJson(json);

  Map<String, dynamic> toJson() => _$DemoteGroupUsersRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Storage objects to get.
@JsonSerializable(explicitToJson: true)
class ReadStorageObjectId{
  const ReadStorageObjectId({
    required this.collection,
    required this.key,
    required this.userId,
  });

  /// The collection which stores the object.
  @JsonKey(name:'collection', defaultValue: '', toJson: _emptyStringToNull)
  final String collection;

  /// The key of the object within the collection.
  @JsonKey(name:'key', defaultValue: '', toJson: _emptyStringToNull)
  final String key;

  /// The user owner of the object.
  @JsonKey(name:'user_id', defaultValue: '', toJson: _emptyStringToNull)
  final String userId;

  factory ReadStorageObjectId.fromJson(Map<String, dynamic> json) =>
    _$ReadStorageObjectIdFromJson(json);

  Map<String, dynamic> toJson() => _$ReadStorageObjectIdToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Batch get storage objects.
@JsonSerializable(explicitToJson: true)
class ReadStorageObjectsRequest{
  const ReadStorageObjectsRequest({
    required this.objectIds,
  });

  /// Batch of storage objects.
  @JsonKey(name:'object_ids', defaultValue: [])
  final List<ReadStorageObjectId> objectIds;

  factory ReadStorageObjectsRequest.fromJson(Map<String, dynamic> json) =>
    _$ReadStorageObjectsRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ReadStorageObjectsRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Execute an Lua function on the server.
@JsonSerializable(explicitToJson: true)
class Rpc{
  const Rpc({
    required this.id,
    required this.payload,
    required this.httpKey,
  });

  /// The identifier of the function.
  @JsonKey(name:'id', defaultValue: '', toJson: _emptyStringToNull)
  final String id;

  /// The payload of the function which must be a JSON object.
  @JsonKey(name:'payload', defaultValue: '', toJson: _emptyStringToNull)
  final String payload;

  /// The authentication key used when executed as a non-client HTTP request.
  @JsonKey(name:'http_key', defaultValue: '', toJson: _emptyStringToNull)
  final String httpKey;

  factory Rpc.fromJson(Map<String, dynamic> json) =>
    _$RpcFromJson(json);

  Map<String, dynamic> toJson() => _$RpcToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// A user's session used to authenticate messages.
@JsonSerializable(explicitToJson: true)
class Session{
  const Session({
    required this.created,
    required this.token,
    required this.refreshToken,
  });

  /// True if the corresponding account was just created, false otherwise.
  @JsonKey(name:'created', defaultValue: false)
  final bool created;

  /// Authentication credentials.
  @JsonKey(name:'token', defaultValue: '', toJson: _emptyStringToNull)
  final String token;

  /// Refresh token that can be used for session token renewal.
  @JsonKey(name:'refresh_token', defaultValue: '', toJson: _emptyStringToNull)
  final String refreshToken;

  factory Session.fromJson(Map<String, dynamic> json) =>
    _$SessionFromJson(json);

  Map<String, dynamic> toJson() => _$SessionToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// An object within the storage engine.
@JsonSerializable(explicitToJson: true)
class StorageObject{
  const StorageObject({
    required this.collection,
    required this.key,
    required this.userId,
    required this.value,
    required this.version,
    required this.permissionRead,
    required this.permissionWrite,
    required this.createTime,
    required this.updateTime,
  });

  /// The collection which stores the object.
  @JsonKey(name:'collection', defaultValue: '', toJson: _emptyStringToNull)
  final String collection;

  /// The key of the object within the collection.
  @JsonKey(name:'key', defaultValue: '', toJson: _emptyStringToNull)
  final String key;

  /// The user owner of the object.
  @JsonKey(name:'user_id', defaultValue: '', toJson: _emptyStringToNull)
  final String userId;

  /// The value of the object.
  @JsonKey(name:'value', defaultValue: '', toJson: _emptyStringToNull)
  final String value;

  /// The version hash of the object.
  @JsonKey(name:'version', defaultValue: '', toJson: _emptyStringToNull)
  final String version;

  /// The read access permissions for the object.
  @JsonKey(name:'permission_read', defaultValue: 0)
  final int permissionRead;

  /// The write access permissions for the object.
  @JsonKey(name:'permission_write', defaultValue: 0)
  final int permissionWrite;

  /// The UNIX time (for gRPC clients) or ISO string (for REST clients) when the object was created.
  @JsonKey(name:'create_time', toJson: _timestampToJson)
  final DateTime? createTime;

  /// The UNIX time (for gRPC clients) or ISO string (for REST clients) when the object was last updated.
  @JsonKey(name:'update_time', toJson: _timestampToJson)
  final DateTime? updateTime;

  factory StorageObject.fromJson(Map<String, dynamic> json) =>
    _$StorageObjectFromJson(json);

  Map<String, dynamic> toJson() => _$StorageObjectToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// A storage acknowledgement.
@JsonSerializable(explicitToJson: true)
class StorageObjectAck{
  const StorageObjectAck({
    required this.collection,
    required this.key,
    required this.version,
    required this.userId,
    required this.createTime,
    required this.updateTime,
  });

  /// The collection which stores the object.
  @JsonKey(name:'collection', defaultValue: '', toJson: _emptyStringToNull)
  final String collection;

  /// The key of the object within the collection.
  @JsonKey(name:'key', defaultValue: '', toJson: _emptyStringToNull)
  final String key;

  /// The version hash of the object.
  @JsonKey(name:'version', defaultValue: '', toJson: _emptyStringToNull)
  final String version;

  /// The owner of the object.
  @JsonKey(name:'user_id', defaultValue: '', toJson: _emptyStringToNull)
  final String userId;

  /// The UNIX time (for gRPC clients) or ISO string (for REST clients) when the object was created.
  @JsonKey(name:'create_time', toJson: _timestampToJson)
  final DateTime? createTime;

  /// The UNIX time (for gRPC clients) or ISO string (for REST clients) when the object was last updated.
  @JsonKey(name:'update_time', toJson: _timestampToJson)
  final DateTime? updateTime;

  factory StorageObjectAck.fromJson(Map<String, dynamic> json) =>
    _$StorageObjectAckFromJson(json);

  Map<String, dynamic> toJson() => _$StorageObjectAckToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Batch of acknowledgements for the storage object write.
@JsonSerializable(explicitToJson: true)
class StorageObjectAcks{
  const StorageObjectAcks({
    required this.acks,
  });

  /// Batch of storage write acknowledgements.
  @JsonKey(name:'acks', defaultValue: [])
  final List<StorageObjectAck> acks;

  factory StorageObjectAcks.fromJson(Map<String, dynamic> json) =>
    _$StorageObjectAcksFromJson(json);

  Map<String, dynamic> toJson() => _$StorageObjectAcksToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Batch of storage objects.
@JsonSerializable(explicitToJson: true)
class StorageObjects{
  const StorageObjects({
    required this.objects,
  });

  /// The batch of storage objects.
  @JsonKey(name:'objects', defaultValue: [])
  final List<StorageObject> objects;

  factory StorageObjects.fromJson(Map<String, dynamic> json) =>
    _$StorageObjectsFromJson(json);

  Map<String, dynamic> toJson() => _$StorageObjectsToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// List of storage objects.
@JsonSerializable(explicitToJson: true)
class StorageObjectList{
  const StorageObjectList({
    this.cursor,
    required this.objects,
  });

  /// The cursor for the next page of results, if any.
  @JsonKey(name:'cursor')
  final String? cursor;

  /// The list of storage objects.
  @JsonKey(name:'objects', defaultValue: [])
  final List<StorageObject> objects;

  factory StorageObjectList.fromJson(Map<String, dynamic> json) =>
    _$StorageObjectListFromJson(json);

  Map<String, dynamic> toJson() => _$StorageObjectListToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// A tournament on the server.
@JsonSerializable(explicitToJson: true)
class Tournament{
  const Tournament({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.sortOrder,
    required this.size,
    required this.maxSize,
    required this.maxNumScore,
    required this.canEnter,
    required this.endActive,
    required this.nextReset,
    required this.metadata,
    required this.createTime,
    required this.startTime,
    required this.endTime,
    required this.duration,
    required this.startActive,
    required this.prevReset,
    required this.operator_,
    required this.authoritative,
    required this.joinRequired,
  });

  /// The ID of the tournament.
  @JsonKey(name:'id', defaultValue: '', toJson: _emptyStringToNull)
  final String id;

  /// The title for the tournament.
  @JsonKey(name:'title', defaultValue: '', toJson: _emptyStringToNull)
  final String title;

  /// The description of the tournament. May be blank.
  @JsonKey(name:'description', defaultValue: '', toJson: _emptyStringToNull)
  final String description;

  /// The category of the tournament. e.g. "vip" could be category 1.
  @JsonKey(name:'category', defaultValue: 0)
  final int category;

  /// ASC (0) or DESC (1) sort mode of scores in the tournament.
  @JsonKey(name:'sort_order', defaultValue: 0)
  final int sortOrder;

  /// The current number of players in the tournament.
  @JsonKey(name:'size', defaultValue: 0)
  final int size;

  /// The maximum number of players for the tournament.
  @JsonKey(name:'max_size', defaultValue: 0)
  final int maxSize;

  /// The maximum score updates allowed per player for the current tournament.
  @JsonKey(name:'max_num_score', defaultValue: 0)
  final int maxNumScore;

  /// True if the tournament is active and can enter. A computed value.
  @JsonKey(name:'can_enter', defaultValue: false)
  final bool canEnter;

  /// The UNIX time when the tournament stops being active until next reset. A computed value.
  @JsonKey(name:'end_active', defaultValue: 0)
  final int endActive;

  /// The UNIX time when the tournament is next playable. A computed value.
  @JsonKey(name:'next_reset', defaultValue: 0)
  final int nextReset;

  /// Additional information stored as a JSON object.
  @JsonKey(name:'metadata', defaultValue: '', toJson: _emptyStringToNull)
  final String metadata;

  /// The UNIX time (for gRPC clients) or ISO string (for REST clients) when the tournament was created.
  @JsonKey(name:'create_time', toJson: _timestampToJson)
  final DateTime? createTime;

  /// The UNIX time (for gRPC clients) or ISO string (for REST clients) when the tournament will start.
  @JsonKey(name:'start_time', toJson: _timestampToJson)
  final DateTime? startTime;

  /// The UNIX time (for gRPC clients) or ISO string (for REST clients) when the tournament will be stopped.
  @JsonKey(name:'end_time', toJson: _timestampToJson)
  final DateTime? endTime;

  /// Duration of the tournament in seconds.
  @JsonKey(name:'duration', defaultValue: 0)
  final int duration;

  /// The UNIX time when the tournament start being active. A computed value.
  @JsonKey(name:'start_active', defaultValue: 0)
  final int startActive;

  /// The UNIX time when the tournament was last reset. A computed value.
  @JsonKey(name:'prev_reset', defaultValue: 0)
  final int prevReset;

  /// Operator.
  @JsonKey(name:'operator', unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
  final Operator? operator_;

  /// Whether the leaderboard was created authoritatively or not.
  @JsonKey(name:'authoritative', defaultValue: false)
  final bool authoritative;

  /// Whether the user must join the tournament before being able to submit scores.
  @JsonKey(name:'join_required', defaultValue: false)
  final bool joinRequired;

  factory Tournament.fromJson(Map<String, dynamic> json) =>
    _$TournamentFromJson(json);

  Map<String, dynamic> toJson() => _$TournamentToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// A list of tournaments.
@JsonSerializable(explicitToJson: true)
class TournamentList{
  const TournamentList({
    this.cursor,
    required this.tournaments,
  });

  /// A pagination cursor (optional).
  @JsonKey(name:'cursor')
  final String? cursor;

  /// The list of tournaments returned.
  @JsonKey(name:'tournaments', defaultValue: [])
  final List<Tournament> tournaments;

  factory TournamentList.fromJson(Map<String, dynamic> json) =>
    _$TournamentListFromJson(json);

  Map<String, dynamic> toJson() => _$TournamentListToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// A set of tournament records which may be part of a tournament records page or a batch of individual records.
@JsonSerializable(explicitToJson: true)
class TournamentRecordList{
  const TournamentRecordList({
    this.nextCursor,
    this.prevCursor,
    required this.rankCount,
    required this.records,
    required this.ownerRecords,
  });

  /// The cursor to send when retireving the next page (optional).
  @JsonKey(name:'next_cursor')
  final String? nextCursor;

  /// The cursor to send when retrieving the previous page (optional).
  @JsonKey(name:'prev_cursor')
  final String? prevCursor;

  /// The total number of ranks available.
  @JsonKey(name:'rank_count', defaultValue: '0')
  final String rankCount;

  /// A list of tournament records.
  @JsonKey(name:'records', defaultValue: [])
  final List<LeaderboardRecord> records;

  /// A batched set of tournament records belonging to specified owners.
  @JsonKey(name:'owner_records', defaultValue: [])
  final List<LeaderboardRecord> ownerRecords;

  factory TournamentRecordList.fromJson(Map<String, dynamic> json) =>
    _$TournamentRecordListFromJson(json);

  Map<String, dynamic> toJson() => _$TournamentRecordListToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Update a user's account details.
@JsonSerializable(explicitToJson: true)
class UpdateAccountRequest{
  const UpdateAccountRequest({
    this.username,
    this.displayName,
    this.avatarUrl,
    this.langTag,
    this.location,
    this.timezone,
  });

  /// The username of the user's account.
  @JsonKey(name:'username')
  final String? username;

  /// The display name of the user.
  @JsonKey(name:'display_name')
  final String? displayName;

  /// A URL for an avatar image.
  @JsonKey(name:'avatar_url')
  final String? avatarUrl;

  /// The language expected to be a tag which follows the BCP-47 spec.
  @JsonKey(name:'lang_tag')
  final String? langTag;

  /// The location set by the user.
  @JsonKey(name:'location')
  final String? location;

  /// The timezone set by the user.
  @JsonKey(name:'timezone')
  final String? timezone;

  factory UpdateAccountRequest.fromJson(Map<String, dynamic> json) =>
    _$UpdateAccountRequestFromJson(json);

  Map<String, dynamic> toJson() => _$UpdateAccountRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Update fields in a given group.
@JsonSerializable(explicitToJson: true)
class UpdateGroupRequest{
  const UpdateGroupRequest({
    required this.groupId,
    this.name,
    this.description,
    this.langTag,
    this.avatarUrl,
    this.open,
  });

  /// The ID of the group to update.
  @JsonKey(name:'group_id', defaultValue: '', toJson: _emptyStringToNull)
  final String groupId;

  /// Name.
  @JsonKey(name:'name')
  final String? name;

  /// Description string.
  @JsonKey(name:'description')
  final String? description;

  /// Lang tag.
  @JsonKey(name:'lang_tag')
  final String? langTag;

  /// Avatar URL.
  @JsonKey(name:'avatar_url')
  final String? avatarUrl;

  /// Open is true if anyone should be allowed to join, or false if joins must be approved by a group admin.
  @JsonKey(name:'open')
  final bool? open;

  factory UpdateGroupRequest.fromJson(Map<String, dynamic> json) =>
    _$UpdateGroupRequestFromJson(json);

  Map<String, dynamic> toJson() => _$UpdateGroupRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// A single group-role pair.
@JsonSerializable(explicitToJson: true)
class UserGroupListUserGroup{
  const UserGroupListUserGroup({
    required this.group,
    this.state,
  });

  /// Group.
  @JsonKey(name:'group')
  final Group? group;

  /// The user's relationship to the group.
  @JsonKey(name:'state')
  final int? state;

  factory UserGroupListUserGroup.fromJson(Map<String, dynamic> json) =>
    _$UserGroupListUserGroupFromJson(json);

  Map<String, dynamic> toJson() => _$UserGroupListUserGroupToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// A list of groups belonging to a user, along with the user's role in each group.
@JsonSerializable(explicitToJson: true)
class UserGroupList{
  const UserGroupList({
    this.cursor,
    required this.userGroups,
  });

  /// Cursor for the next page of results, if any.
  @JsonKey(name:'cursor')
  final String? cursor;

  /// Group-role pairs for a user.
  @JsonKey(name:'user_groups', defaultValue: [])
  final List<UserGroupListUserGroup> userGroups;

  factory UserGroupList.fromJson(Map<String, dynamic> json) =>
    _$UserGroupListFromJson(json);

  Map<String, dynamic> toJson() => _$UserGroupListToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// A collection of zero or more users.
@JsonSerializable(explicitToJson: true)
class Users{
  const Users({
    required this.users,
  });

  /// The User objects.
  @JsonKey(name:'users', defaultValue: [])
  final List<User> users;

  factory Users.fromJson(Map<String, dynamic> json) =>
    _$UsersFromJson(json);

  Map<String, dynamic> toJson() => _$UsersToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Apple IAP Purchases validation request
@JsonSerializable(explicitToJson: true)
class ValidatePurchaseAppleRequest{
  const ValidatePurchaseAppleRequest({
    required this.receipt,
    this.persist,
  });

  /// Base64 encoded Apple receipt data payload.
  @JsonKey(name:'receipt', defaultValue: '', toJson: _emptyStringToNull)
  final String receipt;

  /// Persist the purchase
  @JsonKey(name:'persist')
  final bool? persist;

  factory ValidatePurchaseAppleRequest.fromJson(Map<String, dynamic> json) =>
    _$ValidatePurchaseAppleRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ValidatePurchaseAppleRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Apple Subscription validation request
@JsonSerializable(explicitToJson: true)
class ValidateSubscriptionAppleRequest{
  const ValidateSubscriptionAppleRequest({
    required this.receipt,
    this.persist,
  });

  /// Base64 encoded Apple receipt data payload.
  @JsonKey(name:'receipt', defaultValue: '', toJson: _emptyStringToNull)
  final String receipt;

  /// Persist the subscription.
  @JsonKey(name:'persist')
  final bool? persist;

  factory ValidateSubscriptionAppleRequest.fromJson(Map<String, dynamic> json) =>
    _$ValidateSubscriptionAppleRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ValidateSubscriptionAppleRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Google IAP Purchase validation request
@JsonSerializable(explicitToJson: true)
class ValidatePurchaseGoogleRequest{
  const ValidatePurchaseGoogleRequest({
    required this.purchase,
    this.persist,
  });

  /// JSON encoded Google purchase payload.
  @JsonKey(name:'purchase', defaultValue: '', toJson: _emptyStringToNull)
  final String purchase;

  /// Persist the purchase
  @JsonKey(name:'persist')
  final bool? persist;

  factory ValidatePurchaseGoogleRequest.fromJson(Map<String, dynamic> json) =>
    _$ValidatePurchaseGoogleRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ValidatePurchaseGoogleRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Google Subscription validation request
@JsonSerializable(explicitToJson: true)
class ValidateSubscriptionGoogleRequest{
  const ValidateSubscriptionGoogleRequest({
    required this.receipt,
    this.persist,
  });

  /// JSON encoded Google purchase payload.
  @JsonKey(name:'receipt', defaultValue: '', toJson: _emptyStringToNull)
  final String receipt;

  /// Persist the subscription.
  @JsonKey(name:'persist')
  final bool? persist;

  factory ValidateSubscriptionGoogleRequest.fromJson(Map<String, dynamic> json) =>
    _$ValidateSubscriptionGoogleRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ValidateSubscriptionGoogleRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Huawei IAP Purchase validation request
@JsonSerializable(explicitToJson: true)
class ValidatePurchaseHuaweiRequest{
  const ValidatePurchaseHuaweiRequest({
    required this.purchase,
    required this.signature,
    this.persist,
  });

  /// JSON encoded Huawei InAppPurchaseData.
  @JsonKey(name:'purchase', defaultValue: '', toJson: _emptyStringToNull)
  final String purchase;

  /// InAppPurchaseData signature.
  @JsonKey(name:'signature', defaultValue: '', toJson: _emptyStringToNull)
  final String signature;

  /// Persist the purchase
  @JsonKey(name:'persist')
  final bool? persist;

  factory ValidatePurchaseHuaweiRequest.fromJson(Map<String, dynamic> json) =>
    _$ValidatePurchaseHuaweiRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ValidatePurchaseHuaweiRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Facebook Instant IAP Purchase validation request
@JsonSerializable(explicitToJson: true)
class ValidatePurchaseFacebookInstantRequest{
  const ValidatePurchaseFacebookInstantRequest({
    required this.signedRequest,
    this.persist,
  });

  /// Base64 encoded Facebook Instant signedRequest receipt data payload.
  @JsonKey(name:'signed_request', defaultValue: '', toJson: _emptyStringToNull)
  final String signedRequest;

  /// Persist the purchase
  @JsonKey(name:'persist')
  final bool? persist;

  factory ValidatePurchaseFacebookInstantRequest.fromJson(Map<String, dynamic> json) =>
    _$ValidatePurchaseFacebookInstantRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ValidatePurchaseFacebookInstantRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Samsung IAP Purchase validation request.
@JsonSerializable(explicitToJson: true)
class ValidatePurchaseSamsungRequest{
  const ValidatePurchaseSamsungRequest({
    required this.purchaseId,
    this.persist,
  });

  /// The purchase ID returned by the Samsung IAP SDK PurchaseVo.
  @JsonKey(name:'purchase_id', defaultValue: '', toJson: _emptyStringToNull)
  final String purchaseId;

  /// Persist the purchase so that seenBefore can be computed to protect against replay attacks.
  @JsonKey(name:'persist')
  final bool? persist;

  factory ValidatePurchaseSamsungRequest.fromJson(Map<String, dynamic> json) =>
    _$ValidatePurchaseSamsungRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ValidatePurchaseSamsungRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Validate a purchase with a runtime-registered IAP provider.
@JsonSerializable(explicitToJson: true)
class ValidateIAPPurchaseRequest{
  const ValidateIAPPurchaseRequest({
    required this.provider,
    required this.payload,
    this.persist,
  });

  /// The name the provider was registered under during runtime initialization.
  @JsonKey(name:'provider', defaultValue: '', toJson: _emptyStringToNull)
  final String provider;

  /// Opaque JSON passed through to the registered provider.
  @JsonKey(name:'payload')
  final Map<String, Object?>? payload;

  /// Persist the purchase so that seenBefore can be computed to protect against replay attacks.
  @JsonKey(name:'persist')
  final bool? persist;

  factory ValidateIAPPurchaseRequest.fromJson(Map<String, dynamic> json) =>
    _$ValidateIAPPurchaseRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ValidateIAPPurchaseRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Validate a subscription with a runtime-registered IAP provider.
@JsonSerializable(explicitToJson: true)
class ValidateIAPSubscriptionRequest{
  const ValidateIAPSubscriptionRequest({
    required this.provider,
    required this.payload,
    this.persist,
  });

  /// The name the provider was registered under during runtime initialization.
  @JsonKey(name:'provider', defaultValue: '', toJson: _emptyStringToNull)
  final String provider;

  /// Opaque JSON passed through to the registered provider.
  @JsonKey(name:'payload')
  final Map<String, Object?>? payload;

  /// Persist the subscription.
  @JsonKey(name:'persist')
  final bool? persist;

  factory ValidateIAPSubscriptionRequest.fromJson(Map<String, dynamic> json) =>
    _$ValidateIAPSubscriptionRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ValidateIAPSubscriptionRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Validated Purchase stored by Nakama.
@JsonSerializable(explicitToJson: true)
class ValidatedPurchase{
  const ValidatedPurchase({
    required this.userId,
    required this.productId,
    required this.transactionId,
    required this.store,
    required this.purchaseTime,
    required this.createTime,
    required this.updateTime,
    required this.refundTime,
    required this.providerResponse,
    required this.environment,
    required this.seenBefore,
    required this.provider,
  });

  /// Purchase User ID.
  @JsonKey(name:'user_id', defaultValue: '', toJson: _emptyStringToNull)
  final String userId;

  /// Purchase Product ID.
  @JsonKey(name:'product_id', defaultValue: '', toJson: _emptyStringToNull)
  final String productId;

  /// Purchase Transaction ID.
  @JsonKey(name:'transaction_id', defaultValue: '', toJson: _emptyStringToNull)
  final String transactionId;

  /// Store identifier
  @JsonKey(name:'store', unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
  final StoreProvider? store;

  /// Timestamp when the purchase was done.
  @JsonKey(name:'purchase_time', toJson: _timestampToJson)
  final DateTime? purchaseTime;

  /// Timestamp when the receipt validation was stored in DB.
  @JsonKey(name:'create_time', toJson: _timestampToJson)
  final DateTime? createTime;

  /// Timestamp when the receipt validation was updated in DB.
  @JsonKey(name:'update_time', toJson: _timestampToJson)
  final DateTime? updateTime;

  /// Timestamp when the purchase was refunded. Set to UNIX
  @JsonKey(name:'refund_time', toJson: _timestampToJson)
  final DateTime? refundTime;

  /// Raw provider validation response.
  @JsonKey(name:'provider_response', defaultValue: '', toJson: _emptyStringToNull)
  final String providerResponse;

  /// Whether the purchase was done in production or sandbox environment.
  @JsonKey(name:'environment', unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
  final StoreEnvironment? environment;

  /// Whether the purchase had already been validated by Nakama before.
  @JsonKey(name:'seen_before', defaultValue: false)
  final bool seenBefore;

  /// Name of the IAP provider that validated the purchase, empty for a built-in store. For IAP providers, store holds the provider's code.
  @JsonKey(name:'provider', defaultValue: '', toJson: _emptyStringToNull)
  final String provider;

  factory ValidatedPurchase.fromJson(Map<String, dynamic> json) =>
    _$ValidatedPurchaseFromJson(json);

  Map<String, dynamic> toJson() => _$ValidatedPurchaseToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Validate IAP response.
@JsonSerializable(explicitToJson: true)
class ValidatePurchaseResponse{
  const ValidatePurchaseResponse({
    required this.validatedPurchases,
  });

  /// Newly seen validated purchases.
  @JsonKey(name:'validated_purchases', defaultValue: [])
  final List<ValidatedPurchase> validatedPurchases;

  factory ValidatePurchaseResponse.fromJson(Map<String, dynamic> json) =>
    _$ValidatePurchaseResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ValidatePurchaseResponseToJson(this);

  @override
  String toString() => jsonEncode(this);
}

@JsonSerializable(explicitToJson: true)
class ValidatedSubscription{
  const ValidatedSubscription({
    required this.userId,
    required this.productId,
    required this.originalTransactionId,
    required this.store,
    required this.purchaseTime,
    required this.createTime,
    required this.updateTime,
    required this.environment,
    required this.expiryTime,
    required this.refundTime,
    required this.providerResponse,
    required this.providerNotification,
    required this.active,
    required this.provider,
  });

  /// Subscription User ID.
  @JsonKey(name:'user_id', defaultValue: '', toJson: _emptyStringToNull)
  final String userId;

  /// Purchase Product ID.
  @JsonKey(name:'product_id', defaultValue: '', toJson: _emptyStringToNull)
  final String productId;

  /// Purchase Original transaction ID (we only keep track of the original subscription, not subsequent renewals).
  @JsonKey(name:'original_transaction_id', defaultValue: '', toJson: _emptyStringToNull)
  final String originalTransactionId;

  /// Store identifier
  @JsonKey(name:'store', unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
  final StoreProvider? store;

  /// UNIX Timestamp when the purchase was done.
  @JsonKey(name:'purchase_time', toJson: _timestampToJson)
  final DateTime? purchaseTime;

  /// UNIX Timestamp when the receipt validation was stored in DB.
  @JsonKey(name:'create_time', toJson: _timestampToJson)
  final DateTime? createTime;

  /// UNIX Timestamp when the receipt validation was updated in DB.
  @JsonKey(name:'update_time', toJson: _timestampToJson)
  final DateTime? updateTime;

  /// Whether the purchase was done in production or sandbox environment.
  @JsonKey(name:'environment', unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
  final StoreEnvironment? environment;

  /// Subscription expiration time. The subscription can still be auto-renewed to extend the expiration time further.
  @JsonKey(name:'expiry_time', toJson: _timestampToJson)
  final DateTime? expiryTime;

  /// Subscription refund time. If this time is set, the subscription was refunded.
  @JsonKey(name:'refund_time', toJson: _timestampToJson)
  final DateTime? refundTime;

  /// Raw provider validation response body.
  @JsonKey(name:'provider_response', defaultValue: '', toJson: _emptyStringToNull)
  final String providerResponse;

  /// Raw provider notification body.
  @JsonKey(name:'provider_notification', defaultValue: '', toJson: _emptyStringToNull)
  final String providerNotification;

  /// Whether the subscription is currently active or not.
  @JsonKey(name:'active', defaultValue: false)
  final bool active;

  /// Name of the IAP provider that validated the subscription, empty for a built-in store. For IAP providers, store holds the provider's code.
  @JsonKey(name:'provider', defaultValue: '', toJson: _emptyStringToNull)
  final String provider;

  factory ValidatedSubscription.fromJson(Map<String, dynamic> json) =>
    _$ValidatedSubscriptionFromJson(json);

  Map<String, dynamic> toJson() => _$ValidatedSubscriptionToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Validate Subscription response.
@JsonSerializable(explicitToJson: true)
class ValidateSubscriptionResponse{
  const ValidateSubscriptionResponse({
    required this.validatedSubscription,
  });

  @JsonKey(name:'validated_subscription')
  final ValidatedSubscription? validatedSubscription;

  factory ValidateSubscriptionResponse.fromJson(Map<String, dynamic> json) =>
    _$ValidateSubscriptionResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ValidateSubscriptionResponseToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Purchases validated by a runtime-registered IAP provider.
@JsonSerializable(explicitToJson: true)
class ValidateIAPPurchaseResponse{
  const ValidateIAPPurchaseResponse({
    required this.purchase,
  });

  /// Validated purchases.
  @JsonKey(name:'purchase', defaultValue: [])
  final List<ValidatedPurchase> purchase;

  factory ValidateIAPPurchaseResponse.fromJson(Map<String, dynamic> json) =>
    _$ValidateIAPPurchaseResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ValidateIAPPurchaseResponseToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Subscription validated by a runtime-registered IAP provider.
@JsonSerializable(explicitToJson: true)
class ValidateIAPSubscriptionResponse{
  const ValidateIAPSubscriptionResponse({
    required this.subscription,
  });

  @JsonKey(name:'subscription', defaultValue: [])
  final List<ValidatedSubscription> subscription;

  factory ValidateIAPSubscriptionResponse.fromJson(Map<String, dynamic> json) =>
    _$ValidateIAPSubscriptionResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ValidateIAPSubscriptionResponseToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// A list of validated purchases stored by Nakama.
@JsonSerializable(explicitToJson: true)
class PurchaseList{
  const PurchaseList({
    this.cursor,
    this.prevCursor,
    required this.validatedPurchases,
  });

  /// The cursor to send when retrieving the next page, if any.
  @JsonKey(name:'cursor')
  final String? cursor;

  /// The cursor to send when retrieving the previous page, if any.
  @JsonKey(name:'prev_cursor')
  final String? prevCursor;

  /// Stored validated purchases.
  @JsonKey(name:'validated_purchases', defaultValue: [])
  final List<ValidatedPurchase> validatedPurchases;

  factory PurchaseList.fromJson(Map<String, dynamic> json) =>
    _$PurchaseListFromJson(json);

  Map<String, dynamic> toJson() => _$PurchaseListToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// A list of validated subscriptions stored by Nakama.
@JsonSerializable(explicitToJson: true)
class SubscriptionList{
  const SubscriptionList({
    this.cursor,
    this.prevCursor,
    required this.validatedSubscriptions,
  });

  /// The cursor to send when retrieving the next page, if any.
  @JsonKey(name:'cursor')
  final String? cursor;

  /// The cursor to send when retrieving the previous page, if any.
  @JsonKey(name:'prev_cursor')
  final String? prevCursor;

  /// Stored validated subscriptions.
  @JsonKey(name:'validated_subscriptions', defaultValue: [])
  final List<ValidatedSubscription> validatedSubscriptions;

  factory SubscriptionList.fromJson(Map<String, dynamic> json) =>
    _$SubscriptionListFromJson(json);

  Map<String, dynamic> toJson() => _$SubscriptionListToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Record values to write.
@JsonSerializable(explicitToJson: true)
class WriteLeaderboardRecordRequestLeaderboardRecordWrite{
  const WriteLeaderboardRecordRequestLeaderboardRecordWrite({
    required this.score,
    this.subscore,
    this.metadata,
    required this.operator_,
  });

  /// The score value to submit.
  @JsonKey(name:'score', defaultValue: '0')
  final String score;

  /// An optional secondary value.
  @JsonKey(name:'subscore')
  final String? subscore;

  /// Optional record metadata.
  @JsonKey(name:'metadata')
  final String? metadata;

  /// Operator override.
  @JsonKey(name:'operator', unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
  final Operator? operator_;

  factory WriteLeaderboardRecordRequestLeaderboardRecordWrite.fromJson(Map<String, dynamic> json) =>
    _$WriteLeaderboardRecordRequestLeaderboardRecordWriteFromJson(json);

  Map<String, dynamic> toJson() => _$WriteLeaderboardRecordRequestLeaderboardRecordWriteToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// A request to submit a score to a leaderboard.
@JsonSerializable(explicitToJson: true)
class WriteLeaderboardRecordRequest{
  const WriteLeaderboardRecordRequest({
    required this.leaderboardId,
    required this.record,
  });

  /// The ID of the leaderboard to write to.
  @JsonKey(name:'leaderboard_id', defaultValue: '', toJson: _emptyStringToNull)
  final String leaderboardId;

  /// Record input.
  @JsonKey(name:'record')
  final WriteLeaderboardRecordRequestLeaderboardRecordWrite? record;

  factory WriteLeaderboardRecordRequest.fromJson(Map<String, dynamic> json) =>
    _$WriteLeaderboardRecordRequestFromJson(json);

  Map<String, dynamic> toJson() => _$WriteLeaderboardRecordRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// The object to store.
@JsonSerializable(explicitToJson: true)
class WriteStorageObject{
  const WriteStorageObject({
    required this.collection,
    required this.key,
    required this.value,
    required this.version,
    this.permissionRead,
    this.permissionWrite,
  });

  /// The collection to store the object.
  @JsonKey(name:'collection', defaultValue: '', toJson: _emptyStringToNull)
  final String collection;

  /// The key for the object within the collection.
  @JsonKey(name:'key', defaultValue: '', toJson: _emptyStringToNull)
  final String key;

  /// The value of the object.
  @JsonKey(name:'value', defaultValue: '', toJson: _emptyStringToNull)
  final String value;

  /// The version hash of the object to check. Possible values are: ["", "*", "#hash#"].
  @JsonKey(name:'version', defaultValue: '', toJson: _emptyStringToNull)
  final String version;

  /// The read access permissions for the object.
  @JsonKey(name:'permission_read')
  final int? permissionRead;

  /// The write access permissions for the object.
  @JsonKey(name:'permission_write')
  final int? permissionWrite;

  factory WriteStorageObject.fromJson(Map<String, dynamic> json) =>
    _$WriteStorageObjectFromJson(json);

  Map<String, dynamic> toJson() => _$WriteStorageObjectToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Write objects to the storage engine.
@JsonSerializable(explicitToJson: true)
class WriteStorageObjectsRequest{
  const WriteStorageObjectsRequest({
    required this.objects,
  });

  /// The objects to store on the server.
  @JsonKey(name:'objects', defaultValue: [])
  final List<WriteStorageObject> objects;

  factory WriteStorageObjectsRequest.fromJson(Map<String, dynamic> json) =>
    _$WriteStorageObjectsRequestFromJson(json);

  Map<String, dynamic> toJson() => _$WriteStorageObjectsRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// Record values to write.
@JsonSerializable(explicitToJson: true)
class WriteTournamentRecordRequestTournamentRecordWrite{
  const WriteTournamentRecordRequestTournamentRecordWrite({
    required this.score,
    this.subscore,
    this.metadata,
    required this.operator_,
  });

  /// The score value to submit.
  @JsonKey(name:'score', defaultValue: '0')
  final String score;

  /// An optional secondary value.
  @JsonKey(name:'subscore')
  final String? subscore;

  /// A JSON object of additional properties (optional).
  @JsonKey(name:'metadata')
  final String? metadata;

  /// Operator override.
  @JsonKey(name:'operator', unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
  final Operator? operator_;

  factory WriteTournamentRecordRequestTournamentRecordWrite.fromJson(Map<String, dynamic> json) =>
    _$WriteTournamentRecordRequestTournamentRecordWriteFromJson(json);

  Map<String, dynamic> toJson() => _$WriteTournamentRecordRequestTournamentRecordWriteToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// A request to submit a score to a tournament.
@JsonSerializable(explicitToJson: true)
class WriteTournamentRecordRequest{
  const WriteTournamentRecordRequest({
    required this.tournamentId,
    required this.record,
  });

  /// The tournament ID to write the record for.
  @JsonKey(name:'tournament_id', defaultValue: '', toJson: _emptyStringToNull)
  final String tournamentId;

  /// Record input.
  @JsonKey(name:'record')
  final WriteTournamentRecordRequestTournamentRecordWrite? record;

  factory WriteTournamentRecordRequest.fromJson(Map<String, dynamic> json) =>
    _$WriteTournamentRecordRequestFromJson(json);

  Map<String, dynamic> toJson() => _$WriteTournamentRecordRequestToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// A request to list parties.
@JsonSerializable(explicitToJson: true)
class ListPartiesRequest{
  const ListPartiesRequest({
    this.limit,
    this.open,
    this.query,
    this.cursor,
  });

  /// Limit the number of returned parties.
  @JsonKey(name:'limit')
  final int? limit;

  /// Optionally filter by open/closed parties.
  @JsonKey(name:'open')
  final bool? open;

  /// Arbitrary label query.
  @JsonKey(name:'query')
  final String? query;

  /// Cursor for the next page of results, if any.
  @JsonKey(name:'cursor')
  final String? cursor;

  factory ListPartiesRequest.fromJson(Map<String, dynamic> json) =>
    _$ListPartiesRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ListPartiesRequestToJson(this);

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
    required this.label,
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

  /// The party label, if any.
  @JsonKey(name:'label', defaultValue: '', toJson: _emptyStringToNull)
  final String label;

  factory Party.fromJson(Map<String, dynamic> json) =>
    _$PartyFromJson(json);

  Map<String, dynamic> toJson() => _$PartyToJson(this);

  @override
  String toString() => jsonEncode(this);
}

/// A list of realtime matches.
@JsonSerializable(explicitToJson: true)
class PartyList{
  const PartyList({
    this.cursor,
    required this.parties,
  });

  /// A cursor to send when retrieving the next page, if any.
  @JsonKey(name:'cursor')
  final String? cursor;

  /// A number of parties corresponding to a list operation.
  @JsonKey(name:'parties', defaultValue: [])
  final List<Party> parties;

  factory PartyList.fromJson(Map<String, dynamic> json) =>
    _$PartyListFromJson(json);

  Map<String, dynamic> toJson() => _$PartyListToJson(this);

  @override
  String toString() => jsonEncode(this);
}
