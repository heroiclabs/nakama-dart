import 'dart:async';
import 'dart:convert';

import 'package:logging/logging.dart';
import 'package:nakama/nakama.dart';
import 'package:nakama/src/api/api.dart' as api;
import 'package:nakama/src/api/rtapi.dart' as rtpb;
import 'package:nakama/src/models/response_error.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

class NakamaWebsocketClient {
  static final _log = Logger('NakamaWebsocketClient');
  static final Map<String, NakamaWebsocketClient> _clients = {};

  /// The host address of the server.
  final String host;

  /// The port number of the server. Defaults to 7349
  final int port;
  final bool ssl;

  /// The user's access token.
  final String token;

  final void Function()? onDone;
  final void Function(dynamic error)? onError;

  late final WebSocketChannel _channel;

  final _onChannelPresenceController =
      StreamController<ChannelPresenceEvent>.broadcast();
  Stream<ChannelPresenceEvent> get onChannelPresence =>
      _onChannelPresenceController.stream;

  final _onMatchmakerMatchedController =
      StreamController<MatchmakerMatched>.broadcast();
  Stream<MatchmakerMatched> get onMatchmakerMatched =>
      _onMatchmakerMatchedController.stream;

  final _onMatchmakerTicketController =
      StreamController<MatchmakerTicket>.broadcast();
  Stream<MatchmakerTicket> get onMatchmakerTicket =>
      _onMatchmakerTicketController.stream;

  final _onMatchDataController = StreamController<MatchData>.broadcast();
  Stream<MatchData> get onMatchData => _onMatchDataController.stream;

  final _onPartyController = StreamController<Party>.broadcast();
  Stream<Party> get onParty => _onPartyController.stream;

  final _onPartyCloseController = StreamController<PartyClose>.broadcast();
  Stream<PartyClose> get onPartyClose => _onPartyCloseController.stream;

  final _onPartyJoinRequestController =
      StreamController<PartyJoinRequest>.broadcast();
  Stream<PartyJoinRequest> get onPartyJoinRequest =>
      _onPartyJoinRequestController.stream;

  final _onPartyMatchmakerTicketController =
      StreamController<PartyMatchmakerTicket>.broadcast();
  Stream<PartyMatchmakerTicket> get onPartyMatchmakerTicket =>
      _onPartyMatchmakerTicketController.stream;

  final _onPartyPresenceController =
      StreamController<PartyPresenceEvent>.broadcast();
  Stream<PartyPresenceEvent> get onPartyPresence =>
      _onPartyPresenceController.stream;

  final _onPartyLeaderController = StreamController<PartyLeader>.broadcast();
  Stream<PartyLeader> get onPartyLeader => _onPartyLeaderController.stream;

  final _onPartyDataController = StreamController<PartyData>.broadcast();
  Stream<PartyData> get onPartyData => _onPartyDataController.stream;

  final _onMatchPresenceController =
      StreamController<MatchPresenceEvent>.broadcast();
  Stream<MatchPresenceEvent> get onMatchPresence =>
      _onMatchPresenceController.stream;

  final _onNotificationsController = StreamController<Notification>.broadcast();
  Stream<Notification> get onNotifications => _onNotificationsController.stream;

  final _onStatusPresenceController =
      StreamController<StatusPresenceEvent>.broadcast();
  Stream<StatusPresenceEvent> get onStatusPresence =>
      _onStatusPresenceController.stream;

  final _onStreamPresenceController =
      StreamController<StreamPresenceEvent>.broadcast();
  Stream<StreamPresenceEvent> get onStreamPresence =>
      _onStreamPresenceController.stream;

  final _onStreamDataController =
      StreamController<RealtimeStreamData>.broadcast();
  Stream<RealtimeStreamData> get onStreamData => _onStreamDataController.stream;

  final _onChannelMessageController =
      StreamController<api.ChannelMessage>.broadcast();
  Stream<api.ChannelMessage> get onChannelMessage =>
      _onChannelMessageController.stream;

  final List<Completer> _futures = [];

  /// Returns the default instance.
  static NakamaWebsocketClient get instance {
    return NakamaWebsocketClient.instanceFor(key: 'default');
  }

  /// Returns the instance with given key.
  static NakamaWebsocketClient instanceFor({required String key}) {
    if (!_clients.containsKey(key)) {
      throw Exception('$key has not yet been initialized');
    }

    return _clients[key]!;
  }

  factory NakamaWebsocketClient.init({
    String key = 'default',
    required String host,
    int port = 7350,
    required bool ssl,
    required String token,
    Function()? onDone,
    Function(dynamic error)? onError,
  }) {
    // Has the client already been initialized? Then return it.
    if (_clients.containsKey(key)) {
      return instanceFor(key: key);
    }

    // Create new and return instance of this.
    return _clients[key] = NakamaWebsocketClient._(
      host: host,
      port: port,
      ssl: ssl,
      token: token,
      onDone: onDone,
      onError: onError,
    );
  }

  NakamaWebsocketClient._({
    required this.host,
    this.port = 7350,
    required this.ssl,
    required this.token,
    this.onDone,
    this.onError,
  }) {
    _log.info('Connecting ${ssl ? 'WSS' : 'WS'} to $host:$port');
    _log.info('Using token $token');
    final uri = Uri(
      host: host,
      port: port,
      scheme: ssl ? 'wss' : 'ws',
      path: '/ws',
      queryParameters: {'token': token, 'format': 'protobuf'},
    );
    _channel = WebSocketChannel.connect(uri);
    _log.info('connected');

    _channel.stream.listen(
      _onData,
      onDone: () {
        _clients.clear();

        if (onDone != null) {
          onDone!();
        }
      },
      onError: (err) {
        if (onError != null) {
          onError!(err);
        }
      },
      cancelOnError: false,
    );
  }

  Future<void> close() {
    return Future.wait([
      _onChannelPresenceController.close(),
      _onMatchmakerMatchedController.close(),
      _onMatchmakerTicketController.close(),
      _onMatchDataController.close(),
      _onPartyController.close(),
      _onPartyCloseController.close(),
      _onPartyJoinRequestController.close(),
      _onPartyMatchmakerTicketController.close(),
      _onPartyPresenceController.close(),
      _onPartyLeaderController.close(),
      _onPartyDataController.close(),
      _onMatchPresenceController.close(),
      _onNotificationsController.close(),
      _onStatusPresenceController.close(),
      _onStreamPresenceController.close(),
      _onStreamDataController.close(),
      _onChannelMessageController.close(),
      _channel.sink.close(),
    ]);
  }

  void _onData(dynamic msg) {
    try {
      final receivedEnvelope = rtpb.Envelope.fromBuffer(msg);
      _log.info('onData: $receivedEnvelope');

      if (receivedEnvelope.cid.isNotEmpty) {
        // get corresponding future to complete
        final waitingFuture = _futures[int.parse(receivedEnvelope.cid)];

        if (receivedEnvelope.hasError()) {
          return waitingFuture.completeError(
            ResponseError(
              code: receivedEnvelope.error.code,
              message: receivedEnvelope.error.message,
            ),
          );
        }

        // ? Is there any chance to do this better with <T>?
        if (waitingFuture is Completer<rtpb.Match>) {
          return waitingFuture.complete(receivedEnvelope.match);
        } else if (waitingFuture is Completer<rtpb.MatchmakerTicket>) {
          return waitingFuture.complete(receivedEnvelope.matchmakerTicket);
        } else if (waitingFuture is Completer<rtpb.Status>) {
          return waitingFuture.complete(receivedEnvelope.status);
        } else if (waitingFuture is Completer<rtpb.Channel>) {
          return waitingFuture.complete(receivedEnvelope.channel);
        } else if (waitingFuture is Completer<rtpb.ChannelMessageAck>) {
          return waitingFuture.complete(receivedEnvelope.channelMessageAck);
        } else if (waitingFuture is Completer<rtpb.Party>) {
          return waitingFuture.complete(receivedEnvelope.party);
        } else if (waitingFuture is Completer<rtpb.PartyMatchmakerTicket>) {
          return waitingFuture.complete(receivedEnvelope.partyMatchmakerTicket);
        } else if (waitingFuture is Completer<rtpb.PartyJoinRequest>) {
          return waitingFuture.complete(receivedEnvelope.partyJoinRequest);
        } else if (waitingFuture is Completer<api.Rpc>) {
          return waitingFuture.complete(receivedEnvelope.rpc);
        } else {
          return waitingFuture.complete();
        }
      } else {
        // map server messages
        switch (receivedEnvelope.whichMessage()) {
          case rtpb.Envelope_Message.channelPresenceEvent:
            return _onChannelPresenceController.add(
              ChannelPresenceEvent.fromDto(
                receivedEnvelope.channelPresenceEvent,
              ),
            );
          case rtpb.Envelope_Message.matchmakerMatched:
            return _onMatchmakerMatchedController.add(
              MatchmakerMatched.fromDto(receivedEnvelope.matchmakerMatched),
            );
          case rtpb.Envelope_Message.matchmakerTicket:
            return _onMatchmakerTicketController.add(
              MatchmakerTicket.fromDto(receivedEnvelope.matchmakerTicket),
            );
          case rtpb.Envelope_Message.matchData:
            return _onMatchDataController.add(
              MatchData.fromDto(receivedEnvelope.matchData),
            );
          case rtpb.Envelope_Message.partyData:
            return _onPartyDataController.add(
              PartyData.fromDto(receivedEnvelope.partyData),
            );
          case rtpb.Envelope_Message.partyPresenceEvent:
            return _onPartyPresenceController.add(
              PartyPresenceEvent.fromDto(receivedEnvelope.partyPresenceEvent),
            );
          case rtpb.Envelope_Message.partyLeader:
            return _onPartyLeaderController.add(
              PartyLeader.fromDto(receivedEnvelope.partyLeader),
            );
          case rtpb.Envelope_Message.party:
            return _onPartyController.add(
              Party.fromDto(receivedEnvelope.party),
            );
          case rtpb.Envelope_Message.partyClose:
            return _onPartyCloseController.add(
              PartyClose.fromDto(receivedEnvelope.partyClose),
            );
          case rtpb.Envelope_Message.partyJoinRequest:
            return _onPartyJoinRequestController.add(
              PartyJoinRequest.fromDto(receivedEnvelope.partyJoinRequest),
            );
          case rtpb.Envelope_Message.partyMatchmakerTicket:
            return _onPartyMatchmakerTicketController.add(
              PartyMatchmakerTicket.fromDto(
                receivedEnvelope.partyMatchmakerTicket,
              ),
            );
          case rtpb.Envelope_Message.matchPresenceEvent:
            return _onMatchPresenceController.add(
              MatchPresenceEvent.fromDto(receivedEnvelope.matchPresenceEvent),
            );
          case rtpb.Envelope_Message.notifications:
            receivedEnvelope.notifications.notifications
                .map((e) => Notification.fromDto(e))
                .forEach((element) => _onNotificationsController.add(element));
            return;
          case rtpb.Envelope_Message.statusPresenceEvent:
            return _onStatusPresenceController.add(
              StatusPresenceEvent.fromDto(receivedEnvelope.statusPresenceEvent),
            );
          case rtpb.Envelope_Message.streamPresenceEvent:
            return _onStreamPresenceController.add(
              StreamPresenceEvent.fromDto(receivedEnvelope.streamPresenceEvent),
            );
          case rtpb.Envelope_Message.streamData:
            return _onStreamDataController.add(
              RealtimeStreamData.fromDto(receivedEnvelope.streamData),
            );
          case rtpb.Envelope_Message.channelMessage:
            return _onChannelMessageController.add(
              receivedEnvelope.channelMessage,
            );
          default:
            return _log.warning('Not implemented');
        }
      }
    } catch (e, s) {
      _log.warning(e);
      _log.warning(s);
    }
  }

  Future<T> _send<T>(rtpb.Envelope envelope) {
    final ticket = _createTicket<T>();
    _channel.sink.add((envelope..cid = ticket.toString()).writeToBuffer());
    return _futures[ticket].future as Future<T>;
  }

  int _createTicket<T>() {
    final completer = Completer<T>();
    _futures.add(completer);
    return _futures.length - 1;
  }

  Future updateStatus(String status) => _send<void>(
    rtpb.Envelope(
      statusUpdate: rtpb.StatusUpdate(status: api.StringValue(value: status)),
    ),
  );

  Future<Match> createMatch([String? name]) async {
    final res = await _send<rtpb.Match>(
      rtpb.Envelope(matchCreate: rtpb.MatchCreate(name: name)),
    );

    return Match.fromRtpb(res);
  }

  /// # Creating parties
  /// The player who creates the party is the party’s leader. Parties have
  /// maximum number of players and can be open to automatically accept players
  /// or closed so that the party leader can accept incoming join requests.
  Future<Party> createParty({int? maxSize, bool? open}) async {
    final res = await _send<rtpb.Party>(
      rtpb.Envelope(
        partyCreate: rtpb.PartyCreate(maxSize: maxSize, open: open),
      ),
    );

    return Party.fromDto(res);
  }

  Future<void> joinParty(String partyId) async {
    await _send<void>(
      rtpb.Envelope(partyJoin: rtpb.PartyJoin(partyId: partyId)),
    );
  }

  Future<void> promotePartyMember({
    required String partyId,
    required UserPresence newLeader,
  }) async {
    await _send(
      rtpb.Envelope(
        partyPromote: rtpb.PartyPromote(
          partyId: partyId,
          presence: rtpb.UserPresence(
            userId: newLeader.userId,
            sessionId: newLeader.sessionId,
            username: newLeader.username,
            persistence: newLeader.persistence,
            status: api.StringValue(value: newLeader.status),
          ),
        ),
      ),
    );
  }

  Future<void> leaveParty(String partyId) async {
    await _send<rtpb.Party>(
      rtpb.Envelope(partyLeave: rtpb.PartyLeave(partyId: partyId)),
    );
  }

  Future<void> acceptPartyMember(String partyId, UserPresence presence) async {
    await _send<rtpb.Party>(
      rtpb.Envelope(
        partyAccept: rtpb.PartyAccept(
          partyId: partyId,
          presence: rtpb.UserPresence(
            userId: presence.userId,
            sessionId: presence.sessionId,
            username: presence.username,
            persistence: presence.persistence,
            status: api.StringValue(value: presence.status),
          ),
        ),
      ),
    );
  }

  Future<void> removePartyMember(String partyId, UserPresence presence) async {
    await _send<void>(
      rtpb.Envelope(
        partyRemove: rtpb.PartyRemove(
          partyId: partyId,
          presence: rtpb.UserPresence(
            userId: presence.userId,
            sessionId: presence.sessionId,
            username: presence.username,
            persistence: presence.persistence,
            status: api.StringValue(value: presence.status),
          ),
        ),
      ),
    );
  }

  Future<PartyMatchmakerTicket> addMatchmakerParty({
    required String partyId,
    required int minCount,
    int? maxCount,
    String? query,
    Map<String, double>? numericProperties,
    Map<String, String>? stringProperties,
  }) async {
    final res = await _send<rtpb.PartyMatchmakerTicket>(
      rtpb.Envelope(
        partyMatchmakerAdd: rtpb.PartyMatchmakerAdd(
          partyId: partyId,
          minCount: minCount,
          maxCount: maxCount,
          query: query,
          numericProperties: numericProperties?.entries,
          stringProperties: stringProperties?.entries,
        ),
      ),
    );

    return PartyMatchmakerTicket.fromDto(res);
  }

  Future<void> updateParty({
    required String partyId,
    required String label,
    required bool open,
    bool hidden = false,
  }) async {
    await _send<void>(
      rtpb.Envelope(
        partyUpdate: rtpb.PartyUpdate(
          partyId: partyId,
          label: label,
          open: open,
          hidden: hidden,
        ),
      ),
    );
  }

  /// Lists pending join requests; only the party leader may call it.
  Future<PartyJoinRequest> listPartyJoinRequests(String partyId) async {
    final res = await _send<rtpb.PartyJoinRequest>(
      rtpb.Envelope(
        partyJoinRequestList: rtpb.PartyJoinRequestList(partyId: partyId),
      ),
    );

    return PartyJoinRequest.fromDto(res);
  }

  Future<void> removeMatchmakerParty({
    required String partyId,
    required String ticket,
  }) async {
    await _send<void>(
      rtpb.Envelope(
        partyMatchmakerRemove: rtpb.PartyMatchmakerRemove(
          partyId: partyId,
          ticket: ticket,
        ),
      ),
    );
  }

  Future<void> closeParty(String partyId) async {
    await _send<void>(
      rtpb.Envelope(partyClose: rtpb.PartyClose(partyId: partyId)),
    );
  }

  Future<Match> joinMatch(String matchId, {String? token}) async {
    final res = await _send<rtpb.Match>(
      rtpb.Envelope(
        matchJoin: rtpb.MatchJoin(matchId: matchId, token: token),
      ),
    );

    return Match.fromRtpb(res);
  }

  Future<void> leaveMatch(String matchId) async {
    await _send<void>(
      rtpb.Envelope(matchLeave: rtpb.MatchLeave(matchId: matchId)),
    );
  }

  Future<MatchmakerTicket> addMatchmaker({
    required int minCount,
    int? maxCount,
    String? query,
    Map<String, double>? numericProperties,
    Map<String, String>? stringProperties,
  }) async {
    assert(minCount >= 2);
    assert(maxCount == null || maxCount >= minCount);

    final ticket = await _send<rtpb.MatchmakerTicket>(
      rtpb.Envelope(
        matchmakerAdd: rtpb.MatchmakerAdd(
          maxCount: maxCount,
          minCount: minCount,
          numericProperties: numericProperties?.entries,
          stringProperties: stringProperties?.entries,
          query: query,
        ),
      ),
    );

    return MatchmakerTicket.fromDto(ticket);
  }

  Future<void> removeMatchmaker(String ticket) async {
    await _send(
      rtpb.Envelope(matchmakerRemove: rtpb.MatchmakerRemove(ticket: ticket)),
    );
  }

  Future<Rpc> rpc({required String id, String? payload}) async {
    final res = await _send<api.Rpc>(
      rtpb.Envelope(
        rpc: api.Rpc(id: id, payload: payload),
      ),
    );

    return Rpc.fromDto(res);
  }

  Future<List<UserPresence>> followUsers({
    List<String>? userIds,
    List<String>? usernames,
  }) async {
    final res = await _send<rtpb.Status>(
      rtpb.Envelope(
        statusFollow: rtpb.StatusFollow(userIds: userIds, usernames: usernames),
      ),
    );

    return res.presences.map(UserPresence.fromDto).toList();
  }

  Future<List<UserPresence>> unfollowUsers(
    List<String> list, {
    List<String>? userIds,
  }) async {
    final res = await _send<rtpb.Status>(
      rtpb.Envelope(statusUnfollow: rtpb.StatusUnfollow(userIds: userIds)),
    );

    return res.presences.map(UserPresence.fromDto).toList();
  }

  void sendMatchData({
    required String matchId,
    required int opCode,
    required List<int> data,
    Iterable<UserPresence>? presences,
  }) async {
    _send<void>(
      rtpb.Envelope(
        matchDataSend: rtpb.MatchDataSend(
          matchId: matchId,
          opCode: api.Int64(opCode),
          data: data,
          presences: presences?.map((e) {
            return rtpb.UserPresence(
              userId: e.userId,
              sessionId: e.sessionId,
              username: e.username,
              persistence: e.persistence,
              status: api.StringValue(value: e.status),
            );
          }).toList(),
        ),
      ),
    );
  }

  Future<List<UserPresence>> sendPartyData({
    required String partyId,
    required int opCode,
    required List<int> data,
  }) async {
    final res = await _send<rtpb.Status>(
      rtpb.Envelope(
        partyDataSend: rtpb.PartyDataSend(
          partyId: partyId,
          opCode: api.Int64(opCode),
          data: data,
        ),
      ),
    );

    return res.presences.map(UserPresence.fromDto).toList();
  }

  Future<Channel> joinChannel({
    required String target,
    required ChannelType type,
    required bool persistence,
    required bool hidden,
  }) async {
    final res = await _send<rtpb.Channel>(
      rtpb.Envelope(
        channelJoin: rtpb.ChannelJoin(
          target: target,
          type: () {
            switch (type) {
              case ChannelType.room:
                return rtpb.ChannelJoin_Type.ROOM;
              case ChannelType.group:
                return rtpb.ChannelJoin_Type.GROUP;
              case ChannelType.directMessage:
                return rtpb.ChannelJoin_Type.DIRECT_MESSAGE;
            }
          }().value,
          persistence: api.BoolValue(value: persistence),
          hidden: api.BoolValue(value: hidden),
        ),
      ),
    );

    return Channel.fromDto(res);
  }

  Future<void> leaveChannel({required String channelId}) async {
    await _send(
      rtpb.Envelope(channelLeave: rtpb.ChannelLeave(channelId: channelId)),
    );
  }

  Future<ChannelMessageAck> sendMessage({
    required String channelId,
    required Map<String, String> content,
  }) async {
    final res = await _send<rtpb.ChannelMessageAck>(
      rtpb.Envelope(
        channelMessageSend: rtpb.ChannelMessageSend(
          channelId: channelId,
          content: jsonEncode(content),
        ),
      ),
    );

    return ChannelMessageAck.fromDto(res);
  }

  Future<ChannelMessageAck> updateMessage({
    required String channelId,
    required String messageId,
    required Map<String, String> content,
  }) async {
    final res = await _send<rtpb.ChannelMessageAck>(
      rtpb.Envelope(
        channelMessageUpdate: rtpb.ChannelMessageUpdate(
          channelId: channelId,
          messageId: messageId,
          content: jsonEncode(content),
        ),
      ),
    );

    return ChannelMessageAck.fromDto(res);
  }

  Future<ChannelMessageAck> removeMessage({
    required String channelId,
    required String messageId,
  }) async {
    final res = await _send<rtpb.ChannelMessageAck>(
      rtpb.Envelope(
        channelMessageRemove: rtpb.ChannelMessageRemove(
          channelId: channelId,
          messageId: messageId,
        ),
      ),
    );

    return ChannelMessageAck.fromDto(res);
  }

  /// Completes when the server answers with a pong.
  Future<void> ping() => _send<void>(rtpb.Envelope(ping: rtpb.Ping()));
}
