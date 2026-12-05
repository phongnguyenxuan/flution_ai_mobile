// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'activity_heatmap.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ActivityHeatmap {

/// Số buổi luyện từng ngày, liên tục và bắt đầu từ Chủ nhật
 List<({DateTime date, int count, Map<String, int> breakdown})> get days; int get activeDaysTotal;/// Chưa luyện lần nào thì không hiện lưới
 bool get hasActivity;
/// Create a copy of ActivityHeatmap
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ActivityHeatmapCopyWith<ActivityHeatmap> get copyWith => _$ActivityHeatmapCopyWithImpl<ActivityHeatmap>(this as ActivityHeatmap, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ActivityHeatmap&&const DeepCollectionEquality().equals(other.days, days)&&(identical(other.activeDaysTotal, activeDaysTotal) || other.activeDaysTotal == activeDaysTotal)&&(identical(other.hasActivity, hasActivity) || other.hasActivity == hasActivity));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(days),activeDaysTotal,hasActivity);

@override
String toString() {
  return 'ActivityHeatmap(days: $days, activeDaysTotal: $activeDaysTotal, hasActivity: $hasActivity)';
}


}

/// @nodoc
abstract mixin class $ActivityHeatmapCopyWith<$Res>  {
  factory $ActivityHeatmapCopyWith(ActivityHeatmap value, $Res Function(ActivityHeatmap) _then) = _$ActivityHeatmapCopyWithImpl;
@useResult
$Res call({
 List<({DateTime date, int count, Map<String, int> breakdown})> days, int activeDaysTotal, bool hasActivity
});




}
/// @nodoc
class _$ActivityHeatmapCopyWithImpl<$Res>
    implements $ActivityHeatmapCopyWith<$Res> {
  _$ActivityHeatmapCopyWithImpl(this._self, this._then);

  final ActivityHeatmap _self;
  final $Res Function(ActivityHeatmap) _then;

/// Create a copy of ActivityHeatmap
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? days = null,Object? activeDaysTotal = null,Object? hasActivity = null,}) {
  return _then(_self.copyWith(
days: null == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as List<({DateTime date, int count, Map<String, int> breakdown})>,activeDaysTotal: null == activeDaysTotal ? _self.activeDaysTotal : activeDaysTotal // ignore: cast_nullable_to_non_nullable
as int,hasActivity: null == hasActivity ? _self.hasActivity : hasActivity // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ActivityHeatmap].
extension ActivityHeatmapPatterns on ActivityHeatmap {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ActivityHeatmap value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ActivityHeatmap() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ActivityHeatmap value)  $default,){
final _that = this;
switch (_that) {
case _ActivityHeatmap():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ActivityHeatmap value)?  $default,){
final _that = this;
switch (_that) {
case _ActivityHeatmap() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<({DateTime date, int count, Map<String, int> breakdown})> days,  int activeDaysTotal,  bool hasActivity)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ActivityHeatmap() when $default != null:
return $default(_that.days,_that.activeDaysTotal,_that.hasActivity);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<({DateTime date, int count, Map<String, int> breakdown})> days,  int activeDaysTotal,  bool hasActivity)  $default,) {final _that = this;
switch (_that) {
case _ActivityHeatmap():
return $default(_that.days,_that.activeDaysTotal,_that.hasActivity);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<({DateTime date, int count, Map<String, int> breakdown})> days,  int activeDaysTotal,  bool hasActivity)?  $default,) {final _that = this;
switch (_that) {
case _ActivityHeatmap() when $default != null:
return $default(_that.days,_that.activeDaysTotal,_that.hasActivity);case _:
  return null;

}
}

}

/// @nodoc


class _ActivityHeatmap implements ActivityHeatmap {
  const _ActivityHeatmap({final  List<({DateTime date, int count, Map<String, int> breakdown})> days = const [], this.activeDaysTotal = 0, this.hasActivity = false}): _days = days;
  

/// Số buổi luyện từng ngày, liên tục và bắt đầu từ Chủ nhật
 final  List<({DateTime date, int count, Map<String, int> breakdown})> _days;
/// Số buổi luyện từng ngày, liên tục và bắt đầu từ Chủ nhật
@override@JsonKey() List<({DateTime date, int count, Map<String, int> breakdown})> get days {
  if (_days is EqualUnmodifiableListView) return _days;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_days);
}

@override@JsonKey() final  int activeDaysTotal;
/// Chưa luyện lần nào thì không hiện lưới
@override@JsonKey() final  bool hasActivity;

/// Create a copy of ActivityHeatmap
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ActivityHeatmapCopyWith<_ActivityHeatmap> get copyWith => __$ActivityHeatmapCopyWithImpl<_ActivityHeatmap>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ActivityHeatmap&&const DeepCollectionEquality().equals(other._days, _days)&&(identical(other.activeDaysTotal, activeDaysTotal) || other.activeDaysTotal == activeDaysTotal)&&(identical(other.hasActivity, hasActivity) || other.hasActivity == hasActivity));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_days),activeDaysTotal,hasActivity);

@override
String toString() {
  return 'ActivityHeatmap(days: $days, activeDaysTotal: $activeDaysTotal, hasActivity: $hasActivity)';
}


}

/// @nodoc
abstract mixin class _$ActivityHeatmapCopyWith<$Res> implements $ActivityHeatmapCopyWith<$Res> {
  factory _$ActivityHeatmapCopyWith(_ActivityHeatmap value, $Res Function(_ActivityHeatmap) _then) = __$ActivityHeatmapCopyWithImpl;
@override @useResult
$Res call({
 List<({DateTime date, int count, Map<String, int> breakdown})> days, int activeDaysTotal, bool hasActivity
});




}
/// @nodoc
class __$ActivityHeatmapCopyWithImpl<$Res>
    implements _$ActivityHeatmapCopyWith<$Res> {
  __$ActivityHeatmapCopyWithImpl(this._self, this._then);

  final _ActivityHeatmap _self;
  final $Res Function(_ActivityHeatmap) _then;

/// Create a copy of ActivityHeatmap
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? days = null,Object? activeDaysTotal = null,Object? hasActivity = null,}) {
  return _then(_ActivityHeatmap(
days: null == days ? _self._days : days // ignore: cast_nullable_to_non_nullable
as List<({DateTime date, int count, Map<String, int> breakdown})>,activeDaysTotal: null == activeDaysTotal ? _self.activeDaysTotal : activeDaysTotal // ignore: cast_nullable_to_non_nullable
as int,hasActivity: null == hasActivity ? _self.hasActivity : hasActivity // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
