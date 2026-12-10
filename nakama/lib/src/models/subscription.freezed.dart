// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'subscription.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ValidateSubscriptionResponse {

@JsonKey(name: 'validated_subscription') ValidatedSubscription? get validatedSubscription;
/// Create a copy of ValidateSubscriptionResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ValidateSubscriptionResponseCopyWith<ValidateSubscriptionResponse> get copyWith => _$ValidateSubscriptionResponseCopyWithImpl<ValidateSubscriptionResponse>(this as ValidateSubscriptionResponse, _$identity);

  /// Serializes this ValidateSubscriptionResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ValidateSubscriptionResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ValidateSubscriptionResponse&&(identical(other.validatedSubscription, _this.validatedSubscription) || other.validatedSubscription == _this.validatedSubscription));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ValidateSubscriptionResponse;
  return Object.hash(runtimeType,_this.validatedSubscription);
}

@override
String toString() {
  final _this = this as ValidateSubscriptionResponse;
  return 'ValidateSubscriptionResponse(validatedSubscription: ${_this.validatedSubscription})';
}


}

/// @nodoc
abstract mixin class $ValidateSubscriptionResponseCopyWith<$Res>  {
  factory $ValidateSubscriptionResponseCopyWith(ValidateSubscriptionResponse value, $Res Function(ValidateSubscriptionResponse) _then) = _$ValidateSubscriptionResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'validated_subscription') ValidatedSubscription? validatedSubscription
});


$ValidatedSubscriptionCopyWith<$Res>? get validatedSubscription;

}
/// @nodoc
class _$ValidateSubscriptionResponseCopyWithImpl<$Res>
    implements $ValidateSubscriptionResponseCopyWith<$Res> {
  _$ValidateSubscriptionResponseCopyWithImpl(this._self, this._then);

  final ValidateSubscriptionResponse _self;
  final $Res Function(ValidateSubscriptionResponse) _then;

/// Create a copy of ValidateSubscriptionResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? validatedSubscription = freezed,}) {
  return _then(ValidateSubscriptionResponse(
validatedSubscription: freezed == validatedSubscription ? _self.validatedSubscription : validatedSubscription // ignore: cast_nullable_to_non_nullable
as ValidatedSubscription?,
  ));
}
/// Create a copy of ValidateSubscriptionResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ValidatedSubscriptionCopyWith<$Res>? get validatedSubscription {
    if (_self.validatedSubscription == null) {
    return null;
  }

  return $ValidatedSubscriptionCopyWith<$Res>(_self.validatedSubscription!, (value) {
    return _then(_self.copyWith(validatedSubscription: value));
  });
}
}


/// Adds pattern-matching-related methods to [ValidateSubscriptionResponse].
extension ValidateSubscriptionResponsePatterns on ValidateSubscriptionResponse {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ValidateSubscriptionResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ValidateSubscriptionResponse() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ValidateSubscriptionResponse value)  $default,){
final _that = this;
switch (_that) {
case _ValidateSubscriptionResponse():
return $default(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ValidateSubscriptionResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ValidateSubscriptionResponse() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'validated_subscription')  ValidatedSubscription? validatedSubscription)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ValidateSubscriptionResponse() when $default != null:
return $default(_that.validatedSubscription);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'validated_subscription')  ValidatedSubscription? validatedSubscription)  $default,) {final _that = this;
switch (_that) {
case _ValidateSubscriptionResponse():
return $default(_that.validatedSubscription);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'validated_subscription')  ValidatedSubscription? validatedSubscription)?  $default,) {final _that = this;
switch (_that) {
case _ValidateSubscriptionResponse() when $default != null:
return $default(_that.validatedSubscription);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ValidateSubscriptionResponse extends ValidateSubscriptionResponse {
  const _ValidateSubscriptionResponse({@JsonKey(name: 'validated_subscription') this.validatedSubscription}): super._();
  factory _ValidateSubscriptionResponse.fromJson(Map<String, dynamic> json) => _$ValidateSubscriptionResponseFromJson(json);

@override@JsonKey(name: 'validated_subscription') final  ValidatedSubscription? validatedSubscription;

/// Create a copy of ValidateSubscriptionResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ValidateSubscriptionResponseCopyWith<_ValidateSubscriptionResponse> get copyWith => __$ValidateSubscriptionResponseCopyWithImpl<_ValidateSubscriptionResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ValidateSubscriptionResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ValidateSubscriptionResponse&&(identical(other.validatedSubscription, validatedSubscription) || other.validatedSubscription == validatedSubscription));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,validatedSubscription);
}

@override
String toString() {
    return 'ValidateSubscriptionResponse(validatedSubscription: $validatedSubscription)';
}


}

/// @nodoc
abstract mixin class _$ValidateSubscriptionResponseCopyWith<$Res> implements $ValidateSubscriptionResponseCopyWith<$Res> {
  factory _$ValidateSubscriptionResponseCopyWith(_ValidateSubscriptionResponse value, $Res Function(_ValidateSubscriptionResponse) _then) = __$ValidateSubscriptionResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'validated_subscription') ValidatedSubscription? validatedSubscription
});


@override $ValidatedSubscriptionCopyWith<$Res>? get validatedSubscription;

}
/// @nodoc
class __$ValidateSubscriptionResponseCopyWithImpl<$Res>
    implements _$ValidateSubscriptionResponseCopyWith<$Res> {
  __$ValidateSubscriptionResponseCopyWithImpl(this._self, this._then);

  final _ValidateSubscriptionResponse _self;
  final $Res Function(_ValidateSubscriptionResponse) _then;

/// Create a copy of ValidateSubscriptionResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? validatedSubscription = freezed,}) {
  return _then(_ValidateSubscriptionResponse(
validatedSubscription: freezed == validatedSubscription ? _self.validatedSubscription : validatedSubscription // ignore: cast_nullable_to_non_nullable
as ValidatedSubscription?,
  ));
}

/// Create a copy of ValidateSubscriptionResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ValidatedSubscriptionCopyWith<$Res>? get validatedSubscription {
    if (_self.validatedSubscription == null) {
    return null;
  }

  return $ValidatedSubscriptionCopyWith<$Res>(_self.validatedSubscription!, (value) {
    return _then(_self.copyWith(validatedSubscription: value));
  });
}
}


/// @nodoc
mixin _$SubscriptionList {

@JsonKey(name: 'validated_subscriptions') List<ValidatedSubscription> get validatedSubscriptions;@JsonKey(name: 'cursor') String? get cursor;@JsonKey(name: 'prev_cursor') String? get prevCursor;
/// Create a copy of SubscriptionList
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SubscriptionListCopyWith<SubscriptionList> get copyWith => _$SubscriptionListCopyWithImpl<SubscriptionList>(this as SubscriptionList, _$identity);

  /// Serializes this SubscriptionList to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SubscriptionList;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SubscriptionList&&const DeepCollectionEquality().equals(other.validatedSubscriptions, _this.validatedSubscriptions)&&(identical(other.cursor, _this.cursor) || other.cursor == _this.cursor)&&(identical(other.prevCursor, _this.prevCursor) || other.prevCursor == _this.prevCursor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SubscriptionList;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.validatedSubscriptions),_this.cursor,_this.prevCursor);
}

@override
String toString() {
  final _this = this as SubscriptionList;
  return 'SubscriptionList(validatedSubscriptions: ${_this.validatedSubscriptions}, cursor: ${_this.cursor}, prevCursor: ${_this.prevCursor})';
}


}

/// @nodoc
abstract mixin class $SubscriptionListCopyWith<$Res>  {
  factory $SubscriptionListCopyWith(SubscriptionList value, $Res Function(SubscriptionList) _then) = _$SubscriptionListCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'validated_subscriptions') List<ValidatedSubscription> validatedSubscriptions,@JsonKey(name: 'cursor') String? cursor,@JsonKey(name: 'prev_cursor') String? prevCursor
});




}
/// @nodoc
class _$SubscriptionListCopyWithImpl<$Res>
    implements $SubscriptionListCopyWith<$Res> {
  _$SubscriptionListCopyWithImpl(this._self, this._then);

  final SubscriptionList _self;
  final $Res Function(SubscriptionList) _then;

/// Create a copy of SubscriptionList
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? validatedSubscriptions = null,Object? cursor = freezed,Object? prevCursor = freezed,}) {
  return _then(SubscriptionList(
validatedSubscriptions: null == validatedSubscriptions ? _self.validatedSubscriptions : validatedSubscriptions // ignore: cast_nullable_to_non_nullable
as List<ValidatedSubscription>,cursor: freezed == cursor ? _self.cursor : cursor // ignore: cast_nullable_to_non_nullable
as String?,prevCursor: freezed == prevCursor ? _self.prevCursor : prevCursor // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SubscriptionList].
extension SubscriptionListPatterns on SubscriptionList {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SubscriptionList value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SubscriptionList() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SubscriptionList value)  $default,){
final _that = this;
switch (_that) {
case _SubscriptionList():
return $default(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SubscriptionList value)?  $default,){
final _that = this;
switch (_that) {
case _SubscriptionList() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'validated_subscriptions')  List<ValidatedSubscription> validatedSubscriptions, @JsonKey(name: 'cursor')  String? cursor, @JsonKey(name: 'prev_cursor')  String? prevCursor)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SubscriptionList() when $default != null:
return $default(_that.validatedSubscriptions,_that.cursor,_that.prevCursor);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'validated_subscriptions')  List<ValidatedSubscription> validatedSubscriptions, @JsonKey(name: 'cursor')  String? cursor, @JsonKey(name: 'prev_cursor')  String? prevCursor)  $default,) {final _that = this;
switch (_that) {
case _SubscriptionList():
return $default(_that.validatedSubscriptions,_that.cursor,_that.prevCursor);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'validated_subscriptions')  List<ValidatedSubscription> validatedSubscriptions, @JsonKey(name: 'cursor')  String? cursor, @JsonKey(name: 'prev_cursor')  String? prevCursor)?  $default,) {final _that = this;
switch (_that) {
case _SubscriptionList() when $default != null:
return $default(_that.validatedSubscriptions,_that.cursor,_that.prevCursor);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SubscriptionList extends SubscriptionList {
  const _SubscriptionList({@JsonKey(name: 'validated_subscriptions')  List<ValidatedSubscription> validatedSubscriptions = const <ValidatedSubscription>[], @JsonKey(name: 'cursor') this.cursor, @JsonKey(name: 'prev_cursor') this.prevCursor}): _validatedSubscriptions = validatedSubscriptions,super._();
  factory _SubscriptionList.fromJson(Map<String, dynamic> json) => _$SubscriptionListFromJson(json);

 final  List<ValidatedSubscription> _validatedSubscriptions;
@override@JsonKey(name: 'validated_subscriptions') List<ValidatedSubscription> get validatedSubscriptions {
  if (_validatedSubscriptions is EqualUnmodifiableListView) return _validatedSubscriptions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_validatedSubscriptions);
}

@override@JsonKey(name: 'cursor') final  String? cursor;
@override@JsonKey(name: 'prev_cursor') final  String? prevCursor;

/// Create a copy of SubscriptionList
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SubscriptionListCopyWith<_SubscriptionList> get copyWith => __$SubscriptionListCopyWithImpl<_SubscriptionList>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SubscriptionListToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SubscriptionList&&const DeepCollectionEquality().equals(other.validatedSubscriptions, _validatedSubscriptions)&&(identical(other.cursor, cursor) || other.cursor == cursor)&&(identical(other.prevCursor, prevCursor) || other.prevCursor == prevCursor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_validatedSubscriptions),cursor,prevCursor);
}

@override
String toString() {
    return 'SubscriptionList(validatedSubscriptions: $validatedSubscriptions, cursor: $cursor, prevCursor: $prevCursor)';
}


}

/// @nodoc
abstract mixin class _$SubscriptionListCopyWith<$Res> implements $SubscriptionListCopyWith<$Res> {
  factory _$SubscriptionListCopyWith(_SubscriptionList value, $Res Function(_SubscriptionList) _then) = __$SubscriptionListCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'validated_subscriptions') List<ValidatedSubscription> validatedSubscriptions,@JsonKey(name: 'cursor') String? cursor,@JsonKey(name: 'prev_cursor') String? prevCursor
});




}
/// @nodoc
class __$SubscriptionListCopyWithImpl<$Res>
    implements _$SubscriptionListCopyWith<$Res> {
  __$SubscriptionListCopyWithImpl(this._self, this._then);

  final _SubscriptionList _self;
  final $Res Function(_SubscriptionList) _then;

/// Create a copy of SubscriptionList
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? validatedSubscriptions = null,Object? cursor = freezed,Object? prevCursor = freezed,}) {
  return _then(_SubscriptionList(
validatedSubscriptions: null == validatedSubscriptions ? _self._validatedSubscriptions : validatedSubscriptions // ignore: cast_nullable_to_non_nullable
as List<ValidatedSubscription>,cursor: freezed == cursor ? _self.cursor : cursor // ignore: cast_nullable_to_non_nullable
as String?,prevCursor: freezed == prevCursor ? _self.prevCursor : prevCursor // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ValidatedSubscription {

@JsonKey(name: 'user_id') String? get userId;@JsonKey(name: 'product_id') String? get productId;@JsonKey(name: 'original_transaction_id') String? get originalTransactionId;@JsonKey(name: 'store') StoreProvider? get store;@JsonKey(name: 'purchase_time') DateTime? get purchaseTime;@JsonKey(name: 'create_time') DateTime? get createTime;@JsonKey(name: 'update_time') DateTime? get updateTime;@JsonKey(name: 'environment') StoreEnvironment? get environment;@JsonKey(name: 'expiry_time') DateTime? get expiryTime;@JsonKey(name: 'refund_time') DateTime? get refundTime;@JsonKey(name: 'provider_response') String? get providerResponse;@JsonKey(name: 'provider_notification') String? get providerNotification;@JsonKey(name: 'active') bool get active;@JsonKey(name: 'provider') String? get provider;
/// Create a copy of ValidatedSubscription
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ValidatedSubscriptionCopyWith<ValidatedSubscription> get copyWith => _$ValidatedSubscriptionCopyWithImpl<ValidatedSubscription>(this as ValidatedSubscription, _$identity);

  /// Serializes this ValidatedSubscription to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ValidatedSubscription;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ValidatedSubscription&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.productId, _this.productId) || other.productId == _this.productId)&&(identical(other.originalTransactionId, _this.originalTransactionId) || other.originalTransactionId == _this.originalTransactionId)&&(identical(other.store, _this.store) || other.store == _this.store)&&(identical(other.purchaseTime, _this.purchaseTime) || other.purchaseTime == _this.purchaseTime)&&(identical(other.createTime, _this.createTime) || other.createTime == _this.createTime)&&(identical(other.updateTime, _this.updateTime) || other.updateTime == _this.updateTime)&&(identical(other.environment, _this.environment) || other.environment == _this.environment)&&(identical(other.expiryTime, _this.expiryTime) || other.expiryTime == _this.expiryTime)&&(identical(other.refundTime, _this.refundTime) || other.refundTime == _this.refundTime)&&(identical(other.providerResponse, _this.providerResponse) || other.providerResponse == _this.providerResponse)&&(identical(other.providerNotification, _this.providerNotification) || other.providerNotification == _this.providerNotification)&&(identical(other.active, _this.active) || other.active == _this.active)&&(identical(other.provider, _this.provider) || other.provider == _this.provider));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ValidatedSubscription;
  return Object.hash(runtimeType,_this.userId,_this.productId,_this.originalTransactionId,_this.store,_this.purchaseTime,_this.createTime,_this.updateTime,_this.environment,_this.expiryTime,_this.refundTime,_this.providerResponse,_this.providerNotification,_this.active,_this.provider);
}

@override
String toString() {
  final _this = this as ValidatedSubscription;
  return 'ValidatedSubscription(userId: ${_this.userId}, productId: ${_this.productId}, originalTransactionId: ${_this.originalTransactionId}, store: ${_this.store}, purchaseTime: ${_this.purchaseTime}, createTime: ${_this.createTime}, updateTime: ${_this.updateTime}, environment: ${_this.environment}, expiryTime: ${_this.expiryTime}, refundTime: ${_this.refundTime}, providerResponse: ${_this.providerResponse}, providerNotification: ${_this.providerNotification}, active: ${_this.active}, provider: ${_this.provider})';
}


}

/// @nodoc
abstract mixin class $ValidatedSubscriptionCopyWith<$Res>  {
  factory $ValidatedSubscriptionCopyWith(ValidatedSubscription value, $Res Function(ValidatedSubscription) _then) = _$ValidatedSubscriptionCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'user_id') String? userId,@JsonKey(name: 'product_id') String? productId,@JsonKey(name: 'original_transaction_id') String? originalTransactionId,@JsonKey(name: 'store') StoreProvider? store,@JsonKey(name: 'purchase_time') DateTime? purchaseTime,@JsonKey(name: 'create_time') DateTime? createTime,@JsonKey(name: 'update_time') DateTime? updateTime,@JsonKey(name: 'environment') StoreEnvironment? environment,@JsonKey(name: 'expiry_time') DateTime? expiryTime,@JsonKey(name: 'refund_time') DateTime? refundTime,@JsonKey(name: 'provider_response') String? providerResponse,@JsonKey(name: 'provider_notification') String? providerNotification,@JsonKey(name: 'active') bool active,@JsonKey(name: 'provider') String? provider
});




}
/// @nodoc
class _$ValidatedSubscriptionCopyWithImpl<$Res>
    implements $ValidatedSubscriptionCopyWith<$Res> {
  _$ValidatedSubscriptionCopyWithImpl(this._self, this._then);

  final ValidatedSubscription _self;
  final $Res Function(ValidatedSubscription) _then;

/// Create a copy of ValidatedSubscription
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? userId = freezed,Object? productId = freezed,Object? originalTransactionId = freezed,Object? store = freezed,Object? purchaseTime = freezed,Object? createTime = freezed,Object? updateTime = freezed,Object? environment = freezed,Object? expiryTime = freezed,Object? refundTime = freezed,Object? providerResponse = freezed,Object? providerNotification = freezed,Object? active = null,Object? provider = freezed,}) {
  return _then(ValidatedSubscription(
userId: freezed == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String?,productId: freezed == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String?,originalTransactionId: freezed == originalTransactionId ? _self.originalTransactionId : originalTransactionId // ignore: cast_nullable_to_non_nullable
as String?,store: freezed == store ? _self.store : store // ignore: cast_nullable_to_non_nullable
as StoreProvider?,purchaseTime: freezed == purchaseTime ? _self.purchaseTime : purchaseTime // ignore: cast_nullable_to_non_nullable
as DateTime?,createTime: freezed == createTime ? _self.createTime : createTime // ignore: cast_nullable_to_non_nullable
as DateTime?,updateTime: freezed == updateTime ? _self.updateTime : updateTime // ignore: cast_nullable_to_non_nullable
as DateTime?,environment: freezed == environment ? _self.environment : environment // ignore: cast_nullable_to_non_nullable
as StoreEnvironment?,expiryTime: freezed == expiryTime ? _self.expiryTime : expiryTime // ignore: cast_nullable_to_non_nullable
as DateTime?,refundTime: freezed == refundTime ? _self.refundTime : refundTime // ignore: cast_nullable_to_non_nullable
as DateTime?,providerResponse: freezed == providerResponse ? _self.providerResponse : providerResponse // ignore: cast_nullable_to_non_nullable
as String?,providerNotification: freezed == providerNotification ? _self.providerNotification : providerNotification // ignore: cast_nullable_to_non_nullable
as String?,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,provider: freezed == provider ? _self.provider : provider // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ValidatedSubscription].
extension ValidatedSubscriptionPatterns on ValidatedSubscription {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ValidatedSubscription value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ValidatedSubscription() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ValidatedSubscription value)  $default,){
final _that = this;
switch (_that) {
case _ValidatedSubscription():
return $default(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ValidatedSubscription value)?  $default,){
final _that = this;
switch (_that) {
case _ValidatedSubscription() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'user_id')  String? userId, @JsonKey(name: 'product_id')  String? productId, @JsonKey(name: 'original_transaction_id')  String? originalTransactionId, @JsonKey(name: 'store')  StoreProvider? store, @JsonKey(name: 'purchase_time')  DateTime? purchaseTime, @JsonKey(name: 'create_time')  DateTime? createTime, @JsonKey(name: 'update_time')  DateTime? updateTime, @JsonKey(name: 'environment')  StoreEnvironment? environment, @JsonKey(name: 'expiry_time')  DateTime? expiryTime, @JsonKey(name: 'refund_time')  DateTime? refundTime, @JsonKey(name: 'provider_response')  String? providerResponse, @JsonKey(name: 'provider_notification')  String? providerNotification, @JsonKey(name: 'active')  bool active, @JsonKey(name: 'provider')  String? provider)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ValidatedSubscription() when $default != null:
return $default(_that.userId,_that.productId,_that.originalTransactionId,_that.store,_that.purchaseTime,_that.createTime,_that.updateTime,_that.environment,_that.expiryTime,_that.refundTime,_that.providerResponse,_that.providerNotification,_that.active,_that.provider);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'user_id')  String? userId, @JsonKey(name: 'product_id')  String? productId, @JsonKey(name: 'original_transaction_id')  String? originalTransactionId, @JsonKey(name: 'store')  StoreProvider? store, @JsonKey(name: 'purchase_time')  DateTime? purchaseTime, @JsonKey(name: 'create_time')  DateTime? createTime, @JsonKey(name: 'update_time')  DateTime? updateTime, @JsonKey(name: 'environment')  StoreEnvironment? environment, @JsonKey(name: 'expiry_time')  DateTime? expiryTime, @JsonKey(name: 'refund_time')  DateTime? refundTime, @JsonKey(name: 'provider_response')  String? providerResponse, @JsonKey(name: 'provider_notification')  String? providerNotification, @JsonKey(name: 'active')  bool active, @JsonKey(name: 'provider')  String? provider)  $default,) {final _that = this;
switch (_that) {
case _ValidatedSubscription():
return $default(_that.userId,_that.productId,_that.originalTransactionId,_that.store,_that.purchaseTime,_that.createTime,_that.updateTime,_that.environment,_that.expiryTime,_that.refundTime,_that.providerResponse,_that.providerNotification,_that.active,_that.provider);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'user_id')  String? userId, @JsonKey(name: 'product_id')  String? productId, @JsonKey(name: 'original_transaction_id')  String? originalTransactionId, @JsonKey(name: 'store')  StoreProvider? store, @JsonKey(name: 'purchase_time')  DateTime? purchaseTime, @JsonKey(name: 'create_time')  DateTime? createTime, @JsonKey(name: 'update_time')  DateTime? updateTime, @JsonKey(name: 'environment')  StoreEnvironment? environment, @JsonKey(name: 'expiry_time')  DateTime? expiryTime, @JsonKey(name: 'refund_time')  DateTime? refundTime, @JsonKey(name: 'provider_response')  String? providerResponse, @JsonKey(name: 'provider_notification')  String? providerNotification, @JsonKey(name: 'active')  bool active, @JsonKey(name: 'provider')  String? provider)?  $default,) {final _that = this;
switch (_that) {
case _ValidatedSubscription() when $default != null:
return $default(_that.userId,_that.productId,_that.originalTransactionId,_that.store,_that.purchaseTime,_that.createTime,_that.updateTime,_that.environment,_that.expiryTime,_that.refundTime,_that.providerResponse,_that.providerNotification,_that.active,_that.provider);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ValidatedSubscription extends ValidatedSubscription {
  const _ValidatedSubscription({@JsonKey(name: 'user_id') this.userId, @JsonKey(name: 'product_id') this.productId, @JsonKey(name: 'original_transaction_id') this.originalTransactionId, @JsonKey(name: 'store') this.store, @JsonKey(name: 'purchase_time') this.purchaseTime, @JsonKey(name: 'create_time') this.createTime, @JsonKey(name: 'update_time') this.updateTime, @JsonKey(name: 'environment') this.environment, @JsonKey(name: 'expiry_time') this.expiryTime, @JsonKey(name: 'refund_time') this.refundTime, @JsonKey(name: 'provider_response') this.providerResponse, @JsonKey(name: 'provider_notification') this.providerNotification, @JsonKey(name: 'active') this.active = false, @JsonKey(name: 'provider') this.provider}): super._();
  factory _ValidatedSubscription.fromJson(Map<String, dynamic> json) => _$ValidatedSubscriptionFromJson(json);

@override@JsonKey(name: 'user_id') final  String? userId;
@override@JsonKey(name: 'product_id') final  String? productId;
@override@JsonKey(name: 'original_transaction_id') final  String? originalTransactionId;
@override@JsonKey(name: 'store') final  StoreProvider? store;
@override@JsonKey(name: 'purchase_time') final  DateTime? purchaseTime;
@override@JsonKey(name: 'create_time') final  DateTime? createTime;
@override@JsonKey(name: 'update_time') final  DateTime? updateTime;
@override@JsonKey(name: 'environment') final  StoreEnvironment? environment;
@override@JsonKey(name: 'expiry_time') final  DateTime? expiryTime;
@override@JsonKey(name: 'refund_time') final  DateTime? refundTime;
@override@JsonKey(name: 'provider_response') final  String? providerResponse;
@override@JsonKey(name: 'provider_notification') final  String? providerNotification;
@override@JsonKey(name: 'active') final  bool active;
@override@JsonKey(name: 'provider') final  String? provider;

/// Create a copy of ValidatedSubscription
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ValidatedSubscriptionCopyWith<_ValidatedSubscription> get copyWith => __$ValidatedSubscriptionCopyWithImpl<_ValidatedSubscription>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ValidatedSubscriptionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ValidatedSubscription&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.originalTransactionId, originalTransactionId) || other.originalTransactionId == originalTransactionId)&&(identical(other.store, store) || other.store == store)&&(identical(other.purchaseTime, purchaseTime) || other.purchaseTime == purchaseTime)&&(identical(other.createTime, createTime) || other.createTime == createTime)&&(identical(other.updateTime, updateTime) || other.updateTime == updateTime)&&(identical(other.environment, environment) || other.environment == environment)&&(identical(other.expiryTime, expiryTime) || other.expiryTime == expiryTime)&&(identical(other.refundTime, refundTime) || other.refundTime == refundTime)&&(identical(other.providerResponse, providerResponse) || other.providerResponse == providerResponse)&&(identical(other.providerNotification, providerNotification) || other.providerNotification == providerNotification)&&(identical(other.active, active) || other.active == active)&&(identical(other.provider, provider) || other.provider == provider));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,userId,productId,originalTransactionId,store,purchaseTime,createTime,updateTime,environment,expiryTime,refundTime,providerResponse,providerNotification,active,provider);
}

@override
String toString() {
    return 'ValidatedSubscription(userId: $userId, productId: $productId, originalTransactionId: $originalTransactionId, store: $store, purchaseTime: $purchaseTime, createTime: $createTime, updateTime: $updateTime, environment: $environment, expiryTime: $expiryTime, refundTime: $refundTime, providerResponse: $providerResponse, providerNotification: $providerNotification, active: $active, provider: $provider)';
}


}

/// @nodoc
abstract mixin class _$ValidatedSubscriptionCopyWith<$Res> implements $ValidatedSubscriptionCopyWith<$Res> {
  factory _$ValidatedSubscriptionCopyWith(_ValidatedSubscription value, $Res Function(_ValidatedSubscription) _then) = __$ValidatedSubscriptionCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'user_id') String? userId,@JsonKey(name: 'product_id') String? productId,@JsonKey(name: 'original_transaction_id') String? originalTransactionId,@JsonKey(name: 'store') StoreProvider? store,@JsonKey(name: 'purchase_time') DateTime? purchaseTime,@JsonKey(name: 'create_time') DateTime? createTime,@JsonKey(name: 'update_time') DateTime? updateTime,@JsonKey(name: 'environment') StoreEnvironment? environment,@JsonKey(name: 'expiry_time') DateTime? expiryTime,@JsonKey(name: 'refund_time') DateTime? refundTime,@JsonKey(name: 'provider_response') String? providerResponse,@JsonKey(name: 'provider_notification') String? providerNotification,@JsonKey(name: 'active') bool active,@JsonKey(name: 'provider') String? provider
});




}
/// @nodoc
class __$ValidatedSubscriptionCopyWithImpl<$Res>
    implements _$ValidatedSubscriptionCopyWith<$Res> {
  __$ValidatedSubscriptionCopyWithImpl(this._self, this._then);

  final _ValidatedSubscription _self;
  final $Res Function(_ValidatedSubscription) _then;

/// Create a copy of ValidatedSubscription
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? userId = freezed,Object? productId = freezed,Object? originalTransactionId = freezed,Object? store = freezed,Object? purchaseTime = freezed,Object? createTime = freezed,Object? updateTime = freezed,Object? environment = freezed,Object? expiryTime = freezed,Object? refundTime = freezed,Object? providerResponse = freezed,Object? providerNotification = freezed,Object? active = null,Object? provider = freezed,}) {
  return _then(_ValidatedSubscription(
userId: freezed == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String?,productId: freezed == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String?,originalTransactionId: freezed == originalTransactionId ? _self.originalTransactionId : originalTransactionId // ignore: cast_nullable_to_non_nullable
as String?,store: freezed == store ? _self.store : store // ignore: cast_nullable_to_non_nullable
as StoreProvider?,purchaseTime: freezed == purchaseTime ? _self.purchaseTime : purchaseTime // ignore: cast_nullable_to_non_nullable
as DateTime?,createTime: freezed == createTime ? _self.createTime : createTime // ignore: cast_nullable_to_non_nullable
as DateTime?,updateTime: freezed == updateTime ? _self.updateTime : updateTime // ignore: cast_nullable_to_non_nullable
as DateTime?,environment: freezed == environment ? _self.environment : environment // ignore: cast_nullable_to_non_nullable
as StoreEnvironment?,expiryTime: freezed == expiryTime ? _self.expiryTime : expiryTime // ignore: cast_nullable_to_non_nullable
as DateTime?,refundTime: freezed == refundTime ? _self.refundTime : refundTime // ignore: cast_nullable_to_non_nullable
as DateTime?,providerResponse: freezed == providerResponse ? _self.providerResponse : providerResponse // ignore: cast_nullable_to_non_nullable
as String?,providerNotification: freezed == providerNotification ? _self.providerNotification : providerNotification // ignore: cast_nullable_to_non_nullable
as String?,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,provider: freezed == provider ? _self.provider : provider // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
