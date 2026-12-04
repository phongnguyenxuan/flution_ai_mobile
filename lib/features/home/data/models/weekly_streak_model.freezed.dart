// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'weekly_streak_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StreakDayModel {

 String get day; num get date;@JsonKey(unknownEnumValue: StreakStatus.upcoming) StreakStatus get status;
/// Create a copy of StreakDayModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StreakDayModelCopyWith<StreakDayModel> get copyWith => _$StreakDayModelCopyWithImpl<StreakDayModel>(this as StreakDayModel, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StreakDayModel&&(identical(other.day, day) || other.day == day)&&(identical(other.date, date) || other.date == date)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,day,date,status);

@override
String toString() {
  return 'StreakDayModel(day: $day, date: $date, status: $status)';
}


}

/// @nodoc
abstract mixin class $StreakDayModelCopyWith<$Res>  {
  factory $StreakDayModelCopyWith(StreakDayModel value, $Res Function(StreakDayModel) _then) = _$StreakDayModelCopyWithImpl;
@useResult
$Res call({
 String day, num date,@JsonKey(unknownEnumValue: StreakStatus.upcoming) StreakStatus status
});




}
/// @nodoc
class _$StreakDayModelCopyWithImpl<$Res>
    implements $StreakDayModelCopyWith<$Res> {
  _$StreakDayModelCopyWithImpl(this._self, this._then);

  final StreakDayModel _self;
  final $Res Function(StreakDayModel) _then;

/// Create a copy of StreakDayModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? day = null,Object? date = null,Object? status = null,}) {
  return _then(_self.copyWith(
day: null == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as num,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as StreakStatus,
  ));
}

}


/// Adds pattern-matching-related methods to [StreakDayModel].
extension StreakDayModelPatterns on StreakDayModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StreakDayModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StreakDayModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StreakDayModel value)  $default,){
final _that = this;
switch (_that) {
case _StreakDayModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StreakDayModel value)?  $default,){
final _that = this;
switch (_that) {
case _StreakDayModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String day,  num date, @JsonKey(unknownEnumValue: StreakStatus.upcoming)  StreakStatus status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StreakDayModel() when $default != null:
return $default(_that.day,_that.date,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String day,  num date, @JsonKey(unknownEnumValue: StreakStatus.upcoming)  StreakStatus status)  $default,) {final _that = this;
switch (_that) {
case _StreakDayModel():
return $default(_that.day,_that.date,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String day,  num date, @JsonKey(unknownEnumValue: StreakStatus.upcoming)  StreakStatus status)?  $default,) {final _that = this;
switch (_that) {
case _StreakDayModel() when $default != null:
return $default(_that.day,_that.date,_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createToJson: false)

class _StreakDayModel extends StreakDayModel {
  const _StreakDayModel({this.day = '', this.date = 0, @JsonKey(unknownEnumValue: StreakStatus.upcoming) this.status = StreakStatus.upcoming}): super._();
  factory _StreakDayModel.fromJson(Map<String, dynamic> json) => _$StreakDayModelFromJson(json);

@override@JsonKey() final  String day;
@override@JsonKey() final  num date;
@override@JsonKey(unknownEnumValue: StreakStatus.upcoming) final  StreakStatus status;

/// Create a copy of StreakDayModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StreakDayModelCopyWith<_StreakDayModel> get copyWith => __$StreakDayModelCopyWithImpl<_StreakDayModel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StreakDayModel&&(identical(other.day, day) || other.day == day)&&(identical(other.date, date) || other.date == date)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,day,date,status);

@override
String toString() {
  return 'StreakDayModel(day: $day, date: $date, status: $status)';
}


}

/// @nodoc
abstract mixin class _$StreakDayModelCopyWith<$Res> implements $StreakDayModelCopyWith<$Res> {
  factory _$StreakDayModelCopyWith(_StreakDayModel value, $Res Function(_StreakDayModel) _then) = __$StreakDayModelCopyWithImpl;
@override @useResult
$Res call({
 String day, num date,@JsonKey(unknownEnumValue: StreakStatus.upcoming) StreakStatus status
});




}
/// @nodoc
class __$StreakDayModelCopyWithImpl<$Res>
    implements _$StreakDayModelCopyWith<$Res> {
  __$StreakDayModelCopyWithImpl(this._self, this._then);

  final _StreakDayModel _self;
  final $Res Function(_StreakDayModel) _then;

/// Create a copy of StreakDayModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? day = null,Object? date = null,Object? status = null,}) {
  return _then(_StreakDayModel(
day: null == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as num,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as StreakStatus,
  ));
}


}


/// @nodoc
mixin _$WeeklyStreakModel {

 num get currentStreak; List<StreakDayModel> get days;
/// Create a copy of WeeklyStreakModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WeeklyStreakModelCopyWith<WeeklyStreakModel> get copyWith => _$WeeklyStreakModelCopyWithImpl<WeeklyStreakModel>(this as WeeklyStreakModel, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WeeklyStreakModel&&(identical(other.currentStreak, currentStreak) || other.currentStreak == currentStreak)&&const DeepCollectionEquality().equals(other.days, days));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,currentStreak,const DeepCollectionEquality().hash(days));

@override
String toString() {
  return 'WeeklyStreakModel(currentStreak: $currentStreak, days: $days)';
}


}

/// @nodoc
abstract mixin class $WeeklyStreakModelCopyWith<$Res>  {
  factory $WeeklyStreakModelCopyWith(WeeklyStreakModel value, $Res Function(WeeklyStreakModel) _then) = _$WeeklyStreakModelCopyWithImpl;
@useResult
$Res call({
 num currentStreak, List<StreakDayModel> days
});




}
/// @nodoc
class _$WeeklyStreakModelCopyWithImpl<$Res>
    implements $WeeklyStreakModelCopyWith<$Res> {
  _$WeeklyStreakModelCopyWithImpl(this._self, this._then);

  final WeeklyStreakModel _self;
  final $Res Function(WeeklyStreakModel) _then;

/// Create a copy of WeeklyStreakModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? currentStreak = null,Object? days = null,}) {
  return _then(_self.copyWith(
currentStreak: null == currentStreak ? _self.currentStreak : currentStreak // ignore: cast_nullable_to_non_nullable
as num,days: null == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as List<StreakDayModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [WeeklyStreakModel].
extension WeeklyStreakModelPatterns on WeeklyStreakModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WeeklyStreakModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WeeklyStreakModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WeeklyStreakModel value)  $default,){
final _that = this;
switch (_that) {
case _WeeklyStreakModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WeeklyStreakModel value)?  $default,){
final _that = this;
switch (_that) {
case _WeeklyStreakModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( num currentStreak,  List<StreakDayModel> days)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WeeklyStreakModel() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( num currentStreak,  List<StreakDayModel> days)  $default,) {final _that = this;
switch (_that) {
case _WeeklyStreakModel():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( num currentStreak,  List<StreakDayModel> days)?  $default,) {final _that = this;
switch (_that) {
case _WeeklyStreakModel() when $default != null:
return $default(_that.currentStreak,_that.days);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createToJson: false)

class _WeeklyStreakModel extends WeeklyStreakModel {
  const _WeeklyStreakModel({this.currentStreak = 0, final  List<StreakDayModel> days = const []}): _days = days,super._();
  factory _WeeklyStreakModel.fromJson(Map<String, dynamic> json) => _$WeeklyStreakModelFromJson(json);

@override@JsonKey() final  num currentStreak;
 final  List<StreakDayModel> _days;
@override@JsonKey() List<StreakDayModel> get days {
  if (_days is EqualUnmodifiableListView) return _days;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_days);
}


/// Create a copy of WeeklyStreakModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WeeklyStreakModelCopyWith<_WeeklyStreakModel> get copyWith => __$WeeklyStreakModelCopyWithImpl<_WeeklyStreakModel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WeeklyStreakModel&&(identical(other.currentStreak, currentStreak) || other.currentStreak == currentStreak)&&const DeepCollectionEquality().equals(other._days, _days));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,currentStreak,const DeepCollectionEquality().hash(_days));

@override
String toString() {
  return 'WeeklyStreakModel(currentStreak: $currentStreak, days: $days)';
}


}

/// @nodoc
abstract mixin class _$WeeklyStreakModelCopyWith<$Res> implements $WeeklyStreakModelCopyWith<$Res> {
  factory _$WeeklyStreakModelCopyWith(_WeeklyStreakModel value, $Res Function(_WeeklyStreakModel) _then) = __$WeeklyStreakModelCopyWithImpl;
@override @useResult
$Res call({
 num currentStreak, List<StreakDayModel> days
});




}
/// @nodoc
class __$WeeklyStreakModelCopyWithImpl<$Res>
    implements _$WeeklyStreakModelCopyWith<$Res> {
  __$WeeklyStreakModelCopyWithImpl(this._self, this._then);

  final _WeeklyStreakModel _self;
  final $Res Function(_WeeklyStreakModel) _then;

/// Create a copy of WeeklyStreakModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? currentStreak = null,Object? days = null,}) {
  return _then(_WeeklyStreakModel(
currentStreak: null == currentStreak ? _self.currentStreak : currentStreak // ignore: cast_nullable_to_non_nullable
as num,days: null == days ? _self._days : days // ignore: cast_nullable_to_non_nullable
as List<StreakDayModel>,
  ));
}


}

// dart format on
