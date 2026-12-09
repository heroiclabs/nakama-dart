// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'flag.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FlagList _$FlagListFromJson(Map<String, dynamic> json) => _FlagList(
  flags: (json['flags'] as List<dynamic>)
      .map((e) => Flag.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$FlagListToJson(_FlagList instance) => <String, dynamic>{
  'flags': instance.flags,
};

_Flag _$FlagFromJson(Map<String, dynamic> json) => _Flag(
  name: json['name'] as String?,
  value: json['value'] as String?,
  conditionChanged: json['conditionChanged'] as bool?,
);

Map<String, dynamic> _$FlagToJson(_Flag instance) => <String, dynamic>{
  'name': instance.name,
  'value': instance.value,
  'conditionChanged': instance.conditionChanged,
};

_FlagOverrideList _$FlagOverrideListFromJson(Map<String, dynamic> json) =>
    _FlagOverrideList(
      flags: (json['flags'] as List<dynamic>)
          .map((e) => FlagOverride.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$FlagOverrideListToJson(_FlagOverrideList instance) =>
    <String, dynamic>{'flags': instance.flags};

_FlagOverride _$FlagOverrideFromJson(Map<String, dynamic> json) =>
    _FlagOverride(
      flagName: json['flagName'] as String,
      overrides: (json['overrides'] as List<dynamic>)
          .map((e) => FlagOverrideValue.fromJson(e as Map<String, dynamic>))
          .toList(),
      labels: (json['labels'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$FlagOverrideToJson(_FlagOverride instance) =>
    <String, dynamic>{
      'flagName': instance.flagName,
      'overrides': instance.overrides,
      'labels': instance.labels,
    };

_FlagOverrideValue _$FlagOverrideValueFromJson(Map<String, dynamic> json) =>
    _FlagOverrideValue(
      type: $enumDecode(_$FlagOverrideTypeEnumMap, json['type']),
      name: json['name'] as String,
      variantName: json['variantName'] as String,
      value: json['value'] as String,
      createTime: json['createTime'] == null
          ? null
          : DateTime.parse(json['createTime'] as String),
    );

Map<String, dynamic> _$FlagOverrideValueToJson(_FlagOverrideValue instance) =>
    <String, dynamic>{
      'type': _$FlagOverrideTypeEnumMap[instance.type]!,
      'name': instance.name,
      'variantName': instance.variantName,
      'value': instance.value,
      'createTime': instance.createTime?.toIso8601String(),
    };

const _$FlagOverrideTypeEnumMap = {
  FlagOverrideType.flag: 'flag',
  FlagOverrideType.flagVariant: 'flagVariant',
  FlagOverrideType.liveEventFlag: 'liveEventFlag',
  FlagOverrideType.liveEventFlagVariant: 'liveEventFlagVariant',
  FlagOverrideType.experimentPhaseVariantFlag: 'experimentPhaseVariantFlag',
};
