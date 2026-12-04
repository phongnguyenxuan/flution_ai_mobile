// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'weekly_streak.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$WeeklyStreak {

 int get currentStreak; List<StreakDay> get days;
/// Create a copy of WeeklyStreak
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WeeklyStreakCopyWith<WeeklyStreak> get copyWith => _$WeeklyStreakCopyWithImpl<WeeklyStreak>(this as WeeklyStreak, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WeeklyStreak&&(identical(other.currentStreak, currentStreak) || other.currentStreak == currentStreak)&&const DeepCollectionEquality().equals(other.days, days));
}


@override
int get hashCode => Object.hash(runtimeType,currentStreak,const DeepCollectionEquality().hash(days));

@override
String toString() {
  return 'WeeklyStreak(currentStreak: $currentStreak, days: $days)';
}


}

/// @nodoc
abstract mixin class $WeeklyStreakCopyWith<$Res>  {
  factory $WeeklyStreakCopyWith(WeeklyStreak value, $Res Function(WeeklyStreak) _then) = _$WeeklyStreakCopyWithImpl;
@useResult
$Res call({
 int currentStreak, List<StreakDay> days
});




}
/// @nodoc
class _$WeeklyStreakCopyWithImpl<$Res>
    implements $WeeklyStreakCopyWith<$Res> {
  _$WeeklyStreakCopyWithImpl(this._self, this._then);

  final WeeklyStreak _self;
  final $Res Function(WeeklyStreak) _then;

/// Create a copy of WeeklyStreak
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? currentStreak = null,Object? days = null,}) {
  return _then(_self.copyWith(
currentStreak: null == currentStreak ? _self.currentStreak : currentStreak // ignore: cast_nullable_to_non_nullable
as int,days: null == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as List<StreakDay>,
  ));
}

}


/// Adds pattern-matching-related methods to [WeeklyStreak].
extension WeeklyStreakPatterns on WeeklyStreak {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WeeklyStreak value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WeeklyStreak() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WeeklyStreak value)  $default,){
final _that = this;
switch (_that) {
case _WeeklyStreak():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WeeklyStreak value)?  $default,){
final _that = this;
switch (_that) {
case _WeeklyStreak() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int currentStreak,  List<StreakDay> days)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WeeklyStreak() when $default != null:
return $default(_that.currentStreak,_that.days);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int currentStreak,  List<StreakDay> days)  $default,) {final _that = this;
switch (_that) {
case _WeeklyStreak():
return $default(_that.currentStreak,_that.days);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int currentStreak,  List<StreakDay> days)?  $default,) {final _that = this;
switch (_that) {
case _WeeklyStreak() when $default != null:
return $default(_that.currentStreak,_that.days);case _:
  return null;

}
}

}

/// @nodoc


class _WeeklyStreak implements WeeklyStreak {
  const _WeeklyStreak({this.currentStreak = 0, final  List<StreakDay> days = const []}): _days = days;
  

@override@JsonKey() final  int currentStreak;
 final  List<StreakDay> _days;
@override@JsonKey() List<StreakDay> get days {
  if (_days is EqualUnmodifiableListView) return _days;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_days);
}


/// Create a copy of WeeklyStreak
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WeeklyStreakCopyWith<_WeeklyStreak> get copyWith => __$WeeklyStreakCopyWithImpl<_WeeklyStreak>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WeeklyStreak&&(identical(other.currentStreak, currentStreak) || other.currentStreak == currentStreak)&&const DeepCollectionEquality().equals(other._days, _days));
}


@override
int get hashCode => Object.hash(runtimeType,currentStreak,const DeepCollectionEquality().hash(_days));

@override
String toString() {
  return 'WeeklyStreak(currentStreak: $currentStreak, days: $days)';
}


}

/// @nodoc
abstract mixin class _$WeeklyStreakCopyWith<$Res> implements $WeeklyStreakCopyWith<$Res> {
  factory _$WeeklyStreakCopyWith(_WeeklyStreak value, $Res Function(_WeeklyStreak) _then) = __$WeeklyStreakCopyWithImpl;
@override @useResult
$Res call({
 int currentStreak, List<StreakDay> days
});




}
/// @nodoc
class __$WeeklyStreakCopyWithImpl<$Res>
    implements _$WeeklyStreakCopyWith<$Res> {
  __$WeeklyStreakCopyWithImpl(this._self, this._then);

  final _WeeklyStreak _self;
  final $Res Function(_WeeklyStreak) _then;

/// Create a copy of WeeklyStreak
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? currentStreak = null,Object? days = null,}) {
  return _then(_WeeklyStreak(
currentStreak: null == currentStreak ? _self.currentStreak : currentStreak // ignore: cast_nullable_to_non_nullable
as int,days: null == days ? _self._days : days // ignore: cast_nullable_to_non_nullable
as List<StreakDay>,
  ));
}


}

// dart format on
