import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:satori/src/rest/satori_api.gen.dart' as api;

part 'properties.freezed.dart';
part 'properties.g.dart';

/// Properties associated with an identity.
@freezed
abstract class Properties with _$Properties {
  const Properties._();

  const factory Properties({
    /// Event default properties.
    Map<String, String>? $default,

    /// Event custom properties.
    Map<String, String>? custom,

    /// Event computed properties.
    Map<String, String>? computed,
  }) = _Properties;

  factory Properties.fromJson(Map<String, dynamic> json) =>
      _$PropertiesFromJson(json);

  factory Properties.fromDto(api.Properties dto) => Properties(
        $default: dto.default_,
        custom: dto.custom,
        computed: dto.computed,
      );
}
