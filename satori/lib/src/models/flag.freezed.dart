// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'flag.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FlagList {

 List<Flag> get flags;
/// Create a copy of FlagList
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FlagListCopyWith<FlagList> get copyWith => _$FlagListCopyWithImpl<FlagList>(this as FlagList, _$identity);

  /// Serializes this FlagList to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FlagList;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FlagList&&const DeepCollectionEquality().equals(other.flags, _this.flags));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FlagList;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.flags));
}

@override
String toString() {
  final _this = this as FlagList;
  return 'FlagList(flags: ${_this.flags})';
}


}

/// @nodoc
abstract mixin class $FlagListCopyWith<$Res>  {
  factory $FlagListCopyWith(FlagList value, $Res Function(FlagList) _then) = _$FlagListCopyWithImpl;
@useResult
$Res call({
 List<Flag> flags
});




}
/// @nodoc
class _$FlagListCopyWithImpl<$Res>
    implements $FlagListCopyWith<$Res> {
  _$FlagListCopyWithImpl(this._self, this._then);

  final FlagList _self;
  final $Res Function(FlagList) _then;

/// Create a copy of FlagList
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? flags = null,}) {
  return _then(FlagList(
flags: null == flags ? _self.flags : flags // ignore: cast_nullable_to_non_nullable
as List<Flag>,
  ));
}

}


/// Adds pattern-matching-related methods to [FlagList].
extension FlagListPatterns on FlagList {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FlagList value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FlagList() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FlagList value)  $default,){
final _that = this;
switch (_that) {
case _FlagList():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FlagList value)?  $default,){
final _that = this;
switch (_that) {
case _FlagList() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Flag> flags)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FlagList() when $default != null:
return $default(_that.flags);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Flag> flags)  $default,) {final _that = this;
switch (_that) {
case _FlagList():
return $default(_that.flags);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Flag> flags)?  $default,) {final _that = this;
switch (_that) {
case _FlagList() when $default != null:
return $default(_that.flags);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FlagList extends FlagList {
  const _FlagList({required  List<Flag> flags}): _flags = flags,super._();
  factory _FlagList.fromJson(Map<String, dynamic> json) => _$FlagListFromJson(json);

 final  List<Flag> _flags;
@override List<Flag> get flags {
  if (_flags is EqualUnmodifiableListView) return _flags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_flags);
}


/// Create a copy of FlagList
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FlagListCopyWith<_FlagList> get copyWith => __$FlagListCopyWithImpl<_FlagList>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FlagListToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FlagList&&const DeepCollectionEquality().equals(other.flags, _flags));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_flags));
}

@override
String toString() {
    return 'FlagList(flags: $flags)';
}


}

/// @nodoc
abstract mixin class _$FlagListCopyWith<$Res> implements $FlagListCopyWith<$Res> {
  factory _$FlagListCopyWith(_FlagList value, $Res Function(_FlagList) _then) = __$FlagListCopyWithImpl;
@override @useResult
$Res call({
 List<Flag> flags
});




}
/// @nodoc
class __$FlagListCopyWithImpl<$Res>
    implements _$FlagListCopyWith<$Res> {
  __$FlagListCopyWithImpl(this._self, this._then);

  final _FlagList _self;
  final $Res Function(_FlagList) _then;

/// Create a copy of FlagList
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? flags = null,}) {
  return _then(_FlagList(
flags: null == flags ? _self._flags : flags // ignore: cast_nullable_to_non_nullable
as List<Flag>,
  ));
}


}


/// @nodoc
mixin _$Flag {

/// Flag name
 String? get name;/// Value associated with this Flag.
 String? get value;/// Whether the value for this flag has conditionally changed from the default state.
 bool? get conditionChanged;
/// Create a copy of Flag
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FlagCopyWith<Flag> get copyWith => _$FlagCopyWithImpl<Flag>(this as Flag, _$identity);

  /// Serializes this Flag to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Flag;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Flag&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.value, _this.value) || other.value == _this.value)&&(identical(other.conditionChanged, _this.conditionChanged) || other.conditionChanged == _this.conditionChanged));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Flag;
  return Object.hash(runtimeType,_this.name,_this.value,_this.conditionChanged);
}

@override
String toString() {
  final _this = this as Flag;
  return 'Flag(name: ${_this.name}, value: ${_this.value}, conditionChanged: ${_this.conditionChanged})';
}


}

/// @nodoc
abstract mixin class $FlagCopyWith<$Res>  {
  factory $FlagCopyWith(Flag value, $Res Function(Flag) _then) = _$FlagCopyWithImpl;
@useResult
$Res call({
 String? name, String? value, bool? conditionChanged
});




}
/// @nodoc
class _$FlagCopyWithImpl<$Res>
    implements $FlagCopyWith<$Res> {
  _$FlagCopyWithImpl(this._self, this._then);

  final Flag _self;
  final $Res Function(Flag) _then;

/// Create a copy of Flag
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = freezed,Object? value = freezed,Object? conditionChanged = freezed,}) {
  return _then(Flag(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,value: freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String?,conditionChanged: freezed == conditionChanged ? _self.conditionChanged : conditionChanged // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [Flag].
extension FlagPatterns on Flag {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Flag value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Flag() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Flag value)  $default,){
final _that = this;
switch (_that) {
case _Flag():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Flag value)?  $default,){
final _that = this;
switch (_that) {
case _Flag() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? name,  String? value,  bool? conditionChanged)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Flag() when $default != null:
return $default(_that.name,_that.value,_that.conditionChanged);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? name,  String? value,  bool? conditionChanged)  $default,) {final _that = this;
switch (_that) {
case _Flag():
return $default(_that.name,_that.value,_that.conditionChanged);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? name,  String? value,  bool? conditionChanged)?  $default,) {final _that = this;
switch (_that) {
case _Flag() when $default != null:
return $default(_that.name,_that.value,_that.conditionChanged);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Flag extends Flag {
  const _Flag({this.name, this.value, this.conditionChanged}): super._();
  factory _Flag.fromJson(Map<String, dynamic> json) => _$FlagFromJson(json);

/// Flag name
@override final  String? name;
/// Value associated with this Flag.
@override final  String? value;
/// Whether the value for this flag has conditionally changed from the default state.
@override final  bool? conditionChanged;

/// Create a copy of Flag
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FlagCopyWith<_Flag> get copyWith => __$FlagCopyWithImpl<_Flag>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FlagToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Flag&&(identical(other.name, name) || other.name == name)&&(identical(other.value, value) || other.value == value)&&(identical(other.conditionChanged, conditionChanged) || other.conditionChanged == conditionChanged));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,value,conditionChanged);
}

@override
String toString() {
    return 'Flag(name: $name, value: $value, conditionChanged: $conditionChanged)';
}


}

/// @nodoc
abstract mixin class _$FlagCopyWith<$Res> implements $FlagCopyWith<$Res> {
  factory _$FlagCopyWith(_Flag value, $Res Function(_Flag) _then) = __$FlagCopyWithImpl;
@override @useResult
$Res call({
 String? name, String? value, bool? conditionChanged
});




}
/// @nodoc
class __$FlagCopyWithImpl<$Res>
    implements _$FlagCopyWith<$Res> {
  __$FlagCopyWithImpl(this._self, this._then);

  final _Flag _self;
  final $Res Function(_Flag) _then;

/// Create a copy of Flag
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = freezed,Object? value = freezed,Object? conditionChanged = freezed,}) {
  return _then(_Flag(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,value: freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String?,conditionChanged: freezed == conditionChanged ? _self.conditionChanged : conditionChanged // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}


/// @nodoc
mixin _$FlagOverrideList {

 List<FlagOverride> get flags;
/// Create a copy of FlagOverrideList
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FlagOverrideListCopyWith<FlagOverrideList> get copyWith => _$FlagOverrideListCopyWithImpl<FlagOverrideList>(this as FlagOverrideList, _$identity);

  /// Serializes this FlagOverrideList to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FlagOverrideList;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FlagOverrideList&&const DeepCollectionEquality().equals(other.flags, _this.flags));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FlagOverrideList;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.flags));
}

@override
String toString() {
  final _this = this as FlagOverrideList;
  return 'FlagOverrideList(flags: ${_this.flags})';
}


}

/// @nodoc
abstract mixin class $FlagOverrideListCopyWith<$Res>  {
  factory $FlagOverrideListCopyWith(FlagOverrideList value, $Res Function(FlagOverrideList) _then) = _$FlagOverrideListCopyWithImpl;
@useResult
$Res call({
 List<FlagOverride> flags
});




}
/// @nodoc
class _$FlagOverrideListCopyWithImpl<$Res>
    implements $FlagOverrideListCopyWith<$Res> {
  _$FlagOverrideListCopyWithImpl(this._self, this._then);

  final FlagOverrideList _self;
  final $Res Function(FlagOverrideList) _then;

/// Create a copy of FlagOverrideList
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? flags = null,}) {
  return _then(FlagOverrideList(
flags: null == flags ? _self.flags : flags // ignore: cast_nullable_to_non_nullable
as List<FlagOverride>,
  ));
}

}


/// Adds pattern-matching-related methods to [FlagOverrideList].
extension FlagOverrideListPatterns on FlagOverrideList {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FlagOverrideList value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FlagOverrideList() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FlagOverrideList value)  $default,){
final _that = this;
switch (_that) {
case _FlagOverrideList():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FlagOverrideList value)?  $default,){
final _that = this;
switch (_that) {
case _FlagOverrideList() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<FlagOverride> flags)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FlagOverrideList() when $default != null:
return $default(_that.flags);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<FlagOverride> flags)  $default,) {final _that = this;
switch (_that) {
case _FlagOverrideList():
return $default(_that.flags);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<FlagOverride> flags)?  $default,) {final _that = this;
switch (_that) {
case _FlagOverrideList() when $default != null:
return $default(_that.flags);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FlagOverrideList extends FlagOverrideList {
  const _FlagOverrideList({required  List<FlagOverride> flags}): _flags = flags,super._();
  factory _FlagOverrideList.fromJson(Map<String, dynamic> json) => _$FlagOverrideListFromJson(json);

 final  List<FlagOverride> _flags;
@override List<FlagOverride> get flags {
  if (_flags is EqualUnmodifiableListView) return _flags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_flags);
}


/// Create a copy of FlagOverrideList
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FlagOverrideListCopyWith<_FlagOverrideList> get copyWith => __$FlagOverrideListCopyWithImpl<_FlagOverrideList>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FlagOverrideListToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FlagOverrideList&&const DeepCollectionEquality().equals(other.flags, _flags));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_flags));
}

@override
String toString() {
    return 'FlagOverrideList(flags: $flags)';
}


}

/// @nodoc
abstract mixin class _$FlagOverrideListCopyWith<$Res> implements $FlagOverrideListCopyWith<$Res> {
  factory _$FlagOverrideListCopyWith(_FlagOverrideList value, $Res Function(_FlagOverrideList) _then) = __$FlagOverrideListCopyWithImpl;
@override @useResult
$Res call({
 List<FlagOverride> flags
});




}
/// @nodoc
class __$FlagOverrideListCopyWithImpl<$Res>
    implements _$FlagOverrideListCopyWith<$Res> {
  __$FlagOverrideListCopyWithImpl(this._self, this._then);

  final _FlagOverrideList _self;
  final $Res Function(_FlagOverrideList) _then;

/// Create a copy of FlagOverrideList
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? flags = null,}) {
  return _then(_FlagOverrideList(
flags: null == flags ? _self._flags : flags // ignore: cast_nullable_to_non_nullable
as List<FlagOverride>,
  ));
}


}


/// @nodoc
mixin _$FlagOverride {

 String get flagName; List<FlagOverrideValue> get overrides; List<String> get labels;
/// Create a copy of FlagOverride
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FlagOverrideCopyWith<FlagOverride> get copyWith => _$FlagOverrideCopyWithImpl<FlagOverride>(this as FlagOverride, _$identity);

  /// Serializes this FlagOverride to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FlagOverride;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FlagOverride&&(identical(other.flagName, _this.flagName) || other.flagName == _this.flagName)&&const DeepCollectionEquality().equals(other.overrides, _this.overrides)&&const DeepCollectionEquality().equals(other.labels, _this.labels));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FlagOverride;
  return Object.hash(runtimeType,_this.flagName,const DeepCollectionEquality().hash(_this.overrides),const DeepCollectionEquality().hash(_this.labels));
}

@override
String toString() {
  final _this = this as FlagOverride;
  return 'FlagOverride(flagName: ${_this.flagName}, overrides: ${_this.overrides}, labels: ${_this.labels})';
}


}

/// @nodoc
abstract mixin class $FlagOverrideCopyWith<$Res>  {
  factory $FlagOverrideCopyWith(FlagOverride value, $Res Function(FlagOverride) _then) = _$FlagOverrideCopyWithImpl;
@useResult
$Res call({
 String flagName, List<FlagOverrideValue> overrides, List<String> labels
});




}
/// @nodoc
class _$FlagOverrideCopyWithImpl<$Res>
    implements $FlagOverrideCopyWith<$Res> {
  _$FlagOverrideCopyWithImpl(this._self, this._then);

  final FlagOverride _self;
  final $Res Function(FlagOverride) _then;

/// Create a copy of FlagOverride
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? flagName = null,Object? overrides = null,Object? labels = null,}) {
  return _then(FlagOverride(
flagName: null == flagName ? _self.flagName : flagName // ignore: cast_nullable_to_non_nullable
as String,overrides: null == overrides ? _self.overrides : overrides // ignore: cast_nullable_to_non_nullable
as List<FlagOverrideValue>,labels: null == labels ? _self.labels : labels // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [FlagOverride].
extension FlagOverridePatterns on FlagOverride {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FlagOverride value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FlagOverride() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FlagOverride value)  $default,){
final _that = this;
switch (_that) {
case _FlagOverride():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FlagOverride value)?  $default,){
final _that = this;
switch (_that) {
case _FlagOverride() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String flagName,  List<FlagOverrideValue> overrides,  List<String> labels)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FlagOverride() when $default != null:
return $default(_that.flagName,_that.overrides,_that.labels);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String flagName,  List<FlagOverrideValue> overrides,  List<String> labels)  $default,) {final _that = this;
switch (_that) {
case _FlagOverride():
return $default(_that.flagName,_that.overrides,_that.labels);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String flagName,  List<FlagOverrideValue> overrides,  List<String> labels)?  $default,) {final _that = this;
switch (_that) {
case _FlagOverride() when $default != null:
return $default(_that.flagName,_that.overrides,_that.labels);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FlagOverride extends FlagOverride {
  const _FlagOverride({required this.flagName, required  List<FlagOverrideValue> overrides, required  List<String> labels}): _overrides = overrides,_labels = labels,super._();
  factory _FlagOverride.fromJson(Map<String, dynamic> json) => _$FlagOverrideFromJson(json);

@override final  String flagName;
 final  List<FlagOverrideValue> _overrides;
@override List<FlagOverrideValue> get overrides {
  if (_overrides is EqualUnmodifiableListView) return _overrides;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_overrides);
}

 final  List<String> _labels;
@override List<String> get labels {
  if (_labels is EqualUnmodifiableListView) return _labels;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_labels);
}


/// Create a copy of FlagOverride
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FlagOverrideCopyWith<_FlagOverride> get copyWith => __$FlagOverrideCopyWithImpl<_FlagOverride>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FlagOverrideToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FlagOverride&&(identical(other.flagName, flagName) || other.flagName == flagName)&&const DeepCollectionEquality().equals(other.overrides, _overrides)&&const DeepCollectionEquality().equals(other.labels, _labels));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,flagName,const DeepCollectionEquality().hash(_overrides),const DeepCollectionEquality().hash(_labels));
}

@override
String toString() {
    return 'FlagOverride(flagName: $flagName, overrides: $overrides, labels: $labels)';
}


}

/// @nodoc
abstract mixin class _$FlagOverrideCopyWith<$Res> implements $FlagOverrideCopyWith<$Res> {
  factory _$FlagOverrideCopyWith(_FlagOverride value, $Res Function(_FlagOverride) _then) = __$FlagOverrideCopyWithImpl;
@override @useResult
$Res call({
 String flagName, List<FlagOverrideValue> overrides, List<String> labels
});




}
/// @nodoc
class __$FlagOverrideCopyWithImpl<$Res>
    implements _$FlagOverrideCopyWith<$Res> {
  __$FlagOverrideCopyWithImpl(this._self, this._then);

  final _FlagOverride _self;
  final $Res Function(_FlagOverride) _then;

/// Create a copy of FlagOverride
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? flagName = null,Object? overrides = null,Object? labels = null,}) {
  return _then(_FlagOverride(
flagName: null == flagName ? _self.flagName : flagName // ignore: cast_nullable_to_non_nullable
as String,overrides: null == overrides ? _self._overrides : overrides // ignore: cast_nullable_to_non_nullable
as List<FlagOverrideValue>,labels: null == labels ? _self._labels : labels // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$FlagOverrideValue {

 FlagOverrideType get type; String get name; String get variantName; String get value; DateTime? get createTime;
/// Create a copy of FlagOverrideValue
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FlagOverrideValueCopyWith<FlagOverrideValue> get copyWith => _$FlagOverrideValueCopyWithImpl<FlagOverrideValue>(this as FlagOverrideValue, _$identity);

  /// Serializes this FlagOverrideValue to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FlagOverrideValue;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FlagOverrideValue&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.variantName, _this.variantName) || other.variantName == _this.variantName)&&(identical(other.value, _this.value) || other.value == _this.value)&&(identical(other.createTime, _this.createTime) || other.createTime == _this.createTime));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FlagOverrideValue;
  return Object.hash(runtimeType,_this.type,_this.name,_this.variantName,_this.value,_this.createTime);
}

@override
String toString() {
  final _this = this as FlagOverrideValue;
  return 'FlagOverrideValue(type: ${_this.type}, name: ${_this.name}, variantName: ${_this.variantName}, value: ${_this.value}, createTime: ${_this.createTime})';
}


}

/// @nodoc
abstract mixin class $FlagOverrideValueCopyWith<$Res>  {
  factory $FlagOverrideValueCopyWith(FlagOverrideValue value, $Res Function(FlagOverrideValue) _then) = _$FlagOverrideValueCopyWithImpl;
@useResult
$Res call({
 FlagOverrideType type, String name, String variantName, String value, DateTime? createTime
});




}
/// @nodoc
class _$FlagOverrideValueCopyWithImpl<$Res>
    implements $FlagOverrideValueCopyWith<$Res> {
  _$FlagOverrideValueCopyWithImpl(this._self, this._then);

  final FlagOverrideValue _self;
  final $Res Function(FlagOverrideValue) _then;

/// Create a copy of FlagOverrideValue
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? name = null,Object? variantName = null,Object? value = null,Object? createTime = freezed,}) {
  return _then(FlagOverrideValue(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as FlagOverrideType,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,variantName: null == variantName ? _self.variantName : variantName // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,createTime: freezed == createTime ? _self.createTime : createTime // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [FlagOverrideValue].
extension FlagOverrideValuePatterns on FlagOverrideValue {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FlagOverrideValue value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FlagOverrideValue() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FlagOverrideValue value)  $default,){
final _that = this;
switch (_that) {
case _FlagOverrideValue():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FlagOverrideValue value)?  $default,){
final _that = this;
switch (_that) {
case _FlagOverrideValue() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( FlagOverrideType type,  String name,  String variantName,  String value,  DateTime? createTime)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FlagOverrideValue() when $default != null:
return $default(_that.type,_that.name,_that.variantName,_that.value,_that.createTime);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( FlagOverrideType type,  String name,  String variantName,  String value,  DateTime? createTime)  $default,) {final _that = this;
switch (_that) {
case _FlagOverrideValue():
return $default(_that.type,_that.name,_that.variantName,_that.value,_that.createTime);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( FlagOverrideType type,  String name,  String variantName,  String value,  DateTime? createTime)?  $default,) {final _that = this;
switch (_that) {
case _FlagOverrideValue() when $default != null:
return $default(_that.type,_that.name,_that.variantName,_that.value,_that.createTime);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FlagOverrideValue extends FlagOverrideValue {
  const _FlagOverrideValue({required this.type, required this.name, required this.variantName, required this.value, this.createTime}): super._();
  factory _FlagOverrideValue.fromJson(Map<String, dynamic> json) => _$FlagOverrideValueFromJson(json);

@override final  FlagOverrideType type;
@override final  String name;
@override final  String variantName;
@override final  String value;
@override final  DateTime? createTime;

/// Create a copy of FlagOverrideValue
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FlagOverrideValueCopyWith<_FlagOverrideValue> get copyWith => __$FlagOverrideValueCopyWithImpl<_FlagOverrideValue>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FlagOverrideValueToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FlagOverrideValue&&(identical(other.type, type) || other.type == type)&&(identical(other.name, name) || other.name == name)&&(identical(other.variantName, variantName) || other.variantName == variantName)&&(identical(other.value, value) || other.value == value)&&(identical(other.createTime, createTime) || other.createTime == createTime));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,type,name,variantName,value,createTime);
}

@override
String toString() {
    return 'FlagOverrideValue(type: $type, name: $name, variantName: $variantName, value: $value, createTime: $createTime)';
}


}

/// @nodoc
abstract mixin class _$FlagOverrideValueCopyWith<$Res> implements $FlagOverrideValueCopyWith<$Res> {
  factory _$FlagOverrideValueCopyWith(_FlagOverrideValue value, $Res Function(_FlagOverrideValue) _then) = __$FlagOverrideValueCopyWithImpl;
@override @useResult
$Res call({
 FlagOverrideType type, String name, String variantName, String value, DateTime? createTime
});




}
/// @nodoc
class __$FlagOverrideValueCopyWithImpl<$Res>
    implements _$FlagOverrideValueCopyWith<$Res> {
  __$FlagOverrideValueCopyWithImpl(this._self, this._then);

  final _FlagOverrideValue _self;
  final $Res Function(_FlagOverrideValue) _then;

/// Create a copy of FlagOverrideValue
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? name = null,Object? variantName = null,Object? value = null,Object? createTime = freezed,}) {
  return _then(_FlagOverrideValue(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as FlagOverrideType,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,variantName: null == variantName ? _self.variantName : variantName // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,createTime: freezed == createTime ? _self.createTime : createTime // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
