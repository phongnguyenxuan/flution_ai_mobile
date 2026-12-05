// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'session_detail.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SessionDetail {

 bool get ended; bool get tutored;/// Ba trường giới hạn lượt có thể vắng
 int? get turnLimit; int? get wrapUpTurns; int? get turnsUsed;
/// Create a copy of SessionDetail
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionDetailCopyWith<SessionDetail> get copyWith => _$SessionDetailCopyWithImpl<SessionDetail>(this as SessionDetail, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionDetail&&(identical(other.ended, ended) || other.ended == ended)&&(identical(other.tutored, tutored) || other.tutored == tutored)&&(identical(other.turnLimit, turnLimit) || other.turnLimit == turnLimit)&&(identical(other.wrapUpTurns, wrapUpTurns) || other.wrapUpTurns == wrapUpTurns)&&(identical(other.turnsUsed, turnsUsed) || other.turnsUsed == turnsUsed));
}


@override
int get hashCode => Object.hash(runtimeType,ended,tutored,turnLimit,wrapUpTurns,turnsUsed);

@override
String toString() {
  return 'SessionDetail(ended: $ended, tutored: $tutored, turnLimit: $turnLimit, wrapUpTurns: $wrapUpTurns, turnsUsed: $turnsUsed)';
}


}

/// @nodoc
abstract mixin class $SessionDetailCopyWith<$Res>  {
  factory $SessionDetailCopyWith(SessionDetail value, $Res Function(SessionDetail) _then) = _$SessionDetailCopyWithImpl;
@useResult
$Res call({
 bool ended, bool tutored, int? turnLimit, int? wrapUpTurns, int? turnsUsed
});




}
/// @nodoc
class _$SessionDetailCopyWithImpl<$Res>
    implements $SessionDetailCopyWith<$Res> {
  _$SessionDetailCopyWithImpl(this._self, this._then);

  final SessionDetail _self;
  final $Res Function(SessionDetail) _then;

/// Create a copy of SessionDetail
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? ended = null,Object? tutored = null,Object? turnLimit = freezed,Object? wrapUpTurns = freezed,Object? turnsUsed = freezed,}) {
  return _then(_self.copyWith(
ended: null == ended ? _self.ended : ended // ignore: cast_nullable_to_non_nullable
as bool,tutored: null == tutored ? _self.tutored : tutored // ignore: cast_nullable_to_non_nullable
as bool,turnLimit: freezed == turnLimit ? _self.turnLimit : turnLimit // ignore: cast_nullable_to_non_nullable
as int?,wrapUpTurns: freezed == wrapUpTurns ? _self.wrapUpTurns : wrapUpTurns // ignore: cast_nullable_to_non_nullable
as int?,turnsUsed: freezed == turnsUsed ? _self.turnsUsed : turnsUsed // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [SessionDetail].
extension SessionDetailPatterns on SessionDetail {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SessionDetail value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SessionDetail() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SessionDetail value)  $default,){
final _that = this;
switch (_that) {
case _SessionDetail():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SessionDetail value)?  $default,){
final _that = this;
switch (_that) {
case _SessionDetail() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool ended,  bool tutored,  int? turnLimit,  int? wrapUpTurns,  int? turnsUsed)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SessionDetail() when $default != null:
return $default(_that.ended,_that.tutored,_that.turnLimit,_that.wrapUpTurns,_that.turnsUsed);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool ended,  bool tutored,  int? turnLimit,  int? wrapUpTurns,  int? turnsUsed)  $default,) {final _that = this;
switch (_that) {
case _SessionDetail():
return $default(_that.ended,_that.tutored,_that.turnLimit,_that.wrapUpTurns,_that.turnsUsed);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool ended,  bool tutored,  int? turnLimit,  int? wrapUpTurns,  int? turnsUsed)?  $default,) {final _that = this;
switch (_that) {
case _SessionDetail() when $default != null:
return $default(_that.ended,_that.tutored,_that.turnLimit,_that.wrapUpTurns,_that.turnsUsed);case _:
  return null;

}
}

}

/// @nodoc


class _SessionDetail implements SessionDetail {
  const _SessionDetail({this.ended = false, this.tutored = false, this.turnLimit, this.wrapUpTurns, this.turnsUsed});
  

@override@JsonKey() final  bool ended;
@override@JsonKey() final  bool tutored;
/// Ba trường giới hạn lượt có thể vắng
@override final  int? turnLimit;
@override final  int? wrapUpTurns;
@override final  int? turnsUsed;

/// Create a copy of SessionDetail
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SessionDetailCopyWith<_SessionDetail> get copyWith => __$SessionDetailCopyWithImpl<_SessionDetail>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SessionDetail&&(identical(other.ended, ended) || other.ended == ended)&&(identical(other.tutored, tutored) || other.tutored == tutored)&&(identical(other.turnLimit, turnLimit) || other.turnLimit == turnLimit)&&(identical(other.wrapUpTurns, wrapUpTurns) || other.wrapUpTurns == wrapUpTurns)&&(identical(other.turnsUsed, turnsUsed) || other.turnsUsed == turnsUsed));
}


@override
int get hashCode => Object.hash(runtimeType,ended,tutored,turnLimit,wrapUpTurns,turnsUsed);

@override
String toString() {
  return 'SessionDetail(ended: $ended, tutored: $tutored, turnLimit: $turnLimit, wrapUpTurns: $wrapUpTurns, turnsUsed: $turnsUsed)';
}


}

/// @nodoc
abstract mixin class _$SessionDetailCopyWith<$Res> implements $SessionDetailCopyWith<$Res> {
  factory _$SessionDetailCopyWith(_SessionDetail value, $Res Function(_SessionDetail) _then) = __$SessionDetailCopyWithImpl;
@override @useResult
$Res call({
 bool ended, bool tutored, int? turnLimit, int? wrapUpTurns, int? turnsUsed
});




}
/// @nodoc
class __$SessionDetailCopyWithImpl<$Res>
    implements _$SessionDetailCopyWith<$Res> {
  __$SessionDetailCopyWithImpl(this._self, this._then);

  final _SessionDetail _self;
  final $Res Function(_SessionDetail) _then;

/// Create a copy of SessionDetail
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? ended = null,Object? tutored = null,Object? turnLimit = freezed,Object? wrapUpTurns = freezed,Object? turnsUsed = freezed,}) {
  return _then(_SessionDetail(
ended: null == ended ? _self.ended : ended // ignore: cast_nullable_to_non_nullable
as bool,tutored: null == tutored ? _self.tutored : tutored // ignore: cast_nullable_to_non_nullable
as bool,turnLimit: freezed == turnLimit ? _self.turnLimit : turnLimit // ignore: cast_nullable_to_non_nullable
as int?,wrapUpTurns: freezed == wrapUpTurns ? _self.wrapUpTurns : wrapUpTurns // ignore: cast_nullable_to_non_nullable
as int?,turnsUsed: freezed == turnsUsed ? _self.turnsUsed : turnsUsed // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
