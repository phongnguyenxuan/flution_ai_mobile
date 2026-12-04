// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'home_profile.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HomeProfile {

/// Tên dùng để chào, giống `displayNameOrNull` bên web: không dùng email
 String? get name; double? get targetBand;
/// Create a copy of HomeProfile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeProfileCopyWith<HomeProfile> get copyWith => _$HomeProfileCopyWithImpl<HomeProfile>(this as HomeProfile, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeProfile&&(identical(other.name, name) || other.name == name)&&(identical(other.targetBand, targetBand) || other.targetBand == targetBand));
}


@override
int get hashCode => Object.hash(runtimeType,name,targetBand);

@override
String toString() {
  return 'HomeProfile(name: $name, targetBand: $targetBand)';
}


}

/// @nodoc
abstract mixin class $HomeProfileCopyWith<$Res>  {
  factory $HomeProfileCopyWith(HomeProfile value, $Res Function(HomeProfile) _then) = _$HomeProfileCopyWithImpl;
@useResult
$Res call({
 String? name, double? targetBand
});




}
/// @nodoc
class _$HomeProfileCopyWithImpl<$Res>
    implements $HomeProfileCopyWith<$Res> {
  _$HomeProfileCopyWithImpl(this._self, this._then);

  final HomeProfile _self;
  final $Res Function(HomeProfile) _then;

/// Create a copy of HomeProfile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = freezed,Object? targetBand = freezed,}) {
  return _then(_self.copyWith(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,targetBand: freezed == targetBand ? _self.targetBand : targetBand // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [HomeProfile].
extension HomeProfilePatterns on HomeProfile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HomeProfile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HomeProfile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HomeProfile value)  $default,){
final _that = this;
switch (_that) {
case _HomeProfile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HomeProfile value)?  $default,){
final _that = this;
switch (_that) {
case _HomeProfile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? name,  double? targetBand)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HomeProfile() when $default != null:
return $default(_that.name,_that.targetBand);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? name,  double? targetBand)  $default,) {final _that = this;
switch (_that) {
case _HomeProfile():
return $default(_that.name,_that.targetBand);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? name,  double? targetBand)?  $default,) {final _that = this;
switch (_that) {
case _HomeProfile() when $default != null:
return $default(_that.name,_that.targetBand);case _:
  return null;

}
}

}

/// @nodoc


class _HomeProfile implements HomeProfile {
  const _HomeProfile({this.name, this.targetBand});
  

/// Tên dùng để chào, giống `displayNameOrNull` bên web: không dùng email
@override final  String? name;
@override final  double? targetBand;

/// Create a copy of HomeProfile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HomeProfileCopyWith<_HomeProfile> get copyWith => __$HomeProfileCopyWithImpl<_HomeProfile>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HomeProfile&&(identical(other.name, name) || other.name == name)&&(identical(other.targetBand, targetBand) || other.targetBand == targetBand));
}


@override
int get hashCode => Object.hash(runtimeType,name,targetBand);

@override
String toString() {
  return 'HomeProfile(name: $name, targetBand: $targetBand)';
}


}

/// @nodoc
abstract mixin class _$HomeProfileCopyWith<$Res> implements $HomeProfileCopyWith<$Res> {
  factory _$HomeProfileCopyWith(_HomeProfile value, $Res Function(_HomeProfile) _then) = __$HomeProfileCopyWithImpl;
@override @useResult
$Res call({
 String? name, double? targetBand
});




}
/// @nodoc
class __$HomeProfileCopyWithImpl<$Res>
    implements _$HomeProfileCopyWith<$Res> {
  __$HomeProfileCopyWithImpl(this._self, this._then);

  final _HomeProfile _self;
  final $Res Function(_HomeProfile) _then;

/// Create a copy of HomeProfile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = freezed,Object? targetBand = freezed,}) {
  return _then(_HomeProfile(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,targetBand: freezed == targetBand ? _self.targetBand : targetBand // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}

// dart format on
