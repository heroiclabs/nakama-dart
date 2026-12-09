import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:satori/src/rest/satori_api.gen.dart' as api;

part 'flag.freezed.dart';
part 'flag.g.dart';

/// All flags available to the identity
@freezed
abstract class FlagList with _$FlagList {
  const FlagList._();

  const factory FlagList({
    required List<Flag> flags,
  }) = _FlagList;

  factory FlagList.fromJson(Map<String, dynamic> json) =>
      _$FlagListFromJson(json);

  factory FlagList.fromDto(api.FlagList dto) => FlagList(
        flags: dto.flags.map((e) => Flag.fromDto(e)).toList(),
      );
}

/// Feature flag available to the identity.
@freezed
abstract class Flag with _$Flag {
  const Flag._();

  const factory Flag({
    /// Flag name
    String? name,

    /// Value associated with this Flag.
    String? value,

    /// Whether the value for this flag has conditionally changed from the default state.
    bool? conditionChanged,
  }) = _Flag;

  factory Flag.fromJson(Map<String, dynamic> json) => _$FlagFromJson(json);

  factory Flag.fromDto(api.Flag dto) => Flag(
        name: dto.name,
        value: dto.value,
        conditionChanged: dto.conditionChanged,
      );
}

/// Where a flag value override comes from.
enum FlagOverrideType {
  flag,
  flagVariant,
  liveEventFlag,
  liveEventFlagVariant,
  experimentPhaseVariantFlag,
}

/// All flags available to the identity, with their value overrides.
@freezed
abstract class FlagOverrideList with _$FlagOverrideList {
  const FlagOverrideList._();

  const factory FlagOverrideList({
    required List<FlagOverride> flags,
  }) = _FlagOverrideList;

  factory FlagOverrideList.fromJson(Map<String, dynamic> json) =>
      _$FlagOverrideListFromJson(json);

  factory FlagOverrideList.fromDto(api.FlagOverrideList dto) =>
      FlagOverrideList(
        flags: dto.flags.map((e) => FlagOverride.fromDto(e)).toList(),
      );
}

/// A flag and the overrides applied to its value, lowest priority first.
@freezed
abstract class FlagOverride with _$FlagOverride {
  const FlagOverride._();

  const factory FlagOverride({
    required String flagName,
    required List<FlagOverrideValue> overrides,
    required List<String> labels,
  }) = _FlagOverride;

  factory FlagOverride.fromJson(Map<String, dynamic> json) =>
      _$FlagOverrideFromJson(json);

  factory FlagOverride.fromDto(api.FlagOverride dto) => FlagOverride(
        flagName: dto.flagName,
        overrides:
            dto.overrides.map((e) => FlagOverrideValue.fromDto(e)).toList(),
        labels: dto.labels,
      );
}

/// One override of a flag's value.
@freezed
abstract class FlagOverrideValue with _$FlagOverrideValue {
  const FlagOverrideValue._();

  const factory FlagOverrideValue({
    required FlagOverrideType type,
    required String name,
    required String variantName,
    required String value,
    DateTime? createTime,
  }) = _FlagOverrideValue;

  factory FlagOverrideValue.fromJson(Map<String, dynamic> json) =>
      _$FlagOverrideValueFromJson(json);

  factory FlagOverrideValue.fromDto(api.FlagOverrideValue dto) =>
      FlagOverrideValue(
        // proto3 omits the zero value, FLAG, from JSON.
        type: FlagOverrideType.values[dto.type?.index ?? 0],
        name: dto.name,
        variantName: dto.variantName,
        value: dto.value,
        createTime: dto.createTimeSec == '0'
            ? null
            : DateTime.fromMillisecondsSinceEpoch(
                int.parse(dto.createTimeSec) * 1000,
                isUtc: true,
              ),
      );
}
