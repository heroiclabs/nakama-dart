import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:nakama/src/api/api.dart' as api;
import 'package:nakama/src/enum/store_environment.dart';
import 'package:nakama/src/enum/store_provider.dart';
import 'package:nakama/src/utils/platform_normalizer.dart';

part 'subscription.freezed.dart';
part 'subscription.g.dart';

@freezed
sealed class ValidateSubscriptionResponse with _$ValidateSubscriptionResponse {
  const ValidateSubscriptionResponse._();

  const factory ValidateSubscriptionResponse({
    @JsonKey(name: 'validated_subscription')
    ValidatedSubscription? validatedSubscription,
  }) = _ValidateSubscriptionResponse;

  factory ValidateSubscriptionResponse.fromJson(Map<String, Object?> json) =>
      _$ValidateSubscriptionResponseFromJson(json);

  factory ValidateSubscriptionResponse.fromDto(
    api.ValidateSubscriptionResponse dto,
  ) => ValidateSubscriptionResponse(
    validatedSubscription: dto.hasValidatedSubscription()
        ? ValidatedSubscription.fromDto(dto.validatedSubscription)
        : null,
  );
}

@freezed
sealed class SubscriptionList with _$SubscriptionList {
  const SubscriptionList._();

  const factory SubscriptionList({
    @JsonKey(name: 'validated_subscriptions')
    @Default(<ValidatedSubscription>[])
    List<ValidatedSubscription> validatedSubscriptions,
    @JsonKey(name: 'cursor') String? cursor,
    @JsonKey(name: 'prev_cursor') String? prevCursor,
  }) = _SubscriptionList;

  factory SubscriptionList.fromJson(Map<String, Object?> json) =>
      _$SubscriptionListFromJson(json);

  factory SubscriptionList.fromDto(api.SubscriptionList dto) =>
      SubscriptionList(
        validatedSubscriptions: dto.validatedSubscriptions
            .map((e) => ValidatedSubscription.fromDto(e))
            .toList(growable: false),
        cursor: PlatformNormalizer.normalizeNullableString(dto.cursor),
        prevCursor: PlatformNormalizer.normalizeNullableString(dto.prevCursor),
      );
}

@freezed
sealed class ValidatedSubscription with _$ValidatedSubscription {
  const ValidatedSubscription._();

  const factory ValidatedSubscription({
    @JsonKey(name: 'user_id') String? userId,
    @JsonKey(name: 'product_id') String? productId,
    @JsonKey(name: 'original_transaction_id') String? originalTransactionId,
    @JsonKey(name: 'store') StoreProvider? store,
    @JsonKey(name: 'purchase_time') DateTime? purchaseTime,
    @JsonKey(name: 'create_time') DateTime? createTime,
    @JsonKey(name: 'update_time') DateTime? updateTime,
    @JsonKey(name: 'environment') StoreEnvironment? environment,
    @JsonKey(name: 'expiry_time') DateTime? expiryTime,
    @JsonKey(name: 'refund_time') DateTime? refundTime,
    @JsonKey(name: 'provider_response') String? providerResponse,
    @JsonKey(name: 'provider_notification') String? providerNotification,
    @JsonKey(name: 'active') @Default(false) bool active,
    @JsonKey(name: 'provider') String? provider,
  }) = _ValidatedSubscription;

  factory ValidatedSubscription.fromJson(Map<String, Object?> json) =>
      _$ValidatedSubscriptionFromJson(json);

  factory ValidatedSubscription.fromDto(api.ValidatedSubscription dto) =>
      ValidatedSubscription(
        userId: PlatformNormalizer.normalizeNullableString(dto.userId),
        productId: PlatformNormalizer.normalizeNullableString(dto.productId),
        originalTransactionId: PlatformNormalizer.normalizeNullableString(
          dto.originalTransactionId,
        ),
        store: StoreProvider.values[dto.store.value],
        purchaseTime: dto.hasPurchaseTime()
            ? dto.purchaseTime.toDateTime()
            : null,
        createTime: dto.hasCreateTime() ? dto.createTime.toDateTime() : null,
        updateTime: dto.hasUpdateTime() ? dto.updateTime.toDateTime() : null,
        environment: StoreEnvironment.values[dto.environment.value],
        expiryTime: dto.hasExpiryTime() ? dto.expiryTime.toDateTime() : null,
        refundTime: dto.hasRefundTime() ? dto.refundTime.toDateTime() : null,
        providerResponse: PlatformNormalizer.normalizeNullableString(
          dto.providerResponse,
        ),
        providerNotification: PlatformNormalizer.normalizeNullableString(
          dto.providerNotification,
        ),
        active: dto.active,
        provider: PlatformNormalizer.normalizeNullableString(dto.provider),
      );
}
