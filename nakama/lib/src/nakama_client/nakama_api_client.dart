import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:nakama/nakama.dart';
import 'package:nakama/src/models/account.dart' as model;
import 'package:nakama/src/models/channel_message.dart' as model;
import 'package:nakama/src/models/friends.dart' as model;
import 'package:nakama/src/models/group.dart' as model;
import 'package:nakama/src/models/leaderboard.dart' as model;
import 'package:nakama/src/models/match.dart' as model;
import 'package:nakama/src/models/matchmaker.dart' as model;
import 'package:nakama/src/models/notification.dart' as model;
import 'package:nakama/src/models/party.dart' as model;
import 'package:nakama/src/models/purchase.dart' as model;
import 'package:nakama/src/models/response_error.dart';
import 'package:nakama/src/models/session.dart' as model;
import 'package:nakama/src/models/storage.dart' as model;
import 'package:nakama/src/models/subscription.dart' as model;
import 'package:nakama/src/models/tournament.dart' as model;
import 'package:nakama/src/rest/nakama_api.gen.dart' as rest;
import 'package:nakama/src/rest/nakama_http.gen.dart' as rest;
import 'package:nakama/src/retry/retry.dart';
import 'package:nakama/src/retry/retry_interceptor.dart';

const _kDefaultAppKey = 'default';

/// Base class for communicating with Nakama via API.
/// [NakamaGrpcClient] abstracts the API calls and handles authentication
/// for you.
class NakamaRestApiClient extends NakamaBaseClient {
  static final Map<String, NakamaRestApiClient> _clients = {};

  late final rest.ApiClient _api;

  /// The key used to authenticate with the server without a session.
  /// Defaults to "defaultkey".
  late final String serverKey;

  late final Uri apiBaseUrl;

  /// Temporarily holds the current valid session to use in the Chopper
  /// interceptor for JWT auth.
  model.Session? _session;

  /// Either inits and returns a new instance of [NakamaRestApiClient] or
  /// returns a already initialized one.
  factory NakamaRestApiClient.init({
    String? host,
    String? serverKey,
    String key = _kDefaultAppKey,
    int port = 7350,
    String path = '',
    bool ssl = false,
    RetryConfiguration? retryConfiguration = const RetryConfiguration(),
  }) {
    if (_clients.containsKey(key)) {
      return _clients[key]!;
    }

    // Not yet initialized -> check if we've got all parameters to do so
    if (host == null || serverKey == null) {
      throw Exception(
        'Not yet initialized, need parameters [host] and [serverKey] to initialize.',
      );
    }

    // Create a new instance of this with given parameters.
    return _clients[key] = NakamaRestApiClient._(
      host: host,
      port: port,
      path: path,
      serverKey: serverKey,
      ssl: ssl,
      retryConfiguration: retryConfiguration,
    );
  }

  NakamaRestApiClient._({
    required String host,
    required String serverKey,
    required int port,
    required String path,
    required bool ssl,
    required RetryConfiguration? retryConfiguration,
  }) {
    apiBaseUrl = Uri(
      host: host,
      scheme: ssl ? 'https' : 'http',
      port: port,
      path: path,
    );
    const requestTimeout = Duration(seconds: 10);
    final dio = Dio(
      BaseOptions(
        baseUrl: apiBaseUrl.toString(),
        connectTimeout: requestTimeout,
        sendTimeout: requestTimeout,
        receiveTimeout: requestTimeout,
      ),
    );
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          if (_session != null) {
            options.headers.putIfAbsent(
              'Authorization',
              () => 'Bearer ${_session!.token}',
            );
          } else {
            options.headers.putIfAbsent(
              'Authorization',
              () => 'Basic ${base64Encode('$serverKey:'.codeUnits)}',
            );
          }

          handler.next(options);
        },
      ),
    );
    dio.interceptors.add(RetryInterceptor(dio, retryConfiguration));
    _api = rest.ApiClient(dio, baseUrl: apiBaseUrl.toString());
  }

  /// Handles errors and returns a [ResponseError] if the error is a [DioException] and the response data is not null.
  /// Otherwise it returns the error as is.
  Exception _handleError(Exception e) {
    if (e is DioException) {
      return e.response != null ? ResponseError.fromJson(e.response!.data) : e;
    } else {
      return e;
    }
  }

  @override
  Future<model.Session> sessionRefresh({
    required model.Session session,
    Map<String, String>? vars,
  }) async {
    if (session.refreshToken == null) {
      throw Exception('Session does not have a refresh token.');
    }

    try {
      final newSession = await _api.sessionRefresh(
        body: rest.SessionRefreshRequest(
          token: session.refreshToken!,
          vars: vars ?? {},
        ),
      );
      return model.Session.fromApi(newSession);
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> sessionLogout({required model.Session session}) async {
    _session = session;
    try {
      await _api.sessionLogout(
        body: rest.SessionLogoutRequest(
          refreshToken: session.refreshToken!,
          token: session.token,
        ),
      );
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<model.Session> authenticateEmail({
    String? email,
    String? username,
    required String password,
    bool create = false,
    Map<String, String>? vars,
  }) async {
    _session = null;
    try {
      final session = await _api.authenticateEmail(
        account: rest.AccountEmail(
          email: email ?? '',
          password: password,
          vars: vars ?? {},
        ),
        username: username,
        create: create,
      );
      return model.Session.fromApi(session);
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> linkEmail({
    required model.Session session,
    required String email,
    required String password,
    Map<String, String>? vars,
  }) async {
    try {
      await _api.linkEmail(
        body: rest.AccountEmail(
          email: email,
          password: password,
          vars: vars ?? {},
        ),
      );
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> unlinkEmail({
    required model.Session session,
    required String email,
    required String password,
    Map<String, String>? vars,
  }) async {
    try {
      await _api.unlinkEmail(
        body: rest.AccountEmail(
          email: email,
          password: password,
          vars: vars ?? {},
        ),
      );
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<model.Session> authenticateDevice({
    required String deviceId,
    bool create = true,
    String? username,
    Map<String, String>? vars,
  }) async {
    _session = null;

    try {
      final session = await _api.authenticateDevice(
        account: rest.AccountDevice(id: deviceId, vars: vars ?? {}),
        create: create,
        username: username,
      );
      return model.Session.fromApi(session);
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> linkDevice({
    required model.Session session,
    required String deviceId,
    Map<String, String>? vars,
  }) async {
    try {
      await _api.linkDevice(
        body: rest.AccountDevice(id: deviceId, vars: vars ?? {}),
      );
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> unlinkDevice({
    required model.Session session,
    required String deviceId,
    Map<String, String>? vars,
  }) async {
    try {
      await _api.unlinkDevice(
        body: rest.AccountDevice(id: deviceId, vars: vars ?? {}),
      );
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<model.Session> authenticateFacebook({
    required String token,
    bool create = true,
    String? username,
    Map<String, String>? vars,
    bool import = false,
  }) async {
    _session = null;

    try {
      final session = await _api.authenticateFacebook(
        account: rest.AccountFacebook(token: token, vars: vars ?? {}),
        sync: import,
        create: create,
        username: username,
      );
      return model.Session.fromApi(session);
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> linkFacebook({
    required model.Session session,
    required String token,
    bool import = false,
    Map<String, String>? vars,
  }) async {
    try {
      await _api.linkFacebook(
        account: rest.AccountFacebook(token: token, vars: vars ?? {}),
        sync: import,
      );
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> unlinkFacebook({
    required model.Session session,
    required String token,
    Map<String, String>? vars,
  }) async {
    try {
      await _api.unlinkFacebook(
        body: rest.AccountFacebook(token: token, vars: vars ?? {}),
      );
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<model.Session> authenticateGoogle({
    required String token,
    bool create = true,
    String? username,
    Map<String, String>? vars,
  }) async {
    _session = null;

    try {
      final session = await _api.authenticateGoogle(
        account: rest.AccountGoogle(token: token, vars: vars ?? {}),
        create: create,
        username: username,
      );
      return model.Session.fromApi(session);
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> linkGoogle({
    required model.Session session,
    required String token,
    Map<String, String>? vars,
  }) async {
    try {
      await _api.linkGoogle(
        account: rest.AccountGoogle(token: token, vars: vars ?? {}),
      );
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> unlinkGoogle({
    required model.Session session,
    required String token,
    Map<String, String>? vars,
  }) async {
    try {
      await _api.unlinkGoogle(
        body: rest.AccountGoogle(token: token, vars: vars ?? {}),
      );
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<model.Session> authenticateApple({
    required String token,
    bool create = true,
    String? username,
    Map<String, String>? vars,
  }) async {
    _session = null;

    try {
      final session = await _api.authenticateApple(
        account: rest.AccountApple(token: token, vars: vars ?? {}),
        create: create,
        username: username,
      );
      return model.Session.fromApi(session);
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> linkApple({
    required model.Session session,
    required String token,
    Map<String, String>? vars,
  }) async {
    try {
      await _api.linkApple(
        account: rest.AccountApple(token: token, vars: vars ?? {}),
      );
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> unlinkApple({
    required model.Session session,
    required String token,
    Map<String, String>? vars,
  }) async {
    try {
      await _api.unlinkApple(
        body: rest.AccountApple(token: token, vars: vars ?? {}),
      );
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<model.Session> authenticateFacebookInstantGame({
    required String signedPlayerInfo,
    bool create = true,
    String? username,
    Map<String, String>? vars,
  }) async {
    _session = null;

    try {
      final session = await _api.authenticateFacebookInstantGame(
        account: rest.AccountFacebookInstantGame(
          signedPlayerInfo: signedPlayerInfo,
          vars: vars ?? {},
        ),
        create: create,
        username: username,
      );
      return model.Session.fromApi(session);
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> linkFacebookInstantGame({
    required model.Session session,
    required String signedPlayerInfo,
    Map<String, String>? vars,
  }) async {
    try {
      await _api.linkFacebookInstantGame(
        body: rest.AccountFacebookInstantGame(
          signedPlayerInfo: signedPlayerInfo,
          vars: vars ?? {},
        ),
      );
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> unlinkFacebookInstantGame({
    required model.Session session,
    required String signedPlayerInfo,
    Map<String, String>? vars,
  }) async {
    try {
      await _api.unlinkFacebookInstantGame(
        body: rest.AccountFacebookInstantGame(
          signedPlayerInfo: signedPlayerInfo,
          vars: vars ?? {},
        ),
      );
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<model.Session> authenticateGameCenter({
    required String playerId,
    required String bundleId,
    required int timestampSeconds,
    required String salt,
    required String signature,
    required String publicKeyUrl,
    bool create = true,
    String? username,
    Map<String, String>? vars,
  }) async {
    _session = null;

    try {
      final session = await _api.authenticateGameCenter(
        account: rest.AccountGameCenter(
          playerId: playerId,
          bundleId: bundleId,
          timestampSeconds: timestampSeconds.toString(),
          salt: salt,
          signature: signature,
          publicKeyUrl: publicKeyUrl,
          vars: vars ?? {},
        ),
        create: create,
        username: username,
      );
      return model.Session.fromApi(session);
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> linkGameCenter({
    required model.Session session,
    required String playerId,
    required String bundleId,
    required int timestampSeconds,
    required String salt,
    required String signature,
    required String publicKeyUrl,
    Map<String, String>? vars,
  }) async {
    try {
      await _api.linkGameCenter(
        body: rest.AccountGameCenter(
          playerId: playerId,
          bundleId: bundleId,
          timestampSeconds: timestampSeconds.toString(),
          salt: salt,
          signature: signature,
          publicKeyUrl: publicKeyUrl,
          vars: vars ?? {},
        ),
      );
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> unlinkGameCenter({
    required model.Session session,
    required String playerId,
    required String bundleId,
    required int timestampSeconds,
    required String salt,
    required String signature,
    required String publicKeyUrl,
    Map<String, String>? vars,
  }) async {
    try {
      await _api.unlinkGameCenter(
        body: rest.AccountGameCenter(
          playerId: playerId,
          bundleId: bundleId,
          timestampSeconds: timestampSeconds.toString(),
          salt: salt,
          signature: signature,
          publicKeyUrl: publicKeyUrl,
          vars: vars ?? {},
        ),
      );
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<model.Session> authenticateSteam({
    required String token,
    bool create = true,
    String? username,
    Map<String, String>? vars,
    bool import = false,
  }) async {
    _session = null;

    try {
      final session = await _api.authenticateSteam(
        account: rest.AccountSteam(token: token, vars: vars ?? {}),
        create: create,
        username: username,
        sync: import,
      );
      return model.Session.fromApi(session);
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> linkSteam({
    required model.Session session,
    required String token,
    Map<String, String>? vars,
    bool import = false,
  }) async {
    try {
      await _api.linkSteam(
        body: rest.LinkSteamRequest(
          account: rest.AccountSteam(token: token, vars: vars ?? {}),
          sync: import,
        ),
      );
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> unlinkSteam({
    required model.Session session,
    required String token,
    Map<String, String>? vars,
    bool import = false,
  }) async {
    try {
      await _api.unlinkSteam(
        body: rest.AccountSteam(token: token, vars: vars ?? {}),
      );
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<model.Session> authenticateCustom({
    required String id,
    bool create = true,
    String? username,
    Map<String, String>? vars,
  }) async {
    _session = null;
    try {
      final session = await _api.authenticateCustom(
        account: rest.AccountCustom(id: id, vars: vars ?? {}),
        create: create,
        username: username,
      );
      return model.Session.fromApi(session);
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> linkCustom({
    required model.Session session,
    required String id,
    Map<String, String>? vars,
  }) async {
    try {
      await _api.linkCustom(
        body: rest.AccountCustom(id: id, vars: vars ?? {}),
      );
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> unlinkCustom({
    required model.Session session,
    required String id,
    Map<String, String>? vars,
  }) async {
    try {
      await _api.unlinkCustom(
        body: rest.AccountCustom(id: id, vars: vars ?? {}),
      );
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> importFacebookFriends({
    required model.Session session,
    required String token,
    bool reset = false,
    Map<String, String>? vars,
  }) async {
    _session = session;

    try {
      await _api.importFacebookFriends(
        account: rest.AccountFacebook(token: token, vars: vars ?? {}),
        reset: reset,
      );
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> importSteamFriends({
    required model.Session session,
    required String token,
    bool reset = false,
    Map<String, String>? vars,
  }) async {
    _session = session;

    try {
      await _api.importSteamFriends(
        account: rest.AccountSteam(token: token, vars: vars ?? {}),
        reset: reset,
      );
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<model.Account> getAccount(model.Session session) async {
    _session = session;

    try {
      final account = await _api.getAccount();

      return model.Account.fromJson(account.toJson());
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> updateAccount({
    required model.Session session,
    String? username,
    String? displayName,
    String? avatarUrl,
    String? langTag,
    String? location,
    String? timezone,
  }) async {
    _session = session;

    try {
      await _api.updateAccount(
        body: rest.UpdateAccountRequest(
          username: username,
          displayName: displayName,
          avatarUrl: avatarUrl,
          langTag: langTag,
          location: location,
          timezone: timezone,
        ),
      );
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> deleteAccount({required model.Session session}) async {
    _session = session;

    try {
      await _api.deleteAccount();
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<List<model.User>> getUsers({
    required model.Session session,
    List<String>? facebookIds,
    required List<String> ids,
    List<String>? usernames,
  }) async {
    _session = session;
    try {
      final users = await _api.getUsers(
        ids: ids,
        usernames: usernames ?? [],
        facebookIds: facebookIds ?? [],
      );

      return users.users
          .map((e) => model.User.fromJson(e.toJson()))
          .toList(growable: false);
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> writeStorageObjects({
    required model.Session session,
    required Iterable<model.StorageObjectWrite> objects,
  }) async {
    _session = session;

    try {
      await _api.writeStorageObjects(
        body: rest.WriteStorageObjectsRequest(
          objects: objects
              .map(
                (e) => rest.WriteStorageObject(
                  collection: e.collection,
                  key: e.key,
                  permissionRead: e.permissionRead?.index ?? 1,
                  permissionWrite: e.permissionWrite?.index ?? 1,
                  value: e.value,
                  version: e.version ?? '',
                ),
              )
              .toList(growable: false),
        ),
      );
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<model.StorageObjectList> listStorageObjects({
    required model.Session session,
    required String collection,
    String? cursor,
    String? userId,
    int? limit = defaultLimit,
  }) async {
    _session = session;

    try {
      final objects = await _api.listStorageObjects(
        collection: collection,
        userId: userId,
        limit: limit,
        cursor: cursor,
      );

      return model.StorageObjectList.fromJson(objects.toJson());
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<List<model.StorageObject>> readStorageObjects({
    required model.Session session,
    required Iterable<model.StorageObjectId> objectIds,
  }) async {
    _session = session;

    try {
      final objects = await _api.readStorageObjects(
        body: rest.ReadStorageObjectsRequest(
          objectIds: objectIds
              .map(
                (e) => rest.ReadStorageObjectId(
                  collection: e.collection,
                  key: e.key,
                  userId: e.userId ?? '',
                ),
              )
              .toList(growable: false),
        ),
      );

      return objects.objects
          .map((e) => model.StorageObject.fromJson(e.toJson()))
          .toList(growable: false);
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> deleteStorageObjects({
    required model.Session session,
    required Iterable<model.StorageObjectId> objectIds,
  }) async {
    _session = session;

    try {
      await _api.deleteStorageObjects(
        body: rest.DeleteStorageObjectsRequest(
          objectIds: objectIds
              .map(
                (e) => rest.DeleteStorageObjectId(
                  collection: e.collection,
                  key: e.key,
                  version: e.version ?? '',
                ),
              )
              .toList(growable: false),
        ),
      );
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<model.ChannelMessageList> listChannelMessages({
    required model.Session session,
    required String channelId,
    int limit = defaultLimit,
    bool? forward,
    String? cursor,
  }) async {
    _session = session;

    try {
      final res = await _api.listChannelMessages(
        channelId: channelId,
        limit: limit,
        forward: forward,
        cursor: cursor,
      );

      return model.ChannelMessageList.fromJson(res.toJson());
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<model.LeaderboardRecordList> listLeaderboardRecords({
    required model.Session session,
    required String leaderboardName,
    List<String>? ownerIds,
    int limit = defaultLimit,
    String? cursor,
    DateTime? expiry,
  }) async {
    _session = session;

    try {
      final res = await _api.listLeaderboardRecords(
        leaderboardId: leaderboardName,
        ownerIds: ownerIds ?? [],
        limit: limit,
        cursor: cursor,
        expiry: expiry == null
            ? null
            : (expiry.millisecondsSinceEpoch ~/ 1000).toString(),
      );

      return model.LeaderboardRecordList.fromJson(res.toJson());
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<model.LeaderboardRecordList> listLeaderboardRecordsAroundOwner({
    required model.Session session,
    required String leaderboardName,
    required String ownerId,
    int limit = defaultLimit,
    DateTime? expiry,
  }) async {
    _session = session;

    try {
      final res = await _api.listLeaderboardRecordsAroundOwner(
        leaderboardId: leaderboardName,
        ownerId: ownerId,
        limit: limit,
        expiry: expiry == null
            ? null
            : (expiry.millisecondsSinceEpoch ~/ 1000).toString(),
      );

      return model.LeaderboardRecordList.fromJson(res.toJson());
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<model.LeaderboardRecord> writeLeaderboardRecord({
    required model.Session session,
    required String leaderboardName,
    required int score,
    int? subscore,
    String? metadata,
    LeaderboardOperator? operator,
  }) async {
    _session = session;

    try {
      final res = await _api.writeLeaderboardRecord(
        leaderboardId: leaderboardName,
        record: rest.WriteLeaderboardRecordRequestLeaderboardRecordWrite(
          score: score.toString(),
          subscore: (subscore ?? 0).toString(),
          metadata: metadata ?? '',
          operator_: rest.Operator.values[operator?.index ?? 0],
        ),
      );

      return model.LeaderboardRecord.fromJson(res.toJson());
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> deleteLeaderboardRecord({
    required model.Session session,
    required String leaderboardName,
  }) async {
    _session = session;

    try {
      await _api.deleteLeaderboardRecord(leaderboardId: leaderboardName);
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> addFriends({
    required model.Session session,
    required List<String> ids,
    List<String>? usernames,
  }) async {
    _session = session;

    try {
      await _api.addFriends(ids: ids, usernames: usernames ?? []);
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<model.FriendsList> listFriends({
    required model.Session session,
    FriendshipState? friendshipState,
    int limit = defaultLimit,
    String? cursor,
  }) async {
    _session = session;

    try {
      final res = await _api.listFriends(
        cursor: cursor,
        limit: limit,
        state: friendshipState?.index,
      );

      return model.FriendsList.fromJson(res.toJson());
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<model.FriendsOfFriendsList> listFriendsOfFriends({
    required model.Session session,
    int limit = defaultLimit,
    String? cursor,
  }) async {
    _session = session;

    try {
      final res = await _api.listFriendsOfFriends(cursor: cursor, limit: limit);

      return model.FriendsOfFriendsList.fromJson(res.toJson());
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> deleteFriends({
    required model.Session session,
    required List<String> ids,
    List<String>? usernames,
  }) async {
    _session = session;

    try {
      await _api.deleteFriends(ids: ids, usernames: usernames ?? []);
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> blockFriends({
    required model.Session session,
    required List<String> ids,
    List<String>? usernames,
  }) async {
    _session = session;

    try {
      await _api.blockFriends(ids: ids, usernames: usernames ?? []);
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<model.Group> createGroup({
    required model.Session session,
    required String name,
    String? avatarUrl,
    String? description,
    String? langTag,
    int? maxCount,
    bool? open,
  }) async {
    _session = session;

    try {
      final res = await _api.createGroup(
        body: rest.CreateGroupRequest(
          name: name,
          avatarUrl: avatarUrl ?? '',
          description: description ?? '',
          langTag: langTag ?? '',
          maxCount: maxCount ?? 100,
          open: open ?? false,
        ),
      );

      return model.Group.fromJson(res.toJson());
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> updateGroup({
    required model.Session session,
    required String groupId,
    required String? name,
    String? avatarUrl,
    String? description,
    required String? langTag,
    bool? open,
  }) async {
    _session = session;

    try {
      await _api.updateGroup(
        groupId: groupId,
        body: rest.UpdateGroupRequest(
          groupId: groupId,
          name: name,
          open: open,
          avatarUrl: avatarUrl,
          description: description,
          langTag: langTag,
        ),
      );
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<model.GroupList> listGroups({
    required model.Session session,
    String? name,
    String? cursor,
    String? langTag,
    int? members,
    bool? open,
    int limit = defaultLimit,
  }) async {
    _session = session;

    try {
      final res = await _api.listGroups(
        cursor: cursor,
        langTag: langTag,
        limit: limit,
        members: members,
        name: name,
        open: open,
      );

      return model.GroupList.fromJson(res.toJson());
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> deleteGroup({
    required model.Session session,
    required String groupId,
  }) async {
    _session = session;

    try {
      await _api.deleteGroup(groupId: groupId);
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> joinGroup({
    required model.Session session,
    required String groupId,
  }) async {
    _session = session;

    try {
      await _api.joinGroup(groupId: groupId);
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<model.UserGroupList> listUserGroups({
    required model.Session session,
    String? cursor,
    int limit = defaultLimit,
    GroupMembershipState? state,
    String? userId,
  }) async {
    _session = session;

    try {
      final res = await _api.listUserGroups(
        cursor: cursor,
        limit: limit,
        state: state?.index,
        userId: userId ?? session.userId,
      );

      return model.UserGroupList.fromJson(res.toJson());
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<model.GroupUserList> listGroupUsers({
    required model.Session session,
    required String groupId,
    String? cursor,
    int limit = defaultLimit,
    GroupMembershipState? state,
  }) async {
    _session = session;

    try {
      final res = await _api.listGroupUsers(
        groupId: groupId,
        cursor: cursor,
        limit: limit,
        state: state?.index,
      );

      return model.GroupUserList.fromJson(res.toJson());
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> addGroupUsers({
    required model.Session session,
    required String groupId,
    required Iterable<String> userIds,
  }) async {
    _session = session;

    try {
      await _api.addGroupUsers(
        groupId: groupId,
        userIds: userIds.toList(growable: false),
      );
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> promoteGroupUsers({
    required model.Session session,
    required String groupId,
    required Iterable<String> userIds,
  }) async {
    _session = session;

    try {
      await _api.promoteGroupUsers(
        groupId: groupId,
        userIds: userIds.toList(growable: false),
      );
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> demoteGroupUsers({
    required model.Session session,
    required String groupId,
    required Iterable<String> userIds,
  }) async {
    _session = session;

    try {
      await _api.demoteGroupUsers(
        groupId: groupId,
        userIds: userIds.toList(growable: false),
      );
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> kickGroupUsers({
    required model.Session session,
    required String groupId,
    required Iterable<String> userIds,
  }) async {
    _session = session;

    try {
      await _api.kickGroupUsers(
        groupId: groupId,
        userIds: userIds.toList(growable: false),
      );
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> banGroupUsers({
    required model.Session session,
    required String groupId,
    required Iterable<String> userIds,
  }) async {
    _session = session;

    try {
      await _api.banGroupUsers(
        groupId: groupId,
        userIds: userIds.toList(growable: false),
      );
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> leaveGroup({
    required model.Session session,
    required String groupId,
  }) async {
    _session = session;

    try {
      await _api.leaveGroup(groupId: groupId);
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<model.NotificationList> listNotifications({
    required model.Session session,
    int limit = defaultLimit,
    String? cursor,
  }) async {
    _session = session;

    try {
      final res = await _api.listNotifications(
        limit: limit,
        cacheableCursor: cursor,
      );

      return model.NotificationList.fromJson(res.toJson());
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> deleteNotifications({
    required model.Session session,
    required Iterable<String> notificationIds,
  }) async {
    _session = session;

    try {
      await _api.deleteNotifications(
        ids: notificationIds.toList(growable: false),
      );
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<List<model.Match>> listMatches({
    required model.Session session,
    bool? authoritative,
    String? label,
    int limit = defaultLimit,
    int? maxSize,
    int? minSize,
    String? query,
  }) async {
    _session = session;

    try {
      final res = await _api.listMatches(
        authoritative: authoritative,
        label: label,
        limit: limit,
        maxSize: maxSize,
        minSize: minSize,
        query: query,
      );

      return res.matches
          .map((e) {
            final json = e.toJson();
            json['runtimeType'] = 'default';
            // The REST Match has a nullable label and no presences, both required in the domain model.
            json['label'] ??= '';
            json['presences'] ??= <Map<String, dynamic>>[];
            return model.Match.fromJson(json);
          })
          .toList(growable: false);
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> joinTournament({
    required model.Session session,
    required String tournamentId,
  }) async {
    _session = session;

    try {
      await _api.joinTournament(tournamentId: tournamentId);
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<model.TournamentList> listTournaments({
    required model.Session session,
    int? categoryStart,
    int? categoryEnd,
    String? cursor,
    DateTime? startTime,
    DateTime? endTime,
    int limit = defaultLimit,
  }) async {
    _session = session;

    try {
      final res = await _api.listTournaments(
        categoryStart: categoryStart,
        categoryEnd: categoryEnd,
        cursor: cursor,
        startTime: startTime != null
            ? startTime.millisecondsSinceEpoch ~/ 1000
            : null,
        endTime: endTime != null
            ? endTime.millisecondsSinceEpoch ~/ 1000
            : null,
        limit: limit,
      );

      return model.TournamentList.fromJson(res.toJson());
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<model.TournamentRecordList> listTournamentRecords({
    required model.Session session,
    required String tournamentId,
    required Iterable<String> ownerIds,
    int? expiry,
    int limit = defaultLimit,
    String? cursor,
  }) async {
    _session = session;

    try {
      final res = await _api.listTournamentRecords(
        ownerIds: ownerIds.toList(growable: false),
        tournamentId: tournamentId,
        cursor: cursor,
        expiry: expiry?.toString(),
        limit: limit,
      );

      return model.TournamentRecordList.fromJson(res.toJson());
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<model.TournamentRecordList> listTournamentRecordsAroundOwner({
    required model.Session session,
    required String tournamentId,
    required String ownerId,
    int? expiry,
    int limit = defaultLimit,
  }) async {
    _session = session;

    try {
      final res = await _api.listTournamentRecordsAroundOwner(
        ownerId: ownerId,
        tournamentId: tournamentId,
        expiry: expiry?.toString(),
        limit: limit,
      );

      return model.TournamentRecordList.fromJson(res.toJson());
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<model.LeaderboardRecord> writeTournamentRecord({
    required model.Session session,
    required String tournamentId,
    String? metadata,
    LeaderboardOperator? operator,
    int? score,
    int? subscore,
  }) async {
    _session = session;

    try {
      final res = await _api.writeTournamentRecord(
        tournamentId: tournamentId,
        record: rest.WriteTournamentRecordRequestTournamentRecordWrite(
          metadata: metadata ?? '',
          score: score.toString(),
          subscore: (subscore ?? 0).toString(),
          operator_: rest.Operator.values[operator?.index ?? 0],
        ),
      );

      return model.LeaderboardRecord.fromJson(res.toJson());
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> deleteTournamentRecord({
    required model.Session session,
    required String tournamentId,
  }) async {
    _session = session;

    try {
      await _api.deleteTournamentRecord(tournamentId: tournamentId);
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<model.PartyList> listParties({
    required model.Session session,
    int limit = defaultLimit,
    bool? open,
    String? query,
    String? cursor,
  }) async {
    _session = session;

    try {
      final res = await _api.listParties(
        limit: limit,
        open: open,
        query: query,
        cursor: cursor,
      );

      return model.PartyList.fromJson(res.toJson());
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<model.MatchmakerStats> getMatchmakerStats({
    required model.Session session,
  }) async {
    _session = session;

    try {
      final res = await _api.getMatchmakerStats();

      return model.MatchmakerStats.fromJson(res.toJson());
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<model.ValidatePurchaseResponse> validatePurchaseFacebookInstant({
    required model.Session session,
    required String signedRequest,
    bool persist = true,
  }) async {
    _session = session;

    try {
      final res = await _api.validatePurchaseFacebookInstant(
        body: rest.ValidatePurchaseFacebookInstantRequest(
          signedRequest: signedRequest,
          persist: persist,
        ),
      );

      return model.ValidatePurchaseResponse.fromJson(res.toJson());
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<String?> rpc({
    required model.Session session,
    required String id,
    String? payload,
  }) async {
    _session = session;

    try {
      rest.Rpc res;

      if (payload == null) {
        res = await _api.rpcFunc(id: id, payload: jsonEncode(''));
      } else {
        res = await _api.rpcFunc(id: id, payload: jsonEncode(payload));
      }

      return res.payload;
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<String?> rpcWithHttpKey({
    required String httpKey,
    required String id,
    String? payload,
  }) async {
    _session = null;

    try {
      rest.Rpc res;

      if (payload == null) {
        res = await _api.rpcFunc(
          id: id,
          payload: jsonEncode(''),
          httpKey: httpKey,
        );
      } else {
        res = await _api.rpcFunc(
          id: id,
          payload: jsonEncode(payload),
          httpKey: httpKey,
        );
      }

      return res.payload;
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<model.Session> authenticate({
    required String provider,
    Map<String, dynamic>? payload,
    bool create = true,
    String? username,
    Map<String, String>? vars,
  }) async {
    _session = null;

    try {
      final session = await _api.authenticate(
        account: rest.AccountProvider(
          provider: provider,
          payload: payload,
          vars: vars ?? {},
        ),
        create: create,
        username: username,
      );
      return model.Session.fromApi(session);
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> link({
    required model.Session session,
    required String provider,
    Map<String, dynamic>? payload,
    Map<String, String>? vars,
  }) async {
    _session = session;

    try {
      await _api.link(
        body: rest.AccountProvider(
          provider: provider,
          payload: payload,
          vars: vars ?? {},
        ),
      );
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> unlink({
    required model.Session session,
    required String provider,
    Map<String, dynamic>? payload,
    Map<String, String>? vars,
  }) async {
    _session = session;

    try {
      await _api.unlink(
        body: rest.AccountProvider(
          provider: provider,
          payload: payload,
          vars: vars ?? {},
        ),
      );
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> event({
    required model.Session session,
    required String name,
    Map<String, String> properties = const {},
    bool external = true,
    DateTime? timestamp,
  }) async {
    _session = session;

    try {
      await _api.event(
        body: rest.Event(
          name: name,
          properties: properties,
          external_: external,
          timestamp: timestamp?.toUtc(),
        ),
      );
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<model.ValidatePurchaseResponse> validatePurchaseApple({
    required model.Session session,
    required String receipt,
    bool persist = true,
  }) async {
    _session = session;

    try {
      final res = await _api.validatePurchaseApple(
        body: rest.ValidatePurchaseAppleRequest(
          receipt: receipt,
          persist: persist,
        ),
      );
      return model.ValidatePurchaseResponse.fromJson(res.toJson());
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<model.ValidatePurchaseResponse> validatePurchaseGoogle({
    required model.Session session,
    required String purchase,
    bool persist = true,
  }) async {
    _session = session;

    try {
      final res = await _api.validatePurchaseGoogle(
        body: rest.ValidatePurchaseGoogleRequest(
          purchase: purchase,
          persist: persist,
        ),
      );
      return model.ValidatePurchaseResponse.fromJson(res.toJson());
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<model.ValidatePurchaseResponse> validatePurchaseHuawei({
    required model.Session session,
    required String purchase,
    required String signature,
    bool persist = true,
  }) async {
    _session = session;

    try {
      final res = await _api.validatePurchaseHuawei(
        body: rest.ValidatePurchaseHuaweiRequest(
          purchase: purchase,
          signature: signature,
          persist: persist,
        ),
      );
      return model.ValidatePurchaseResponse.fromJson(res.toJson());
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<model.ValidatePurchaseResponse> validatePurchaseSamsung({
    required model.Session session,
    required String purchaseId,
    bool persist = true,
  }) async {
    _session = session;

    try {
      final res = await _api.validatePurchaseSamsung(
        body: rest.ValidatePurchaseSamsungRequest(
          purchaseId: purchaseId,
          persist: persist,
        ),
      );
      return model.ValidatePurchaseResponse.fromJson(res.toJson());
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<List<model.ValidatedPurchase>> validatePurchase({
    required model.Session session,
    required String provider,
    Map<String, dynamic>? payload,
    bool persist = true,
  }) async {
    _session = session;

    try {
      final res = await _api.validatePurchase(
        provider: provider,
        body: rest.ValidateIAPPurchaseRequest(
          provider: provider,
          payload: payload,
          persist: persist,
        ),
      );
      return res.purchase
          .map((e) => model.ValidatedPurchase.fromJson(e.toJson()))
          .toList(growable: false);
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<model.ValidateSubscriptionResponse> validateSubscriptionApple({
    required model.Session session,
    required String receipt,
    bool persist = true,
  }) async {
    _session = session;

    try {
      final res = await _api.validateSubscriptionApple(
        body: rest.ValidateSubscriptionAppleRequest(
          receipt: receipt,
          persist: persist,
        ),
      );
      return model.ValidateSubscriptionResponse.fromJson(res.toJson());
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<model.ValidateSubscriptionResponse> validateSubscriptionGoogle({
    required model.Session session,
    required String receipt,
    bool persist = true,
  }) async {
    _session = session;

    try {
      final res = await _api.validateSubscriptionGoogle(
        body: rest.ValidateSubscriptionGoogleRequest(
          receipt: receipt,
          persist: persist,
        ),
      );
      return model.ValidateSubscriptionResponse.fromJson(res.toJson());
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<List<model.ValidatedSubscription>> validateSubscription({
    required model.Session session,
    required String provider,
    Map<String, dynamic>? payload,
    bool persist = true,
  }) async {
    _session = session;

    try {
      final res = await _api.validateSubscription(
        provider: provider,
        body: rest.ValidateIAPSubscriptionRequest(
          provider: provider,
          payload: payload,
          persist: persist,
        ),
      );
      return res.subscription
          .map((e) => model.ValidatedSubscription.fromJson(e.toJson()))
          .toList(growable: false);
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<model.ValidatedSubscription> getSubscription({
    required model.Session session,
    required String productId,
  }) async {
    _session = session;

    try {
      final res = await _api.getSubscription(productId: productId);
      return model.ValidatedSubscription.fromJson(res.toJson());
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<model.SubscriptionList> listSubscriptions({
    required model.Session session,
    int? limit,
    String? cursor,
  }) async {
    _session = session;

    try {
      final res = await _api.listSubscriptions(
        body: rest.ListSubscriptionsRequest(limit: limit, cursor: cursor ?? ''),
      );
      return model.SubscriptionList.fromJson(res.toJson());
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> healthcheck() async {
    try {
      await _api.healthcheck();
    } on Exception catch (e) {
      throw _handleError(e);
    }
  }
}
