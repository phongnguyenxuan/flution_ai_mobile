// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'turn_cap.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TurnCap {

 int get turnsRemaining;/// Số lượt cuối bắt đầu báo sắp hết
 int get windowSize;
/// Create a copy of TurnCap
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TurnCapCopyWith<TurnCap> get copyWith => _$TurnCapCopyWithImpl<TurnCap>(this as TurnCap, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TurnCap&&(identical(other.turnsRemaining, turnsRemaining) || other.turnsRemaining == turnsRemaining)&&(identical(other.windowSize, windowSize) || other.windowSize == windowSize));
}


@override
int get hashCode => Object.hash(runtimeType,turnsRemaining,windowSize);

@override
String toString() {
  return 'TurnCap(turnsRemaining: $turnsRemaining, windowSize: $windowSize)';
}


}

/// @nodoc
abstract mixin class $TurnCapCopyWith<$Res>  {
  factory $TurnCapCopyWith(TurnCap value, $Res Function(TurnCap) _then) = _$TurnCapCopyWithImpl;
@useResult
$Res call({
 int turnsRemaining, int windowSize
});




}
/// @nodoc
class _$TurnCapCopyWithImpl<$Res>
    implements $TurnCapCopyWith<$Res> {
  _$TurnCapCopyWithImpl(this._self, this._then);

  final TurnCap _self;
  final $Res Function(TurnCap) _then;

/// Create a copy of TurnCap
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? turnsRemaining = null,Object? windowSize = null,}) {
  return _then(_self.copyWith(
turnsRemaining: null == turnsRemaining ? _self.turnsRemaining : turnsRemaining // ignore: cast_nullable_to_non_nullable
as int,windowSize: null == windowSize ? _self.windowSize : windowSize // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [TurnCap].
extension TurnCapPatterns on TurnCap {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TurnCap value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TurnCap() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TurnCap value)  $default,){
final _that = this;
switch (_that) {
case _TurnCap():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TurnCap value)?  $default,){
final _that = this;
switch (_that) {
case _TurnCap() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int turnsRemaining,  int windowSize)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TurnCap() when $default != null:
return $default(_that.turnsRemaining,_that.windowSize);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int turnsRemaining,  int windowSize)  $default,) {final _that = this;
switch (_that) {
case _TurnCap():
return $default(_that.turnsRemaining,_that.windowSize);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int turnsRemaining,  int windowSize)?  $default,) {final _that = this;
switch (_that) {
case _TurnCap() when $default != null:
return $default(_that.turnsRemaining,_that.windowSize);case _:
  return null;

}
}

}

/// @nodoc


class _TurnCap extends TurnCap {
  const _TurnCap({required this.turnsRemaining, required this.windowSize}): super._();
  

@override final  int turnsRemaining;
/// Số lượt cuối bắt đầu báo sắp hết
@override final  int windowSize;

/// Create a copy of TurnCap
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TurnCapCopyWith<_TurnCap> get copyWith => __$TurnCapCopyWithImpl<_TurnCap>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TurnCap&&(identical(other.turnsRemaining, turnsRemaining) || other.turnsRemaining == turnsRemaining)&&(identical(other.windowSize, windowSize) || other.windowSize == windowSize));
}


@override
int get hashCode => Object.hash(runtimeType,turnsRemaining,windowSize);

@override
String toString() {
  return 'TurnCap(turnsRemaining: $turnsRemaining, windowSize: $windowSize)';
}


}

/// @nodoc
abstract mixin class _$TurnCapCopyWith<$Res> implements $TurnCapCopyWith<$Res> {
  factory _$TurnCapCopyWith(_TurnCap value, $Res Function(_TurnCap) _then) = __$TurnCapCopyWithImpl;
@override @useResult
$Res call({
 int turnsRemaining, int windowSize
});




}
/// @nodoc
class __$TurnCapCopyWithImpl<$Res>
    implements _$TurnCapCopyWith<$Res> {
  __$TurnCapCopyWithImpl(this._self, this._then);

  final _TurnCap _self;
  final $Res Function(_TurnCap) _then;

/// Create a copy of TurnCap
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? turnsRemaining = null,Object? windowSize = null,}) {
  return _then(_TurnCap(
turnsRemaining: null == turnsRemaining ? _self.turnsRemaining : turnsRemaining // ignore: cast_nullable_to_non_nullable
as int,windowSize: null == windowSize ? _self.windowSize : windowSize // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
