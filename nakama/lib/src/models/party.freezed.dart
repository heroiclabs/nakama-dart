// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'party.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PartyData {

/// The party unique ID.
@JsonKey(name: 'party_id') String get partyId;/// A reference to the user presence that sent this data, if any.
@JsonKey(name: 'presence') UserPresence? get presence;/// Op code value.
@JsonKey(name: 'op_code') int get opCode;/// Data payload, if any.
@JsonKey(name: 'data') List<int>? get data;
/// Create a copy of PartyData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PartyDataCopyWith<PartyData> get copyWith => _$PartyDataCopyWithImpl<PartyData>(this as PartyData, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PartyData;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PartyData&&(identical(other.partyId, _this.partyId) || other.partyId == _this.partyId)&&(identical(other.presence, _this.presence) || other.presence == _this.presence)&&(identical(other.opCode, _this.opCode) || other.opCode == _this.opCode)&&const DeepCollectionEquality().equals(other.data, _this.data));
}


@override
int get hashCode {
  final _this = this as PartyData;
  return Object.hash(runtimeType,_this.partyId,_this.presence,_this.opCode,const DeepCollectionEquality().hash(_this.data));
}

@override
String toString() {
  final _this = this as PartyData;
  return 'PartyData(partyId: ${_this.partyId}, presence: ${_this.presence}, opCode: ${_this.opCode}, data: ${_this.data})';
}


}

/// @nodoc
abstract mixin class $PartyDataCopyWith<$Res>  {
  factory $PartyDataCopyWith(PartyData value, $Res Function(PartyData) _then) = _$PartyDataCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'party_id') String partyId,@JsonKey(name: 'presence') UserPresence? presence,@JsonKey(name: 'op_code') int opCode,@JsonKey(name: 'data') List<int>? data
});


$UserPresenceCopyWith<$Res>? get presence;

}
/// @nodoc
class _$PartyDataCopyWithImpl<$Res>
    implements $PartyDataCopyWith<$Res> {
  _$PartyDataCopyWithImpl(this._self, this._then);

  final PartyData _self;
  final $Res Function(PartyData) _then;

/// Create a copy of PartyData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? partyId = null,Object? presence = freezed,Object? opCode = null,Object? data = freezed,}) {
  return _then(PartyData(
partyId: null == partyId ? _self.partyId : partyId // ignore: cast_nullable_to_non_nullable
as String,presence: freezed == presence ? _self.presence : presence // ignore: cast_nullable_to_non_nullable
as UserPresence?,opCode: null == opCode ? _self.opCode : opCode // ignore: cast_nullable_to_non_nullable
as int,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as List<int>?,
  ));
}
/// Create a copy of PartyData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserPresenceCopyWith<$Res>? get presence {
    if (_self.presence == null) {
    return null;
  }

  return $UserPresenceCopyWith<$Res>(_self.presence!, (value) {
    return _then(_self.copyWith(presence: value));
  });
}
}


/// Adds pattern-matching-related methods to [PartyData].
extension PartyDataPatterns on PartyData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PartyData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PartyData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PartyData value)  $default,){
final _that = this;
switch (_that) {
case _PartyData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PartyData value)?  $default,){
final _that = this;
switch (_that) {
case _PartyData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'party_id')  String partyId, @JsonKey(name: 'presence')  UserPresence? presence, @JsonKey(name: 'op_code')  int opCode, @JsonKey(name: 'data')  List<int>? data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PartyData() when $default != null:
return $default(_that.partyId,_that.presence,_that.opCode,_that.data);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'party_id')  String partyId, @JsonKey(name: 'presence')  UserPresence? presence, @JsonKey(name: 'op_code')  int opCode, @JsonKey(name: 'data')  List<int>? data)  $default,) {final _that = this;
switch (_that) {
case _PartyData():
return $default(_that.partyId,_that.presence,_that.opCode,_that.data);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'party_id')  String partyId, @JsonKey(name: 'presence')  UserPresence? presence, @JsonKey(name: 'op_code')  int opCode, @JsonKey(name: 'data')  List<int>? data)?  $default,) {final _that = this;
switch (_that) {
case _PartyData() when $default != null:
return $default(_that.partyId,_that.presence,_that.opCode,_that.data);case _:
  return null;

}
}

}

/// @nodoc


class _PartyData extends PartyData {
  const _PartyData({@JsonKey(name: 'party_id') required this.partyId, @JsonKey(name: 'presence') this.presence, @JsonKey(name: 'op_code') required this.opCode, @JsonKey(name: 'data')  List<int>? data}): _data = data,super._();
  

/// The party unique ID.
@override@JsonKey(name: 'party_id') final  String partyId;
/// A reference to the user presence that sent this data, if any.
@override@JsonKey(name: 'presence') final  UserPresence? presence;
/// Op code value.
@override@JsonKey(name: 'op_code') final  int opCode;
/// Data payload, if any.
 final  List<int>? _data;
/// Data payload, if any.
@override@JsonKey(name: 'data') List<int>? get data {
  final value = _data;
  if (value == null) return null;
  if (_data is EqualUnmodifiableListView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of PartyData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PartyDataCopyWith<_PartyData> get copyWith => __$PartyDataCopyWithImpl<_PartyData>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PartyData&&(identical(other.partyId, partyId) || other.partyId == partyId)&&(identical(other.presence, presence) || other.presence == presence)&&(identical(other.opCode, opCode) || other.opCode == opCode)&&const DeepCollectionEquality().equals(other.data, _data));
}


@override
int get hashCode {
    return Object.hash(runtimeType,partyId,presence,opCode,const DeepCollectionEquality().hash(_data));
}

@override
String toString() {
    return 'PartyData(partyId: $partyId, presence: $presence, opCode: $opCode, data: $data)';
}


}

/// @nodoc
abstract mixin class _$PartyDataCopyWith<$Res> implements $PartyDataCopyWith<$Res> {
  factory _$PartyDataCopyWith(_PartyData value, $Res Function(_PartyData) _then) = __$PartyDataCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'party_id') String partyId,@JsonKey(name: 'presence') UserPresence? presence,@JsonKey(name: 'op_code') int opCode,@JsonKey(name: 'data') List<int>? data
});


@override $UserPresenceCopyWith<$Res>? get presence;

}
/// @nodoc
class __$PartyDataCopyWithImpl<$Res>
    implements _$PartyDataCopyWith<$Res> {
  __$PartyDataCopyWithImpl(this._self, this._then);

  final _PartyData _self;
  final $Res Function(_PartyData) _then;

/// Create a copy of PartyData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? partyId = null,Object? presence = freezed,Object? opCode = null,Object? data = freezed,}) {
  return _then(_PartyData(
partyId: null == partyId ? _self.partyId : partyId // ignore: cast_nullable_to_non_nullable
as String,presence: freezed == presence ? _self.presence : presence // ignore: cast_nullable_to_non_nullable
as UserPresence?,opCode: null == opCode ? _self.opCode : opCode // ignore: cast_nullable_to_non_nullable
as int,data: freezed == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as List<int>?,
  ));
}

/// Create a copy of PartyData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserPresenceCopyWith<$Res>? get presence {
    if (_self.presence == null) {
    return null;
  }

  return $UserPresenceCopyWith<$Res>(_self.presence!, (value) {
    return _then(_self.copyWith(presence: value));
  });
}
}

/// @nodoc
mixin _$PartyPresenceEvent {

/// The party unique ID.
@JsonKey(name: 'party_id') String get partyId;/// Presences that have joined the party.
@JsonKey(name: 'joins') List<UserPresence>? get joins;/// Presences that have left the party.
@JsonKey(name: 'leaves') List<UserPresence>? get leaves;
/// Create a copy of PartyPresenceEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PartyPresenceEventCopyWith<PartyPresenceEvent> get copyWith => _$PartyPresenceEventCopyWithImpl<PartyPresenceEvent>(this as PartyPresenceEvent, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PartyPresenceEvent;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PartyPresenceEvent&&(identical(other.partyId, _this.partyId) || other.partyId == _this.partyId)&&const DeepCollectionEquality().equals(other.joins, _this.joins)&&const DeepCollectionEquality().equals(other.leaves, _this.leaves));
}


@override
int get hashCode {
  final _this = this as PartyPresenceEvent;
  return Object.hash(runtimeType,_this.partyId,const DeepCollectionEquality().hash(_this.joins),const DeepCollectionEquality().hash(_this.leaves));
}

@override
String toString() {
  final _this = this as PartyPresenceEvent;
  return 'PartyPresenceEvent(partyId: ${_this.partyId}, joins: ${_this.joins}, leaves: ${_this.leaves})';
}


}

/// @nodoc
abstract mixin class $PartyPresenceEventCopyWith<$Res>  {
  factory $PartyPresenceEventCopyWith(PartyPresenceEvent value, $Res Function(PartyPresenceEvent) _then) = _$PartyPresenceEventCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'party_id') String partyId,@JsonKey(name: 'joins') List<UserPresence>? joins,@JsonKey(name: 'leaves') List<UserPresence>? leaves
});




}
/// @nodoc
class _$PartyPresenceEventCopyWithImpl<$Res>
    implements $PartyPresenceEventCopyWith<$Res> {
  _$PartyPresenceEventCopyWithImpl(this._self, this._then);

  final PartyPresenceEvent _self;
  final $Res Function(PartyPresenceEvent) _then;

/// Create a copy of PartyPresenceEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? partyId = null,Object? joins = freezed,Object? leaves = freezed,}) {
  return _then(PartyPresenceEvent(
partyId: null == partyId ? _self.partyId : partyId // ignore: cast_nullable_to_non_nullable
as String,joins: freezed == joins ? _self.joins : joins // ignore: cast_nullable_to_non_nullable
as List<UserPresence>?,leaves: freezed == leaves ? _self.leaves : leaves // ignore: cast_nullable_to_non_nullable
as List<UserPresence>?,
  ));
}

}


/// Adds pattern-matching-related methods to [PartyPresenceEvent].
extension PartyPresenceEventPatterns on PartyPresenceEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PartyPresenceEvent value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PartyPresenceEvent() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PartyPresenceEvent value)  $default,){
final _that = this;
switch (_that) {
case _PartyPresenceEvent():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PartyPresenceEvent value)?  $default,){
final _that = this;
switch (_that) {
case _PartyPresenceEvent() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'party_id')  String partyId, @JsonKey(name: 'joins')  List<UserPresence>? joins, @JsonKey(name: 'leaves')  List<UserPresence>? leaves)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PartyPresenceEvent() when $default != null:
return $default(_that.partyId,_that.joins,_that.leaves);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'party_id')  String partyId, @JsonKey(name: 'joins')  List<UserPresence>? joins, @JsonKey(name: 'leaves')  List<UserPresence>? leaves)  $default,) {final _that = this;
switch (_that) {
case _PartyPresenceEvent():
return $default(_that.partyId,_that.joins,_that.leaves);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'party_id')  String partyId, @JsonKey(name: 'joins')  List<UserPresence>? joins, @JsonKey(name: 'leaves')  List<UserPresence>? leaves)?  $default,) {final _that = this;
switch (_that) {
case _PartyPresenceEvent() when $default != null:
return $default(_that.partyId,_that.joins,_that.leaves);case _:
  return null;

}
}

}

/// @nodoc


class _PartyPresenceEvent extends PartyPresenceEvent {
  const _PartyPresenceEvent({@JsonKey(name: 'party_id') required this.partyId, @JsonKey(name: 'joins')  List<UserPresence>? joins, @JsonKey(name: 'leaves')  List<UserPresence>? leaves}): _joins = joins,_leaves = leaves,super._();
  

/// The party unique ID.
@override@JsonKey(name: 'party_id') final  String partyId;
/// Presences that have joined the party.
 final  List<UserPresence>? _joins;
/// Presences that have joined the party.
@override@JsonKey(name: 'joins') List<UserPresence>? get joins {
  final value = _joins;
  if (value == null) return null;
  if (_joins is EqualUnmodifiableListView) return _joins;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

/// Presences that have left the party.
 final  List<UserPresence>? _leaves;
/// Presences that have left the party.
@override@JsonKey(name: 'leaves') List<UserPresence>? get leaves {
  final value = _leaves;
  if (value == null) return null;
  if (_leaves is EqualUnmodifiableListView) return _leaves;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of PartyPresenceEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PartyPresenceEventCopyWith<_PartyPresenceEvent> get copyWith => __$PartyPresenceEventCopyWithImpl<_PartyPresenceEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PartyPresenceEvent&&(identical(other.partyId, partyId) || other.partyId == partyId)&&const DeepCollectionEquality().equals(other.joins, _joins)&&const DeepCollectionEquality().equals(other.leaves, _leaves));
}


@override
int get hashCode {
    return Object.hash(runtimeType,partyId,const DeepCollectionEquality().hash(_joins),const DeepCollectionEquality().hash(_leaves));
}

@override
String toString() {
    return 'PartyPresenceEvent(partyId: $partyId, joins: $joins, leaves: $leaves)';
}


}

/// @nodoc
abstract mixin class _$PartyPresenceEventCopyWith<$Res> implements $PartyPresenceEventCopyWith<$Res> {
  factory _$PartyPresenceEventCopyWith(_PartyPresenceEvent value, $Res Function(_PartyPresenceEvent) _then) = __$PartyPresenceEventCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'party_id') String partyId,@JsonKey(name: 'joins') List<UserPresence>? joins,@JsonKey(name: 'leaves') List<UserPresence>? leaves
});




}
/// @nodoc
class __$PartyPresenceEventCopyWithImpl<$Res>
    implements _$PartyPresenceEventCopyWith<$Res> {
  __$PartyPresenceEventCopyWithImpl(this._self, this._then);

  final _PartyPresenceEvent _self;
  final $Res Function(_PartyPresenceEvent) _then;

/// Create a copy of PartyPresenceEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? partyId = null,Object? joins = freezed,Object? leaves = freezed,}) {
  return _then(_PartyPresenceEvent(
partyId: null == partyId ? _self.partyId : partyId // ignore: cast_nullable_to_non_nullable
as String,joins: freezed == joins ? _self._joins : joins // ignore: cast_nullable_to_non_nullable
as List<UserPresence>?,leaves: freezed == leaves ? _self._leaves : leaves // ignore: cast_nullable_to_non_nullable
as List<UserPresence>?,
  ));
}


}

/// @nodoc
mixin _$PartyLeader {

/// The ID of the party to announce the new leader for.
@JsonKey(name: 'party_id') String get partyId;/// The presence of the new party leader.
@JsonKey(name: 'presence') UserPresence? get newLeader;
/// Create a copy of PartyLeader
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PartyLeaderCopyWith<PartyLeader> get copyWith => _$PartyLeaderCopyWithImpl<PartyLeader>(this as PartyLeader, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PartyLeader;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PartyLeader&&(identical(other.partyId, _this.partyId) || other.partyId == _this.partyId)&&(identical(other.newLeader, _this.newLeader) || other.newLeader == _this.newLeader));
}


@override
int get hashCode {
  final _this = this as PartyLeader;
  return Object.hash(runtimeType,_this.partyId,_this.newLeader);
}

@override
String toString() {
  final _this = this as PartyLeader;
  return 'PartyLeader(partyId: ${_this.partyId}, newLeader: ${_this.newLeader})';
}


}

/// @nodoc
abstract mixin class $PartyLeaderCopyWith<$Res>  {
  factory $PartyLeaderCopyWith(PartyLeader value, $Res Function(PartyLeader) _then) = _$PartyLeaderCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'party_id') String partyId,@JsonKey(name: 'presence') UserPresence? newLeader
});


$UserPresenceCopyWith<$Res>? get newLeader;

}
/// @nodoc
class _$PartyLeaderCopyWithImpl<$Res>
    implements $PartyLeaderCopyWith<$Res> {
  _$PartyLeaderCopyWithImpl(this._self, this._then);

  final PartyLeader _self;
  final $Res Function(PartyLeader) _then;

/// Create a copy of PartyLeader
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? partyId = null,Object? newLeader = freezed,}) {
  return _then(PartyLeader(
partyId: null == partyId ? _self.partyId : partyId // ignore: cast_nullable_to_non_nullable
as String,newLeader: freezed == newLeader ? _self.newLeader : newLeader // ignore: cast_nullable_to_non_nullable
as UserPresence?,
  ));
}
/// Create a copy of PartyLeader
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserPresenceCopyWith<$Res>? get newLeader {
    if (_self.newLeader == null) {
    return null;
  }

  return $UserPresenceCopyWith<$Res>(_self.newLeader!, (value) {
    return _then(_self.copyWith(newLeader: value));
  });
}
}


/// Adds pattern-matching-related methods to [PartyLeader].
extension PartyLeaderPatterns on PartyLeader {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PartyLeader value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PartyLeader() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PartyLeader value)  $default,){
final _that = this;
switch (_that) {
case _PartyLeader():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PartyLeader value)?  $default,){
final _that = this;
switch (_that) {
case _PartyLeader() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'party_id')  String partyId, @JsonKey(name: 'presence')  UserPresence? newLeader)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PartyLeader() when $default != null:
return $default(_that.partyId,_that.newLeader);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'party_id')  String partyId, @JsonKey(name: 'presence')  UserPresence? newLeader)  $default,) {final _that = this;
switch (_that) {
case _PartyLeader():
return $default(_that.partyId,_that.newLeader);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'party_id')  String partyId, @JsonKey(name: 'presence')  UserPresence? newLeader)?  $default,) {final _that = this;
switch (_that) {
case _PartyLeader() when $default != null:
return $default(_that.partyId,_that.newLeader);case _:
  return null;

}
}

}

/// @nodoc


class _PartyLeader extends PartyLeader {
  const _PartyLeader({@JsonKey(name: 'party_id') required this.partyId, @JsonKey(name: 'presence') this.newLeader}): super._();
  

/// The ID of the party to announce the new leader for.
@override@JsonKey(name: 'party_id') final  String partyId;
/// The presence of the new party leader.
@override@JsonKey(name: 'presence') final  UserPresence? newLeader;

/// Create a copy of PartyLeader
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PartyLeaderCopyWith<_PartyLeader> get copyWith => __$PartyLeaderCopyWithImpl<_PartyLeader>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PartyLeader&&(identical(other.partyId, partyId) || other.partyId == partyId)&&(identical(other.newLeader, newLeader) || other.newLeader == newLeader));
}


@override
int get hashCode {
    return Object.hash(runtimeType,partyId,newLeader);
}

@override
String toString() {
    return 'PartyLeader(partyId: $partyId, newLeader: $newLeader)';
}


}

/// @nodoc
abstract mixin class _$PartyLeaderCopyWith<$Res> implements $PartyLeaderCopyWith<$Res> {
  factory _$PartyLeaderCopyWith(_PartyLeader value, $Res Function(_PartyLeader) _then) = __$PartyLeaderCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'party_id') String partyId,@JsonKey(name: 'presence') UserPresence? newLeader
});


@override $UserPresenceCopyWith<$Res>? get newLeader;

}
/// @nodoc
class __$PartyLeaderCopyWithImpl<$Res>
    implements _$PartyLeaderCopyWith<$Res> {
  __$PartyLeaderCopyWithImpl(this._self, this._then);

  final _PartyLeader _self;
  final $Res Function(_PartyLeader) _then;

/// Create a copy of PartyLeader
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? partyId = null,Object? newLeader = freezed,}) {
  return _then(_PartyLeader(
partyId: null == partyId ? _self.partyId : partyId // ignore: cast_nullable_to_non_nullable
as String,newLeader: freezed == newLeader ? _self.newLeader : newLeader // ignore: cast_nullable_to_non_nullable
as UserPresence?,
  ));
}

/// Create a copy of PartyLeader
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserPresenceCopyWith<$Res>? get newLeader {
    if (_self.newLeader == null) {
    return null;
  }

  return $UserPresenceCopyWith<$Res>(_self.newLeader!, (value) {
    return _then(_self.copyWith(newLeader: value));
  });
}
}

/// @nodoc
mixin _$PartyClose {

/// The ID of the party that was closed.
@JsonKey(name: 'party_id') String get partyId;
/// Create a copy of PartyClose
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PartyCloseCopyWith<PartyClose> get copyWith => _$PartyCloseCopyWithImpl<PartyClose>(this as PartyClose, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PartyClose;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PartyClose&&(identical(other.partyId, _this.partyId) || other.partyId == _this.partyId));
}


@override
int get hashCode {
  final _this = this as PartyClose;
  return Object.hash(runtimeType,_this.partyId);
}

@override
String toString() {
  final _this = this as PartyClose;
  return 'PartyClose(partyId: ${_this.partyId})';
}


}

/// @nodoc
abstract mixin class $PartyCloseCopyWith<$Res>  {
  factory $PartyCloseCopyWith(PartyClose value, $Res Function(PartyClose) _then) = _$PartyCloseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'party_id') String partyId
});




}
/// @nodoc
class _$PartyCloseCopyWithImpl<$Res>
    implements $PartyCloseCopyWith<$Res> {
  _$PartyCloseCopyWithImpl(this._self, this._then);

  final PartyClose _self;
  final $Res Function(PartyClose) _then;

/// Create a copy of PartyClose
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? partyId = null,}) {
  return _then(PartyClose(
partyId: null == partyId ? _self.partyId : partyId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [PartyClose].
extension PartyClosePatterns on PartyClose {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PartyClose value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PartyClose() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PartyClose value)  $default,){
final _that = this;
switch (_that) {
case _PartyClose():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PartyClose value)?  $default,){
final _that = this;
switch (_that) {
case _PartyClose() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'party_id')  String partyId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PartyClose() when $default != null:
return $default(_that.partyId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'party_id')  String partyId)  $default,) {final _that = this;
switch (_that) {
case _PartyClose():
return $default(_that.partyId);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'party_id')  String partyId)?  $default,) {final _that = this;
switch (_that) {
case _PartyClose() when $default != null:
return $default(_that.partyId);case _:
  return null;

}
}

}

/// @nodoc


class _PartyClose extends PartyClose {
  const _PartyClose({@JsonKey(name: 'party_id') required this.partyId}): super._();
  

/// The ID of the party that was closed.
@override@JsonKey(name: 'party_id') final  String partyId;

/// Create a copy of PartyClose
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PartyCloseCopyWith<_PartyClose> get copyWith => __$PartyCloseCopyWithImpl<_PartyClose>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PartyClose&&(identical(other.partyId, partyId) || other.partyId == partyId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,partyId);
}

@override
String toString() {
    return 'PartyClose(partyId: $partyId)';
}


}

/// @nodoc
abstract mixin class _$PartyCloseCopyWith<$Res> implements $PartyCloseCopyWith<$Res> {
  factory _$PartyCloseCopyWith(_PartyClose value, $Res Function(_PartyClose) _then) = __$PartyCloseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'party_id') String partyId
});




}
/// @nodoc
class __$PartyCloseCopyWithImpl<$Res>
    implements _$PartyCloseCopyWith<$Res> {
  __$PartyCloseCopyWithImpl(this._self, this._then);

  final _PartyClose _self;
  final $Res Function(_PartyClose) _then;

/// Create a copy of PartyClose
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? partyId = null,}) {
  return _then(_PartyClose(
partyId: null == partyId ? _self.partyId : partyId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$PartyJoinRequest {

/// The ID of the party these presences are attempting to join.
@JsonKey(name: 'party_id') String get partyId;/// Presences attempting to join the party.
@JsonKey(name: 'presences') List<UserPresence> get presences;
/// Create a copy of PartyJoinRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PartyJoinRequestCopyWith<PartyJoinRequest> get copyWith => _$PartyJoinRequestCopyWithImpl<PartyJoinRequest>(this as PartyJoinRequest, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PartyJoinRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PartyJoinRequest&&(identical(other.partyId, _this.partyId) || other.partyId == _this.partyId)&&const DeepCollectionEquality().equals(other.presences, _this.presences));
}


@override
int get hashCode {
  final _this = this as PartyJoinRequest;
  return Object.hash(runtimeType,_this.partyId,const DeepCollectionEquality().hash(_this.presences));
}

@override
String toString() {
  final _this = this as PartyJoinRequest;
  return 'PartyJoinRequest(partyId: ${_this.partyId}, presences: ${_this.presences})';
}


}

/// @nodoc
abstract mixin class $PartyJoinRequestCopyWith<$Res>  {
  factory $PartyJoinRequestCopyWith(PartyJoinRequest value, $Res Function(PartyJoinRequest) _then) = _$PartyJoinRequestCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'party_id') String partyId,@JsonKey(name: 'presences') List<UserPresence> presences
});




}
/// @nodoc
class _$PartyJoinRequestCopyWithImpl<$Res>
    implements $PartyJoinRequestCopyWith<$Res> {
  _$PartyJoinRequestCopyWithImpl(this._self, this._then);

  final PartyJoinRequest _self;
  final $Res Function(PartyJoinRequest) _then;

/// Create a copy of PartyJoinRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? partyId = null,Object? presences = null,}) {
  return _then(PartyJoinRequest(
partyId: null == partyId ? _self.partyId : partyId // ignore: cast_nullable_to_non_nullable
as String,presences: null == presences ? _self.presences : presences // ignore: cast_nullable_to_non_nullable
as List<UserPresence>,
  ));
}

}


/// Adds pattern-matching-related methods to [PartyJoinRequest].
extension PartyJoinRequestPatterns on PartyJoinRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PartyJoinRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PartyJoinRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PartyJoinRequest value)  $default,){
final _that = this;
switch (_that) {
case _PartyJoinRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PartyJoinRequest value)?  $default,){
final _that = this;
switch (_that) {
case _PartyJoinRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'party_id')  String partyId, @JsonKey(name: 'presences')  List<UserPresence> presences)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PartyJoinRequest() when $default != null:
return $default(_that.partyId,_that.presences);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'party_id')  String partyId, @JsonKey(name: 'presences')  List<UserPresence> presences)  $default,) {final _that = this;
switch (_that) {
case _PartyJoinRequest():
return $default(_that.partyId,_that.presences);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'party_id')  String partyId, @JsonKey(name: 'presences')  List<UserPresence> presences)?  $default,) {final _that = this;
switch (_that) {
case _PartyJoinRequest() when $default != null:
return $default(_that.partyId,_that.presences);case _:
  return null;

}
}

}

/// @nodoc


class _PartyJoinRequest extends PartyJoinRequest {
  const _PartyJoinRequest({@JsonKey(name: 'party_id') required this.partyId, @JsonKey(name: 'presences') required  List<UserPresence> presences}): _presences = presences,super._();
  

/// The ID of the party these presences are attempting to join.
@override@JsonKey(name: 'party_id') final  String partyId;
/// Presences attempting to join the party.
 final  List<UserPresence> _presences;
/// Presences attempting to join the party.
@override@JsonKey(name: 'presences') List<UserPresence> get presences {
  if (_presences is EqualUnmodifiableListView) return _presences;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_presences);
}


/// Create a copy of PartyJoinRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PartyJoinRequestCopyWith<_PartyJoinRequest> get copyWith => __$PartyJoinRequestCopyWithImpl<_PartyJoinRequest>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PartyJoinRequest&&(identical(other.partyId, partyId) || other.partyId == partyId)&&const DeepCollectionEquality().equals(other.presences, _presences));
}


@override
int get hashCode {
    return Object.hash(runtimeType,partyId,const DeepCollectionEquality().hash(_presences));
}

@override
String toString() {
    return 'PartyJoinRequest(partyId: $partyId, presences: $presences)';
}


}

/// @nodoc
abstract mixin class _$PartyJoinRequestCopyWith<$Res> implements $PartyJoinRequestCopyWith<$Res> {
  factory _$PartyJoinRequestCopyWith(_PartyJoinRequest value, $Res Function(_PartyJoinRequest) _then) = __$PartyJoinRequestCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'party_id') String partyId,@JsonKey(name: 'presences') List<UserPresence> presences
});




}
/// @nodoc
class __$PartyJoinRequestCopyWithImpl<$Res>
    implements _$PartyJoinRequestCopyWith<$Res> {
  __$PartyJoinRequestCopyWithImpl(this._self, this._then);

  final _PartyJoinRequest _self;
  final $Res Function(_PartyJoinRequest) _then;

/// Create a copy of PartyJoinRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? partyId = null,Object? presences = null,}) {
  return _then(_PartyJoinRequest(
partyId: null == partyId ? _self.partyId : partyId // ignore: cast_nullable_to_non_nullable
as String,presences: null == presences ? _self._presences : presences // ignore: cast_nullable_to_non_nullable
as List<UserPresence>,
  ));
}


}


/// @nodoc
mixin _$PartyList {

/// The parties matching the list request.
@JsonKey(name: 'parties') List<PartyListItem> get parties;/// A cursor for the next page of results, if any.
@JsonKey(name: 'cursor') String? get cursor;
/// Create a copy of PartyList
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PartyListCopyWith<PartyList> get copyWith => _$PartyListCopyWithImpl<PartyList>(this as PartyList, _$identity);

  /// Serializes this PartyList to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PartyList;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PartyList&&const DeepCollectionEquality().equals(other.parties, _this.parties)&&(identical(other.cursor, _this.cursor) || other.cursor == _this.cursor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PartyList;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.parties),_this.cursor);
}

@override
String toString() {
  final _this = this as PartyList;
  return 'PartyList(parties: ${_this.parties}, cursor: ${_this.cursor})';
}


}

/// @nodoc
abstract mixin class $PartyListCopyWith<$Res>  {
  factory $PartyListCopyWith(PartyList value, $Res Function(PartyList) _then) = _$PartyListCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'parties') List<PartyListItem> parties,@JsonKey(name: 'cursor') String? cursor
});




}
/// @nodoc
class _$PartyListCopyWithImpl<$Res>
    implements $PartyListCopyWith<$Res> {
  _$PartyListCopyWithImpl(this._self, this._then);

  final PartyList _self;
  final $Res Function(PartyList) _then;

/// Create a copy of PartyList
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? parties = null,Object? cursor = freezed,}) {
  return _then(PartyList(
parties: null == parties ? _self.parties : parties // ignore: cast_nullable_to_non_nullable
as List<PartyListItem>,cursor: freezed == cursor ? _self.cursor : cursor // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PartyList].
extension PartyListPatterns on PartyList {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PartyList value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PartyList() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PartyList value)  $default,){
final _that = this;
switch (_that) {
case _PartyList():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PartyList value)?  $default,){
final _that = this;
switch (_that) {
case _PartyList() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'parties')  List<PartyListItem> parties, @JsonKey(name: 'cursor')  String? cursor)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PartyList() when $default != null:
return $default(_that.parties,_that.cursor);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'parties')  List<PartyListItem> parties, @JsonKey(name: 'cursor')  String? cursor)  $default,) {final _that = this;
switch (_that) {
case _PartyList():
return $default(_that.parties,_that.cursor);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'parties')  List<PartyListItem> parties, @JsonKey(name: 'cursor')  String? cursor)?  $default,) {final _that = this;
switch (_that) {
case _PartyList() when $default != null:
return $default(_that.parties,_that.cursor);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PartyList extends PartyList {
  const _PartyList({@JsonKey(name: 'parties')  List<PartyListItem> parties = const <PartyListItem>[], @JsonKey(name: 'cursor') this.cursor}): _parties = parties,super._();
  factory _PartyList.fromJson(Map<String, dynamic> json) => _$PartyListFromJson(json);

/// The parties matching the list request.
 final  List<PartyListItem> _parties;
/// The parties matching the list request.
@override@JsonKey(name: 'parties') List<PartyListItem> get parties {
  if (_parties is EqualUnmodifiableListView) return _parties;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_parties);
}

/// A cursor for the next page of results, if any.
@override@JsonKey(name: 'cursor') final  String? cursor;

/// Create a copy of PartyList
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PartyListCopyWith<_PartyList> get copyWith => __$PartyListCopyWithImpl<_PartyList>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PartyListToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PartyList&&const DeepCollectionEquality().equals(other.parties, _parties)&&(identical(other.cursor, cursor) || other.cursor == cursor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_parties),cursor);
}

@override
String toString() {
    return 'PartyList(parties: $parties, cursor: $cursor)';
}


}

/// @nodoc
abstract mixin class _$PartyListCopyWith<$Res> implements $PartyListCopyWith<$Res> {
  factory _$PartyListCopyWith(_PartyList value, $Res Function(_PartyList) _then) = __$PartyListCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'parties') List<PartyListItem> parties,@JsonKey(name: 'cursor') String? cursor
});




}
/// @nodoc
class __$PartyListCopyWithImpl<$Res>
    implements _$PartyListCopyWith<$Res> {
  __$PartyListCopyWithImpl(this._self, this._then);

  final _PartyList _self;
  final $Res Function(_PartyList) _then;

/// Create a copy of PartyList
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? parties = null,Object? cursor = freezed,}) {
  return _then(_PartyList(
parties: null == parties ? _self._parties : parties // ignore: cast_nullable_to_non_nullable
as List<PartyListItem>,cursor: freezed == cursor ? _self.cursor : cursor // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$PartyListItem {

/// The unique party identifier.
@JsonKey(name: 'party_id') String get partyId;/// Whether the party is open to join without an approval.
@JsonKey(name: 'open') bool get open;/// Whether the party is hidden from listings.
@JsonKey(name: 'hidden') bool get hidden;/// The maximum number of party members.
@JsonKey(name: 'max_size') int get maxSize;/// The party label, if any.
@JsonKey(name: 'label') String? get label;
/// Create a copy of PartyListItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PartyListItemCopyWith<PartyListItem> get copyWith => _$PartyListItemCopyWithImpl<PartyListItem>(this as PartyListItem, _$identity);

  /// Serializes this PartyListItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PartyListItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PartyListItem&&(identical(other.partyId, _this.partyId) || other.partyId == _this.partyId)&&(identical(other.open, _this.open) || other.open == _this.open)&&(identical(other.hidden, _this.hidden) || other.hidden == _this.hidden)&&(identical(other.maxSize, _this.maxSize) || other.maxSize == _this.maxSize)&&(identical(other.label, _this.label) || other.label == _this.label));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PartyListItem;
  return Object.hash(runtimeType,_this.partyId,_this.open,_this.hidden,_this.maxSize,_this.label);
}

@override
String toString() {
  final _this = this as PartyListItem;
  return 'PartyListItem(partyId: ${_this.partyId}, open: ${_this.open}, hidden: ${_this.hidden}, maxSize: ${_this.maxSize}, label: ${_this.label})';
}


}

/// @nodoc
abstract mixin class $PartyListItemCopyWith<$Res>  {
  factory $PartyListItemCopyWith(PartyListItem value, $Res Function(PartyListItem) _then) = _$PartyListItemCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'party_id') String partyId,@JsonKey(name: 'open') bool open,@JsonKey(name: 'hidden') bool hidden,@JsonKey(name: 'max_size') int maxSize,@JsonKey(name: 'label') String? label
});




}
/// @nodoc
class _$PartyListItemCopyWithImpl<$Res>
    implements $PartyListItemCopyWith<$Res> {
  _$PartyListItemCopyWithImpl(this._self, this._then);

  final PartyListItem _self;
  final $Res Function(PartyListItem) _then;

/// Create a copy of PartyListItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? partyId = null,Object? open = null,Object? hidden = null,Object? maxSize = null,Object? label = freezed,}) {
  return _then(PartyListItem(
partyId: null == partyId ? _self.partyId : partyId // ignore: cast_nullable_to_non_nullable
as String,open: null == open ? _self.open : open // ignore: cast_nullable_to_non_nullable
as bool,hidden: null == hidden ? _self.hidden : hidden // ignore: cast_nullable_to_non_nullable
as bool,maxSize: null == maxSize ? _self.maxSize : maxSize // ignore: cast_nullable_to_non_nullable
as int,label: freezed == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PartyListItem].
extension PartyListItemPatterns on PartyListItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PartyListItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PartyListItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PartyListItem value)  $default,){
final _that = this;
switch (_that) {
case _PartyListItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PartyListItem value)?  $default,){
final _that = this;
switch (_that) {
case _PartyListItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'party_id')  String partyId, @JsonKey(name: 'open')  bool open, @JsonKey(name: 'hidden')  bool hidden, @JsonKey(name: 'max_size')  int maxSize, @JsonKey(name: 'label')  String? label)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PartyListItem() when $default != null:
return $default(_that.partyId,_that.open,_that.hidden,_that.maxSize,_that.label);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'party_id')  String partyId, @JsonKey(name: 'open')  bool open, @JsonKey(name: 'hidden')  bool hidden, @JsonKey(name: 'max_size')  int maxSize, @JsonKey(name: 'label')  String? label)  $default,) {final _that = this;
switch (_that) {
case _PartyListItem():
return $default(_that.partyId,_that.open,_that.hidden,_that.maxSize,_that.label);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'party_id')  String partyId, @JsonKey(name: 'open')  bool open, @JsonKey(name: 'hidden')  bool hidden, @JsonKey(name: 'max_size')  int maxSize, @JsonKey(name: 'label')  String? label)?  $default,) {final _that = this;
switch (_that) {
case _PartyListItem() when $default != null:
return $default(_that.partyId,_that.open,_that.hidden,_that.maxSize,_that.label);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PartyListItem extends PartyListItem {
  const _PartyListItem({@JsonKey(name: 'party_id') required this.partyId, @JsonKey(name: 'open') this.open = false, @JsonKey(name: 'hidden') this.hidden = false, @JsonKey(name: 'max_size') this.maxSize = 0, @JsonKey(name: 'label') this.label}): super._();
  factory _PartyListItem.fromJson(Map<String, dynamic> json) => _$PartyListItemFromJson(json);

/// The unique party identifier.
@override@JsonKey(name: 'party_id') final  String partyId;
/// Whether the party is open to join without an approval.
@override@JsonKey(name: 'open') final  bool open;
/// Whether the party is hidden from listings.
@override@JsonKey(name: 'hidden') final  bool hidden;
/// The maximum number of party members.
@override@JsonKey(name: 'max_size') final  int maxSize;
/// The party label, if any.
@override@JsonKey(name: 'label') final  String? label;

/// Create a copy of PartyListItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PartyListItemCopyWith<_PartyListItem> get copyWith => __$PartyListItemCopyWithImpl<_PartyListItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PartyListItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PartyListItem&&(identical(other.partyId, partyId) || other.partyId == partyId)&&(identical(other.open, open) || other.open == open)&&(identical(other.hidden, hidden) || other.hidden == hidden)&&(identical(other.maxSize, maxSize) || other.maxSize == maxSize)&&(identical(other.label, label) || other.label == label));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,partyId,open,hidden,maxSize,label);
}

@override
String toString() {
    return 'PartyListItem(partyId: $partyId, open: $open, hidden: $hidden, maxSize: $maxSize, label: $label)';
}


}

/// @nodoc
abstract mixin class _$PartyListItemCopyWith<$Res> implements $PartyListItemCopyWith<$Res> {
  factory _$PartyListItemCopyWith(_PartyListItem value, $Res Function(_PartyListItem) _then) = __$PartyListItemCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'party_id') String partyId,@JsonKey(name: 'open') bool open,@JsonKey(name: 'hidden') bool hidden,@JsonKey(name: 'max_size') int maxSize,@JsonKey(name: 'label') String? label
});




}
/// @nodoc
class __$PartyListItemCopyWithImpl<$Res>
    implements _$PartyListItemCopyWith<$Res> {
  __$PartyListItemCopyWithImpl(this._self, this._then);

  final _PartyListItem _self;
  final $Res Function(_PartyListItem) _then;

/// Create a copy of PartyListItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? partyId = null,Object? open = null,Object? hidden = null,Object? maxSize = null,Object? label = freezed,}) {
  return _then(_PartyListItem(
partyId: null == partyId ? _self.partyId : partyId // ignore: cast_nullable_to_non_nullable
as String,open: null == open ? _self.open : open // ignore: cast_nullable_to_non_nullable
as bool,hidden: null == hidden ? _self.hidden : hidden // ignore: cast_nullable_to_non_nullable
as bool,maxSize: null == maxSize ? _self.maxSize : maxSize // ignore: cast_nullable_to_non_nullable
as int,label: freezed == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
