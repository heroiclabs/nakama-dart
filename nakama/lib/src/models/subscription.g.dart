// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subscription.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ValidateSubscriptionResponse _$ValidateSubscriptionResponseFromJson(
  Map<String, dynamic> json,
) => _ValidateSubscriptionResponse(
  validatedSubscription: json['validated_subscription'] == null
      ? null
      : ValidatedSubscription.fromJson(
          json['validated_subscription'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$ValidateSubscriptionResponseToJson(
  _ValidateSubscriptionResponse instance,
) => <String, dynamic>{
  'validated_subscription': instance.validatedSubscription,
};

_SubscriptionList _$SubscriptionListFromJson(Map<String, dynamic> json) =>
    _SubscriptionList(
      validatedSubscriptions:
          (json['validated_subscriptions'] as List<dynamic>?)
              ?.map(
                (e) =>
                    ValidatedSubscription.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const <ValidatedSubscription>[],
      cursor: json['cursor'] as String?,
      prevCursor: json['prev_cursor'] as String?,
    );

Map<String, dynamic> _$SubscriptionListToJson(_SubscriptionList instance) =>
    <String, dynamic>{
      'validated_subscriptions': instance.validatedSubscriptions,
      'cursor': instance.cursor,
      'prev_cursor': instance.prevCursor,
    };

_ValidatedSubscription _$ValidatedSubscriptionFromJson(
  Map<String, dynamic> json,
) => _ValidatedSubscription(
  userId: json['user_id'] as String?,
  productId: json['product_id'] as String?,
  originalTransactionId: json['original_transaction_id'] as String?,
  store: $enumDecodeNullable(_$StoreProviderEnumMap, json['store']),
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
  ),
  expiryTime: json['expiry_time'] == null
      ? null
      : DateTime.parse(json['expiry_time'] as String),
  refundTime: json['refund_time'] == null
      ? null
      : DateTime.parse(json['refund_time'] as String),
  providerResponse: json['provider_response'] as String?,
  providerNotification: json['provider_notification'] as String?,
  active: json['active'] as bool? ?? false,
  provider: json['provider'] as String?,
);

Map<String, dynamic> _$ValidatedSubscriptionToJson(
  _ValidatedSubscription instance,
) => <String, dynamic>{
  'user_id': instance.userId,
  'product_id': instance.productId,
  'original_transaction_id': instance.originalTransactionId,
  'store': _$StoreProviderEnumMap[instance.store],
  'purchase_time': instance.purchaseTime?.toIso8601String(),
  'create_time': instance.createTime?.toIso8601String(),
  'update_time': instance.updateTime?.toIso8601String(),
  'environment': _$StoreEnvironmentEnumMap[instance.environment],
  'expiry_time': instance.expiryTime?.toIso8601String(),
  'refund_time': instance.refundTime?.toIso8601String(),
  'provider_response': instance.providerResponse,
  'provider_notification': instance.providerNotification,
  'active': instance.active,
  'provider': instance.provider,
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
