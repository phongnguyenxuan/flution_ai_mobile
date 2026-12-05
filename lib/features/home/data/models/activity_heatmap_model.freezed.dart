// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'activity_heatmap_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ActivityDayModel {

 DateTime get date; num get count; Map<String, num> get breakdown;
/// Create a copy of ActivityDayModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ActivityDayModelCopyWith<ActivityDayModel> get copyWith => _$ActivityDayModelCopyWithImpl<ActivityDayModel>(this as ActivityDayModel, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ActivityDayModel&&(identical(other.date, date) || other.date == date)&&(identical(other.count, count) || other.count == count)&&const DeepCollectionEquality().equals(other.breakdown, breakdown));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,date,count,const DeepCollectionEquality().hash(breakdown));

@override
String toString() {
  return 'ActivityDayModel(date: $date, count: $count, breakdown: $breakdown)';
}


}

/// @nodoc
abstract mixin class $ActivityDayModelCopyWith<$Res>  {
  factory $ActivityDayModelCopyWith(ActivityDayModel value, $Res Function(ActivityDayModel) _then) = _$ActivityDayModelCopyWithImpl;
@useResult
$Res call({
 DateTime date, num count, Map<String, num> breakdown
});




}
/// @nodoc
class _$ActivityDayModelCopyWithImpl<$Res>
    implements $ActivityDayModelCopyWith<$Res> {
  _$ActivityDayModelCopyWithImpl(this._self, this._then);

  final ActivityDayModel _self;
  final $Res Function(ActivityDayModel) _then;

/// Create a copy of ActivityDayModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? count = null,Object? breakdown = null,}) {
  return _then(_self.copyWith(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as num,breakdown: null == breakdown ? _self.breakdown : breakdown // ignore: cast_nullable_to_non_nullable
as Map<String, num>,
  ));
}

}


/// Adds pattern-matching-related methods to [ActivityDayModel].
extension ActivityDayModelPatterns on ActivityDayModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ActivityDayModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ActivityDayModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ActivityDayModel value)  $default,){
final _that = this;
switch (_that) {
case _ActivityDayModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ActivityDayModel value)?  $default,){
final _that = this;
switch (_that) {
case _ActivityDayModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime date,  num count,  Map<String, num> breakdown)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ActivityDayModel() when $default != null:
return $default(_that.date,_that.count,_that.breakdown);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime date,  num count,  Map<String, num> breakdown)  $default,) {final _that = this;
switch (_that) {
case _ActivityDayModel():
return $default(_that.date,_that.count,_that.breakdown);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime date,  num count,  Map<String, num> breakdown)?  $default,) {final _that = this;
switch (_that) {
case _ActivityDayModel() when $default != null:
return $default(_that.date,_that.count,_that.breakdown);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createToJson: false)

class _ActivityDayModel extends ActivityDayModel {
  const _ActivityDayModel({required this.date, this.count = 0, final  Map<String, num> breakdown = const {}}): _breakdown = breakdown,super._();
  factory _ActivityDayModel.fromJson(Map<String, dynamic> json) => _$ActivityDayModelFromJson(json);

@override final  DateTime date;
@override@JsonKey() final  num count;
 final  Map<String, num> _breakdown;
@override@JsonKey() Map<String, num> get breakdown {
  if (_breakdown is EqualUnmodifiableMapView) return _breakdown;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_breakdown);
}


/// Create a copy of ActivityDayModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ActivityDayModelCopyWith<_ActivityDayModel> get copyWith => __$ActivityDayModelCopyWithImpl<_ActivityDayModel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ActivityDayModel&&(identical(other.date, date) || other.date == date)&&(identical(other.count, count) || other.count == count)&&const DeepCollectionEquality().equals(other._breakdown, _breakdown));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,date,count,const DeepCollectionEquality().hash(_breakdown));

@override
String toString() {
  return 'ActivityDayModel(date: $date, count: $count, breakdown: $breakdown)';
}


}

/// @nodoc
abstract mixin class _$ActivityDayModelCopyWith<$Res> implements $ActivityDayModelCopyWith<$Res> {
  factory _$ActivityDayModelCopyWith(_ActivityDayModel value, $Res Function(_ActivityDayModel) _then) = __$ActivityDayModelCopyWithImpl;
@override @useResult
$Res call({
 DateTime date, num count, Map<String, num> breakdown
});




}
/// @nodoc
class __$ActivityDayModelCopyWithImpl<$Res>
    implements _$ActivityDayModelCopyWith<$Res> {
  __$ActivityDayModelCopyWithImpl(this._self, this._then);

  final _ActivityDayModel _self;
  final $Res Function(_ActivityDayModel) _then;

/// Create a copy of ActivityDayModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? count = null,Object? breakdown = null,}) {
  return _then(_ActivityDayModel(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as num,breakdown: null == breakdown ? _self._breakdown : breakdown // ignore: cast_nullable_to_non_nullable
as Map<String, num>,
  ));
}


}


/// @nodoc
mixin _$ActivityHeatmapModel {

 List<ActivityDayModel> get days;@JsonKey(name: 'active_days_total') num get activeDaysTotal;@JsonKey(name: 'first_activity_date') Object? get firstActivityDate;
/// Create a copy of ActivityHeatmapModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ActivityHeatmapModelCopyWith<ActivityHeatmapModel> get copyWith => _$ActivityHeatmapModelCopyWithImpl<ActivityHeatmapModel>(this as ActivityHeatmapModel, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ActivityHeatmapModel&&const DeepCollectionEquality().equals(other.days, days)&&(identical(other.activeDaysTotal, activeDaysTotal) || other.activeDaysTotal == activeDaysTotal)&&const DeepCollectionEquality().equals(other.firstActivityDate, firstActivityDate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(days),activeDaysTotal,const DeepCollectionEquality().hash(firstActivityDate));

@override
String toString() {
  return 'ActivityHeatmapModel(days: $days, activeDaysTotal: $activeDaysTotal, firstActivityDate: $firstActivityDate)';
}


}

/// @nodoc
abstract mixin class $ActivityHeatmapModelCopyWith<$Res>  {
  factory $ActivityHeatmapModelCopyWith(ActivityHeatmapModel value, $Res Function(ActivityHeatmapModel) _then) = _$ActivityHeatmapModelCopyWithImpl;
@useResult
$Res call({
 List<ActivityDayModel> days,@JsonKey(name: 'active_days_total') num activeDaysTotal,@JsonKey(name: 'first_activity_date') Object? firstActivityDate
});




}
/// @nodoc
class _$ActivityHeatmapModelCopyWithImpl<$Res>
    implements $ActivityHeatmapModelCopyWith<$Res> {
  _$ActivityHeatmapModelCopyWithImpl(this._self, this._then);

  final ActivityHeatmapModel _self;
  final $Res Function(ActivityHeatmapModel) _then;

/// Create a copy of ActivityHeatmapModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? days = null,Object? activeDaysTotal = null,Object? firstActivityDate = freezed,}) {
  return _then(_self.copyWith(
days: null == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as List<ActivityDayModel>,activeDaysTotal: null == activeDaysTotal ? _self.activeDaysTotal : activeDaysTotal // ignore: cast_nullable_to_non_nullable
as num,firstActivityDate: freezed == firstActivityDate ? _self.firstActivityDate : firstActivityDate ,
  ));
}

}


/// Adds pattern-matching-related methods to [ActivityHeatmapModel].
extension ActivityHeatmapModelPatterns on ActivityHeatmapModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ActivityHeatmapModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ActivityHeatmapModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ActivityHeatmapModel value)  $default,){
final _that = this;
switch (_that) {
case _ActivityHeatmapModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ActivityHeatmapModel value)?  $default,){
final _that = this;
switch (_that) {
case _ActivityHeatmapModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<ActivityDayModel> days, @JsonKey(name: 'active_days_total')  num activeDaysTotal, @JsonKey(name: 'first_activity_date')  Object? firstActivityDate)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ActivityHeatmapModel() when $default != null:
return $default(_that.days,_that.activeDaysTotal,_that.firstActivityDate);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<ActivityDayModel> days, @JsonKey(name: 'active_days_total')  num activeDaysTotal, @JsonKey(name: 'first_activity_date')  Object? firstActivityDate)  $default,) {final _that = this;
switch (_that) {
case _ActivityHeatmapModel():
return $default(_that.days,_that.activeDaysTotal,_that.firstActivityDate);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<ActivityDayModel> days, @JsonKey(name: 'active_days_total')  num activeDaysTotal, @JsonKey(name: 'first_activity_date')  Object? firstActivityDate)?  $default,) {final _that = this;
switch (_that) {
case _ActivityHeatmapModel() when $default != null:
return $default(_that.days,_that.activeDaysTotal,_that.firstActivityDate);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createToJson: false)

class _ActivityHeatmapModel extends ActivityHeatmapModel {
  const _ActivityHeatmapModel({final  List<ActivityDayModel> days = const [], @JsonKey(name: 'active_days_total') this.activeDaysTotal = 0, @JsonKey(name: 'first_activity_date') this.firstActivityDate}): _days = days,super._();
  factory _ActivityHeatmapModel.fromJson(Map<String, dynamic> json) => _$ActivityHeatmapModelFromJson(json);

 final  List<ActivityDayModel> _days;
@override@JsonKey() List<ActivityDayModel> get days {
  if (_days is EqualUnmodifiableListView) return _days;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_days);
}

@override@JsonKey(name: 'active_days_total') final  num activeDaysTotal;
@override@JsonKey(name: 'first_activity_date') final  Object? firstActivityDate;

/// Create a copy of ActivityHeatmapModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ActivityHeatmapModelCopyWith<_ActivityHeatmapModel> get copyWith => __$ActivityHeatmapModelCopyWithImpl<_ActivityHeatmapModel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ActivityHeatmapModel&&const DeepCollectionEquality().equals(other._days, _days)&&(identical(other.activeDaysTotal, activeDaysTotal) || other.activeDaysTotal == activeDaysTotal)&&const DeepCollectionEquality().equals(other.firstActivityDate, firstActivityDate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_days),activeDaysTotal,const DeepCollectionEquality().hash(firstActivityDate));

@override
String toString() {
  return 'ActivityHeatmapModel(days: $days, activeDaysTotal: $activeDaysTotal, firstActivityDate: $firstActivityDate)';
}


}

/// @nodoc
abstract mixin class _$ActivityHeatmapModelCopyWith<$Res> implements $ActivityHeatmapModelCopyWith<$Res> {
  factory _$ActivityHeatmapModelCopyWith(_ActivityHeatmapModel value, $Res Function(_ActivityHeatmapModel) _then) = __$ActivityHeatmapModelCopyWithImpl;
@override @useResult
$Res call({
 List<ActivityDayModel> days,@JsonKey(name: 'active_days_total') num activeDaysTotal,@JsonKey(name: 'first_activity_date') Object? firstActivityDate
});




}
/// @nodoc
class __$ActivityHeatmapModelCopyWithImpl<$Res>
    implements _$ActivityHeatmapModelCopyWith<$Res> {
  __$ActivityHeatmapModelCopyWithImpl(this._self, this._then);

  final _ActivityHeatmapModel _self;
  final $Res Function(_ActivityHeatmapModel) _then;

/// Create a copy of ActivityHeatmapModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? days = null,Object? activeDaysTotal = null,Object? firstActivityDate = freezed,}) {
  return _then(_ActivityHeatmapModel(
days: null == days ? _self._days : days // ignore: cast_nullable_to_non_nullable
as List<ActivityDayModel>,activeDaysTotal: null == activeDaysTotal ? _self.activeDaysTotal : activeDaysTotal // ignore: cast_nullable_to_non_nullable
as num,firstActivityDate: freezed == firstActivityDate ? _self.firstActivityDate : firstActivityDate ,
  ));
}


}

// dart format on
