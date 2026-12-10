import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:satori/src/rest/satori_api.gen.dart' as api;

part 'message.freezed.dart';
part 'message.g.dart';

/// A scheduled message.
@freezed
abstract class Message with _$Message {
  const Message._();

  const factory Message({
    String? id,
    String? scheduleId,
    String? title,
    String? text,
    String? imageUrl,
    Map<String, String>? metadata,
    DateTime? sendTime,
    DateTime? createTime,
    DateTime? updateTime,
    DateTime? readTime,
    DateTime? consumeTime,
  }) = _Message;

  factory Message.fromJson(Map<String, dynamic> json) =>
      _$MessageFromJson(json);

  factory Message.fromDto(api.Message dto) => Message(
        id: dto.id,
        scheduleId: dto.scheduleId,
        title: dto.title,
        text: dto.text,
        imageUrl: dto.imageUrl,
        metadata: dto.metadata,
        sendTime: _fromUnixSeconds(dto.sendTime),
        createTime: _fromUnixSeconds(dto.createTime),
        updateTime: _fromUnixSeconds(dto.updateTime),
        readTime: _fromUnixSeconds(dto.readTime),
        consumeTime: _fromUnixSeconds(dto.consumeTime),
      );
}

// The API sends int64 unix seconds as strings, with '0' meaning unset.
DateTime? _fromUnixSeconds(String seconds) {
  final value = int.parse(seconds);
  return value == 0
      ? null
      : DateTime.fromMillisecondsSinceEpoch(value * 1000, isUtc: true);
}
