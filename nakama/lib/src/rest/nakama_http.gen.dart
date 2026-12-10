
import 'dart:async';
import 'package:dio/dio.dart';

import 'package:nakama/src/rest/nakama_api.gen.dart';
import 'package:retrofit/retrofit.dart';

part 'nakama_http.gen.g.dart';

// Code  generated from the Nakama protos. DO NOT EDIT.

@RestApi()
abstract class ApiClient {
  factory ApiClient(Dio dio, {String baseUrl}) = _ApiClient;

  /// Delete the current user's account.
  @DELETE('/v2/account')
  Future<void> deleteAccount();

  /// A healthcheck which load balancers can use to check the service.
  @GET('/healthcheck')
  Future<void> healthcheck();

  /// Fetch the current user's account.
  @GET('/v2/account')
  Future<Account> getAccount();

  /// Get matchmaker stats.
  @GET('/v2/matchmaker/stats')
  Future<MatchmakerStats> getMatchmakerStats();

  /// Refresh a user's session using a refresh token retrieved from a previous authentication request.
  @POST('/v2/account/session/refresh')
  Future<Session> sessionRefresh({
    @Body() required SessionRefreshRequest body,
  });

  /// Authenticate a user with an Apple ID against the server.
  @POST('/v2/account/authenticate/apple')
  Future<Session> authenticateApple({
    @Body() required AccountApple account,
    @Query('create') bool? create,
    @Query('username') String? username,
    @Query('import_email') bool? importEmail,
  });

  /// Authenticate a user with a custom id against the server.
  @POST('/v2/account/authenticate/custom')
  Future<Session> authenticateCustom({
    @Body() required AccountCustom account,
    @Query('create') bool? create,
    @Query('username') String? username,
  });

  /// Authenticate a user with a device id against the server.
  @POST('/v2/account/authenticate/device')
  Future<Session> authenticateDevice({
    @Body() required AccountDevice account,
    @Query('create') bool? create,
    @Query('username') String? username,
  });

  /// Authenticate a user with an email+password against the server.
  @POST('/v2/account/authenticate/email')
  Future<Session> authenticateEmail({
    @Body() required AccountEmail account,
    @Query('create') bool? create,
    @Query('username') String? username,
  });

  /// Authenticate a user with a Facebook OAuth token against the server.
  @POST('/v2/account/authenticate/facebook')
  Future<Session> authenticateFacebook({
    @Body() required AccountFacebook account,
    @Query('create') bool? create,
    @Query('username') String? username,
    @Query('sync') bool? sync,
    @Query('import_email') bool? importEmail,
  });

  /// Authenticate a user with a Facebook Instant Game token against the server.
  @POST('/v2/account/authenticate/facebookinstantgame')
  Future<Session> authenticateFacebookInstantGame({
    @Body() required AccountFacebookInstantGame account,
    @Query('create') bool? create,
    @Query('username') String? username,
  });

  /// Authenticate a user with Apple's GameCenter against the server.
  @POST('/v2/account/authenticate/gamecenter')
  Future<Session> authenticateGameCenter({
    @Body() required AccountGameCenter account,
    @Query('create') bool? create,
    @Query('username') String? username,
  });

  /// Authenticate a user with Google against the server.
  @POST('/v2/account/authenticate/google')
  Future<Session> authenticateGoogle({
    @Body() required AccountGoogle account,
    @Query('create') bool? create,
    @Query('username') String? username,
    @Query('import_email') bool? importEmail,
  });

  /// Authenticate a user with a runtime-registered provider against the server.
  @POST('/v2/account/authenticate')
  Future<Session> authenticate({
    @Body() required AccountProvider account,
    @Query('create') bool? create,
    @Query('username') String? username,
  });

  /// Authenticate a user with Steam against the server.
  @POST('/v2/account/authenticate/steam')
  Future<Session> authenticateSteam({
    @Body() required AccountSteam account,
    @Query('create') bool? create,
    @Query('username') String? username,
    @Query('sync') bool? sync,
  });

  /// Create a new group with the current user as the owner.
  @POST('/v2/group')
  Future<Group> createGroup({
    @Body() required CreateGroupRequest body,
  });

  /// Fetch zero or more users by ID and/or username.
  @GET('/v2/user')
  Future<Users> getUsers({
    @Query('ids') List<String>? ids,
    @Query('usernames') List<String>? usernames,
    @Query('facebook_ids') List<String>? facebookIds,
  });

  /// Get subscription by product id.
  @GET('/v2/iap/subscription/{product_id}')
  Future<ValidatedSubscription> getSubscription({
    @Path('product_id') required String productId,
  });

  /// List a channel's message history.
  @GET('/v2/channel/{channel_id}')
  Future<ChannelMessageList> listChannelMessages({
    @Path('channel_id') required String channelId,
    @Query('limit') int? limit,
    @Query('forward') bool? forward,
    @Query('cursor') String? cursor,
  });

  /// List all friends for the current user.
  @GET('/v2/friend')
  Future<FriendList> listFriends({
    @Query('limit') int? limit,
    @Query('state') int? state,
    @Query('cursor') String? cursor,
  });

  /// List friends of friends for the current user.
  @GET('/v2/friend/friends')
  Future<FriendsOfFriendsList> listFriendsOfFriends({
    @Query('limit') int? limit,
    @Query('cursor') String? cursor,
  });

  /// List groups based on given filters.
  @GET('/v2/group')
  Future<GroupList> listGroups({
    @Query('name') String? name,
    @Query('cursor') String? cursor,
    @Query('limit') int? limit,
    @Query('lang_tag') String? langTag,
    @Query('members') int? members,
    @Query('open') bool? open,
  });

  /// List all users that are part of a group.
  @GET('/v2/group/{group_id}/user')
  Future<GroupUserList> listGroupUsers({
    @Path('group_id') required String groupId,
    @Query('limit') int? limit,
    @Query('state') int? state,
    @Query('cursor') String? cursor,
  });

  /// List leaderboard records.
  @GET('/v2/leaderboard/{leaderboard_id}')
  Future<LeaderboardRecordList> listLeaderboardRecords({
    @Path('leaderboard_id') required String leaderboardId,
    @Query('limit') int? limit,
    @Query('cursor') String? cursor,
    @Query('expiry') String? expiry,
    @Query('owner_ids') List<String>? ownerIds,
  });

  /// List leaderboard records around the target ownerId.
  @GET('/v2/leaderboard/{leaderboard_id}/owner/{owner_id}')
  Future<LeaderboardRecordList> listLeaderboardRecordsAroundOwner({
    @Path('leaderboard_id') required String leaderboardId,
    @Path('owner_id') required String ownerId,
    @Query('limit') int? limit,
    @Query('expiry') String? expiry,
    @Query('cursor') String? cursor,
  });

  /// List running matches and optionally filter by matching criteria.
  @GET('/v2/match')
  Future<MatchList> listMatches({
    @Query('limit') int? limit,
    @Query('authoritative') bool? authoritative,
    @Query('label') String? label,
    @Query('min_size') int? minSize,
    @Query('max_size') int? maxSize,
    @Query('query') String? query,
  });

  /// List parties and optionally filter by matching criteria.
  @GET('/v2/party')
  Future<PartyList> listParties({
    @Query('limit') int? limit,
    @Query('open') bool? open,
    @Query('query') String? query,
    @Query('cursor') String? cursor,
  });

  /// Fetch list of notifications.
  @GET('/v2/notification')
  Future<NotificationList> listNotifications({
    @Query('limit') int? limit,
    @Query('cacheable_cursor') String? cacheableCursor,
  });

  /// List publicly readable storage objects in a given collection.
  @GET('/v2/storage/{collection}')
  Future<StorageObjectList> listStorageObjects({
    @Path('collection') required String collection,
    @Query('user_id') String? userId,
    @Query('limit') int? limit,
    @Query('cursor') String? cursor,
  });

  /// List user's subscriptions.
  @POST('/v2/iap/subscription')
  Future<SubscriptionList> listSubscriptions({
    @Body() required ListSubscriptionsRequest body,
  });

  /// List current or upcoming tournaments.
  @GET('/v2/tournament')
  Future<TournamentList> listTournaments({
    @Query('category_start') int? categoryStart,
    @Query('category_end') int? categoryEnd,
    @Query('start_time') int? startTime,
    @Query('end_time') int? endTime,
    @Query('limit') int? limit,
    @Query('cursor') String? cursor,
  });

  /// List tournament records.
  @GET('/v2/tournament/{tournament_id}')
  Future<TournamentRecordList> listTournamentRecords({
    @Path('tournament_id') required String tournamentId,
    @Query('limit') int? limit,
    @Query('cursor') String? cursor,
    @Query('expiry') String? expiry,
    @Query('owner_ids') List<String>? ownerIds,
  });

  /// List tournament records for a given owner.
  @GET('/v2/tournament/{tournament_id}/owner/{owner_id}')
  Future<TournamentRecordList> listTournamentRecordsAroundOwner({
    @Path('tournament_id') required String tournamentId,
    @Path('owner_id') required String ownerId,
    @Query('limit') int? limit,
    @Query('expiry') String? expiry,
    @Query('cursor') String? cursor,
  });

  /// List groups the current user belongs to.
  @GET('/v2/user/{user_id}/group')
  Future<UserGroupList> listUserGroups({
    @Path('user_id') required String userId,
    @Query('limit') int? limit,
    @Query('state') int? state,
    @Query('cursor') String? cursor,
  });

  /// Get storage objects.
  @POST('/v2/storage')
  Future<StorageObjects> readStorageObjects({
    @Body() required ReadStorageObjectsRequest body,
  });

  /// Execute a Lua function on the server.
  @POST('/v2/rpc/{id}')
  Future<Rpc> rpcFunc({
    @Path('id') required String id,
    @Body() required String payload,
    @Query('http_key') String? httpKey,
  });

  /// Validate a purchase with a registered IAP provider
  @POST('/v2/iap/purchase/{provider}')
  Future<ValidateIAPPurchaseResponse> validatePurchase({
    @Path('provider') required String provider,
    @Body() required ValidateIAPPurchaseRequest body,
  });

  /// Validate a subscription with a registered IAP provider
  @POST('/v2/iap/subscription/{provider}')
  Future<ValidateIAPSubscriptionResponse> validateSubscription({
    @Path('provider') required String provider,
    @Body() required ValidateIAPSubscriptionRequest body,
  });

  /// Validate Apple IAP Receipt
  @POST('/v2/iap/purchase/apple')
  Future<ValidatePurchaseResponse> validatePurchaseApple({
    @Body() required ValidatePurchaseAppleRequest body,
  });

  /// Validate Apple Subscription Receipt
  @POST('/v2/iap/subscription/apple')
  Future<ValidateSubscriptionResponse> validateSubscriptionApple({
    @Body() required ValidateSubscriptionAppleRequest body,
  });

  /// Validate Google IAP Receipt
  @POST('/v2/iap/purchase/google')
  Future<ValidatePurchaseResponse> validatePurchaseGoogle({
    @Body() required ValidatePurchaseGoogleRequest body,
  });

  /// Validate Google Subscription Receipt
  @POST('/v2/iap/subscription/google')
  Future<ValidateSubscriptionResponse> validateSubscriptionGoogle({
    @Body() required ValidateSubscriptionGoogleRequest body,
  });

  /// Validate Huawei IAP Receipt
  @POST('/v2/iap/purchase/huawei')
  Future<ValidatePurchaseResponse> validatePurchaseHuawei({
    @Body() required ValidatePurchaseHuaweiRequest body,
  });

  /// Validate FB Instant IAP Receipt
  @POST('/v2/iap/purchase/facebookinstant')
  Future<ValidatePurchaseResponse> validatePurchaseFacebookInstant({
    @Body() required ValidatePurchaseFacebookInstantRequest body,
  });

  /// Validate Samsung Galaxy Store IAP Receipt
  @POST('/v2/iap/purchase/samsung')
  Future<ValidatePurchaseResponse> validatePurchaseSamsung({
    @Body() required ValidatePurchaseSamsungRequest body,
  });

  /// Write a record to a leaderboard.
  @POST('/v2/leaderboard/{leaderboard_id}')
  Future<LeaderboardRecord> writeLeaderboardRecord({
    @Path('leaderboard_id') required String leaderboardId,
    @Body() required WriteLeaderboardRecordRequestLeaderboardRecordWrite record,
  });

  /// Write objects into the storage engine.
  @PUT('/v2/storage')
  Future<StorageObjectAcks> writeStorageObjects({
    @Body() required WriteStorageObjectsRequest body,
  });

  /// Write a record to a tournament.
  @PUT('/v2/tournament/{tournament_id}')
  Future<LeaderboardRecord> writeTournamentRecord({
    @Path('tournament_id') required String tournamentId,
    @Body() required WriteTournamentRecordRequestTournamentRecordWrite record,
  });

  /// Add friends by ID or username to a user's account.
  @POST('/v2/friend')
  Future<void> addFriends({
    @Query('metadata') String? metadata,
    @Query('ids') List<String>? ids,
    @Query('usernames') List<String>? usernames,
  });

  /// Add users to a group.
  @POST('/v2/group/{group_id}/add')
  Future<void> addGroupUsers({
    @Path('group_id') required String groupId,
    @Query('user_ids') List<String>? userIds,
  });

  /// Log out a session, invalidate a refresh token, or log out all sessions/refresh tokens for a user.
  @POST('/v2/session/logout')
  Future<void> sessionLogout({
    @Body() required SessionLogoutRequest body,
  });

  /// Ban a set of users from a group.
  @POST('/v2/group/{group_id}/ban')
  Future<void> banGroupUsers({
    @Path('group_id') required String groupId,
    @Query('user_ids') List<String>? userIds,
  });

  /// Block one or more users by ID or username.
  @POST('/v2/friend/block')
  Future<void> blockFriends({
    @Query('ids') List<String>? ids,
    @Query('usernames') List<String>? usernames,
  });

  /// Delete one or more users by ID or username.
  @DELETE('/v2/friend')
  Future<void> deleteFriends({
    @Query('ids') List<String>? ids,
    @Query('usernames') List<String>? usernames,
  });

  /// Delete a group by ID.
  @DELETE('/v2/group/{group_id}')
  Future<void> deleteGroup({
    @Path('group_id') required String groupId,
  });

  /// Delete a leaderboard record.
  @DELETE('/v2/leaderboard/{leaderboard_id}')
  Future<void> deleteLeaderboardRecord({
    @Path('leaderboard_id') required String leaderboardId,
  });

  /// Delete one or more notifications for the current user.
  @DELETE('/v2/notification')
  Future<void> deleteNotifications({
    @Query('ids') List<String>? ids,
  });

  /// Delete a tournament record.
  @DELETE('/v2/tournament/{tournament_id}')
  Future<void> deleteTournamentRecord({
    @Path('tournament_id') required String tournamentId,
  });

  /// Delete one or more objects by ID or username.
  @PUT('/v2/storage/delete')
  Future<void> deleteStorageObjects({
    @Body() required DeleteStorageObjectsRequest body,
  });

  /// Submit an event for processing in the server's registered runtime custom events handler.
  @POST('/v2/event')
  Future<void> event({
    @Body() required Event body,
  });

  /// Import Facebook friends and add them to a user's account.
  @POST('/v2/friend/facebook')
  Future<void> importFacebookFriends({
    @Body() required AccountFacebook account,
    @Query('reset') bool? reset,
  });

  /// Import Steam friends and add them to a user's account.
  @POST('/v2/friend/steam')
  Future<void> importSteamFriends({
    @Body() required AccountSteam account,
    @Query('reset') bool? reset,
  });

  /// Immediately join an open group, or request to join a closed one.
  @POST('/v2/group/{group_id}/join')
  Future<void> joinGroup({
    @Path('group_id') required String groupId,
  });

  /// Attempt to join an open and running tournament.
  @POST('/v2/tournament/{tournament_id}/join')
  Future<void> joinTournament({
    @Path('tournament_id') required String tournamentId,
  });

  /// Kick a set of users from a group.
  @POST('/v2/group/{group_id}/kick')
  Future<void> kickGroupUsers({
    @Path('group_id') required String groupId,
    @Query('user_ids') List<String>? userIds,
  });

  /// Leave a group the user is a member of.
  @POST('/v2/group/{group_id}/leave')
  Future<void> leaveGroup({
    @Path('group_id') required String groupId,
  });

  /// Add an Apple ID to the social profiles on the current user's account.
  @POST('/v2/account/link/apple')
  Future<void> linkApple({
    @Body() required AccountApple account,
    @Query('import_email') bool? importEmail,
  });

  /// Add a custom ID to the social profiles on the current user's account.
  @POST('/v2/account/link/custom')
  Future<void> linkCustom({
    @Body() required AccountCustom body,
  });

  /// Add an authentication provider identity to the current user's account.
  @POST('/v2/account/link')
  Future<void> link({
    @Body() required AccountProvider body,
  });

  /// Add a device ID to the social profiles on the current user's account.
  @POST('/v2/account/link/device')
  Future<void> linkDevice({
    @Body() required AccountDevice body,
  });

  /// Add an email+password to the social profiles on the current user's account.
  @POST('/v2/account/link/email')
  Future<void> linkEmail({
    @Body() required AccountEmail body,
  });

  /// Add Facebook to the social profiles on the current user's account.
  @POST('/v2/account/link/facebook')
  Future<void> linkFacebook({
    @Body() required AccountFacebook account,
    @Query('sync') bool? sync,
    @Query('import_email') bool? importEmail,
  });

  /// Add Facebook Instant Game to the social profiles on the current user's account.
  @POST('/v2/account/link/facebookinstantgame')
  Future<void> linkFacebookInstantGame({
    @Body() required AccountFacebookInstantGame body,
  });

  /// Add Apple's GameCenter to the social profiles on the current user's account.
  @POST('/v2/account/link/gamecenter')
  Future<void> linkGameCenter({
    @Body() required AccountGameCenter body,
  });

  /// Add Google to the social profiles on the current user's account.
  @POST('/v2/account/link/google')
  Future<void> linkGoogle({
    @Body() required AccountGoogle account,
    @Query('import_email') bool? importEmail,
  });

  /// Add Steam to the social profiles on the current user's account.
  @POST('/v2/account/link/steam')
  Future<void> linkSteam({
    @Body() required LinkSteamRequest body,
  });

  /// Promote a set of users in a group to the next role up.
  @POST('/v2/group/{group_id}/promote')
  Future<void> promoteGroupUsers({
    @Path('group_id') required String groupId,
    @Query('user_ids') List<String>? userIds,
  });

  /// Demote a set of users in a group to the next role down.
  @POST('/v2/group/{group_id}/demote')
  Future<void> demoteGroupUsers({
    @Path('group_id') required String groupId,
    @Query('user_ids') List<String>? userIds,
  });

  /// Remove the Apple ID from the social profiles on the current user's account.
  @POST('/v2/account/unlink/apple')
  Future<void> unlinkApple({
    @Body() required AccountApple body,
  });

  /// Remove the custom ID from the social profiles on the current user's account.
  @POST('/v2/account/unlink/custom')
  Future<void> unlinkCustom({
    @Body() required AccountCustom body,
  });

  /// Remove an authentication provider identity from the current user's account.
  @POST('/v2/account/unlink')
  Future<void> unlink({
    @Body() required AccountProvider body,
  });

  /// Remove the device ID from the social profiles on the current user's account.
  @POST('/v2/account/unlink/device')
  Future<void> unlinkDevice({
    @Body() required AccountDevice body,
  });

  /// Remove the email+password from the social profiles on the current user's account.
  @POST('/v2/account/unlink/email')
  Future<void> unlinkEmail({
    @Body() required AccountEmail body,
  });

  /// Remove Facebook from the social profiles on the current user's account.
  @POST('/v2/account/unlink/facebook')
  Future<void> unlinkFacebook({
    @Body() required AccountFacebook body,
  });

  /// Remove Facebook Instant Game profile from the social profiles on the current user's account.
  @POST('/v2/account/unlink/facebookinstantgame')
  Future<void> unlinkFacebookInstantGame({
    @Body() required AccountFacebookInstantGame body,
  });

  /// Remove Apple's GameCenter from the social profiles on the current user's account.
  @POST('/v2/account/unlink/gamecenter')
  Future<void> unlinkGameCenter({
    @Body() required AccountGameCenter body,
  });

  /// Remove Google from the social profiles on the current user's account.
  @POST('/v2/account/unlink/google')
  Future<void> unlinkGoogle({
    @Body() required AccountGoogle body,
  });

  /// Remove Steam from the social profiles on the current user's account.
  @POST('/v2/account/unlink/steam')
  Future<void> unlinkSteam({
    @Body() required AccountSteam body,
  });

  /// Update fields in the current user's account.
  @PUT('/v2/account')
  Future<void> updateAccount({
    @Body() required UpdateAccountRequest body,
  });

  /// Update fields in a given group.
  @PUT('/v2/group/{group_id}')
  Future<void> updateGroup({
    @Path('group_id') required String groupId,
    @Body() required UpdateGroupRequest body,
  });
}
