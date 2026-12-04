// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'coach_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CoachState {

 bool get isLoading; CoachDashboard get data; CoachActivity? get activity;/// Ngày cuối của các khung đã lùi về, rỗng là khung hiện tại
 List<DateTime> get activityEnds; bool get isActivityLoading;
/// Create a copy of CoachState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CoachStateCopyWith<CoachState> get copyWith => _$CoachStateCopyWithImpl<CoachState>(this as CoachState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CoachState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.data, data) || other.data == data)&&(identical(other.activity, activity) || other.activity == activity)&&const DeepCollectionEquality().equals(other.activityEnds, activityEnds)&&(identical(other.isActivityLoading, isActivityLoading) || other.isActivityLoading == isActivityLoading));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,data,activity,const DeepCollectionEquality().hash(activityEnds),isActivityLoading);

@override
String toString() {
  return 'CoachState(isLoading: $isLoading, data: $data, activity: $activity, activityEnds: $activityEnds, isActivityLoading: $isActivityLoading)';
}


}

/// @nodoc
abstract mixin class $CoachStateCopyWith<$Res>  {
  factory $CoachStateCopyWith(CoachState value, $Res Function(CoachState) _then) = _$CoachStateCopyWithImpl;
@useResult
$Res call({
 bool isLoading, CoachDashboard data, CoachActivity? activity, List<DateTime> activityEnds, bool isActivityLoading
});


$CoachDashboardCopyWith<$Res> get data;$CoachActivityCopyWith<$Res>? get activity;

}
/// @nodoc
class _$CoachStateCopyWithImpl<$Res>
    implements $CoachStateCopyWith<$Res> {
  _$CoachStateCopyWithImpl(this._self, this._then);

  final CoachState _self;
  final $Res Function(CoachState) _then;

/// Create a copy of CoachState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isLoading = null,Object? data = null,Object? activity = freezed,Object? activityEnds = null,Object? isActivityLoading = null,}) {
  return _then(_self.copyWith(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as CoachDashboard,activity: freezed == activity ? _self.activity : activity // ignore: cast_nullable_to_non_nullable
as CoachActivity?,activityEnds: null == activityEnds ? _self.activityEnds : activityEnds // ignore: cast_nullable_to_non_nullable
as List<DateTime>,isActivityLoading: null == isActivityLoading ? _self.isActivityLoading : isActivityLoading // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of CoachState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CoachDashboardCopyWith<$Res> get data {
  
  return $CoachDashboardCopyWith<$Res>(_self.data, (value) {
    return _then(_self.copyWith(data: value));
  });
}/// Create a copy of CoachState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CoachActivityCopyWith<$Res>? get activity {
    if (_self.activity == null) {
    return null;
  }

  return $CoachActivityCopyWith<$Res>(_self.activity!, (value) {
    return _then(_self.copyWith(activity: value));
  });
}
}


/// Adds pattern-matching-related methods to [CoachState].
extension CoachStatePatterns on CoachState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CoachState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CoachState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CoachState value)  $default,){
final _that = this;
switch (_that) {
case _CoachState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CoachState value)?  $default,){
final _that = this;
switch (_that) {
case _CoachState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isLoading,  CoachDashboard data,  CoachActivity? activity,  List<DateTime> activityEnds,  bool isActivityLoading)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CoachState() when $default != null:
return $default(_that.isLoading,_that.data,_that.activity,_that.activityEnds,_that.isActivityLoading);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isLoading,  CoachDashboard data,  CoachActivity? activity,  List<DateTime> activityEnds,  bool isActivityLoading)  $default,) {final _that = this;
switch (_that) {
case _CoachState():
return $default(_that.isLoading,_that.data,_that.activity,_that.activityEnds,_that.isActivityLoading);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isLoading,  CoachDashboard data,  CoachActivity? activity,  List<DateTime> activityEnds,  bool isActivityLoading)?  $default,) {final _that = this;
switch (_that) {
case _CoachState() when $default != null:
return $default(_that.isLoading,_that.data,_that.activity,_that.activityEnds,_that.isActivityLoading);case _:
  return null;

}
}

}

/// @nodoc


class _CoachState implements CoachState {
  const _CoachState({this.isLoading = true, this.data = const CoachDashboard(), this.activity, final  List<DateTime> activityEnds = const [], this.isActivityLoading = false}): _activityEnds = activityEnds;
  

@override@JsonKey() final  bool isLoading;
@override@JsonKey() final  CoachDashboard data;
@override final  CoachActivity? activity;
/// Ngày cuối của các khung đã lùi về, rỗng là khung hiện tại
 final  List<DateTime> _activityEnds;
/// Ngày cuối của các khung đã lùi về, rỗng là khung hiện tại
@override@JsonKey() List<DateTime> get activityEnds {
  if (_activityEnds is EqualUnmodifiableListView) return _activityEnds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_activityEnds);
}

@override@JsonKey() final  bool isActivityLoading;

/// Create a copy of CoachState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CoachStateCopyWith<_CoachState> get copyWith => __$CoachStateCopyWithImpl<_CoachState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CoachState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.data, data) || other.data == data)&&(identical(other.activity, activity) || other.activity == activity)&&const DeepCollectionEquality().equals(other._activityEnds, _activityEnds)&&(identical(other.isActivityLoading, isActivityLoading) || other.isActivityLoading == isActivityLoading));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,data,activity,const DeepCollectionEquality().hash(_activityEnds),isActivityLoading);

@override
String toString() {
  return 'CoachState(isLoading: $isLoading, data: $data, activity: $activity, activityEnds: $activityEnds, isActivityLoading: $isActivityLoading)';
}


}

/// @nodoc
abstract mixin class _$CoachStateCopyWith<$Res> implements $CoachStateCopyWith<$Res> {
  factory _$CoachStateCopyWith(_CoachState value, $Res Function(_CoachState) _then) = __$CoachStateCopyWithImpl;
@override @useResult
$Res call({
 bool isLoading, CoachDashboard data, CoachActivity? activity, List<DateTime> activityEnds, bool isActivityLoading
});


@override $CoachDashboardCopyWith<$Res> get data;@override $CoachActivityCopyWith<$Res>? get activity;

}
/// @nodoc
class __$CoachStateCopyWithImpl<$Res>
    implements _$CoachStateCopyWith<$Res> {
  __$CoachStateCopyWithImpl(this._self, this._then);

  final _CoachState _self;
  final $Res Function(_CoachState) _then;

/// Create a copy of CoachState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isLoading = null,Object? data = null,Object? activity = freezed,Object? activityEnds = null,Object? isActivityLoading = null,}) {
  return _then(_CoachState(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as CoachDashboard,activity: freezed == activity ? _self.activity : activity // ignore: cast_nullable_to_non_nullable
as CoachActivity?,activityEnds: null == activityEnds ? _self._activityEnds : activityEnds // ignore: cast_nullable_to_non_nullable
as List<DateTime>,isActivityLoading: null == isActivityLoading ? _self.isActivityLoading : isActivityLoading // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of CoachState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CoachDashboardCopyWith<$Res> get data {
  
  return $CoachDashboardCopyWith<$Res>(_self.data, (value) {
    return _then(_self.copyWith(data: value));
  });
}/// Create a copy of CoachState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CoachActivityCopyWith<$Res>? get activity {
    if (_self.activity == null) {
    return null;
  }

  return $CoachActivityCopyWith<$Res>(_self.activity!, (value) {
    return _then(_self.copyWith(activity: value));
  });
}
}

// dart format on
