// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'coach_entities.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CoachProfile {

 double? get overallBand; double? get targetBand; int? get daysToExam; int get scoredCount; List<BandPoint> get trajectory; int get retryImprovedCount; int get currentStreak; int get longestStreak;
/// Create a copy of CoachProfile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CoachProfileCopyWith<CoachProfile> get copyWith => _$CoachProfileCopyWithImpl<CoachProfile>(this as CoachProfile, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CoachProfile&&(identical(other.overallBand, overallBand) || other.overallBand == overallBand)&&(identical(other.targetBand, targetBand) || other.targetBand == targetBand)&&(identical(other.daysToExam, daysToExam) || other.daysToExam == daysToExam)&&(identical(other.scoredCount, scoredCount) || other.scoredCount == scoredCount)&&const DeepCollectionEquality().equals(other.trajectory, trajectory)&&(identical(other.retryImprovedCount, retryImprovedCount) || other.retryImprovedCount == retryImprovedCount)&&(identical(other.currentStreak, currentStreak) || other.currentStreak == currentStreak)&&(identical(other.longestStreak, longestStreak) || other.longestStreak == longestStreak));
}


@override
int get hashCode => Object.hash(runtimeType,overallBand,targetBand,daysToExam,scoredCount,const DeepCollectionEquality().hash(trajectory),retryImprovedCount,currentStreak,longestStreak);

@override
String toString() {
  return 'CoachProfile(overallBand: $overallBand, targetBand: $targetBand, daysToExam: $daysToExam, scoredCount: $scoredCount, trajectory: $trajectory, retryImprovedCount: $retryImprovedCount, currentStreak: $currentStreak, longestStreak: $longestStreak)';
}


}

/// @nodoc
abstract mixin class $CoachProfileCopyWith<$Res>  {
  factory $CoachProfileCopyWith(CoachProfile value, $Res Function(CoachProfile) _then) = _$CoachProfileCopyWithImpl;
@useResult
$Res call({
 double? overallBand, double? targetBand, int? daysToExam, int scoredCount, List<BandPoint> trajectory, int retryImprovedCount, int currentStreak, int longestStreak
});




}
/// @nodoc
class _$CoachProfileCopyWithImpl<$Res>
    implements $CoachProfileCopyWith<$Res> {
  _$CoachProfileCopyWithImpl(this._self, this._then);

  final CoachProfile _self;
  final $Res Function(CoachProfile) _then;

/// Create a copy of CoachProfile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? overallBand = freezed,Object? targetBand = freezed,Object? daysToExam = freezed,Object? scoredCount = null,Object? trajectory = null,Object? retryImprovedCount = null,Object? currentStreak = null,Object? longestStreak = null,}) {
  return _then(_self.copyWith(
overallBand: freezed == overallBand ? _self.overallBand : overallBand // ignore: cast_nullable_to_non_nullable
as double?,targetBand: freezed == targetBand ? _self.targetBand : targetBand // ignore: cast_nullable_to_non_nullable
as double?,daysToExam: freezed == daysToExam ? _self.daysToExam : daysToExam // ignore: cast_nullable_to_non_nullable
as int?,scoredCount: null == scoredCount ? _self.scoredCount : scoredCount // ignore: cast_nullable_to_non_nullable
as int,trajectory: null == trajectory ? _self.trajectory : trajectory // ignore: cast_nullable_to_non_nullable
as List<BandPoint>,retryImprovedCount: null == retryImprovedCount ? _self.retryImprovedCount : retryImprovedCount // ignore: cast_nullable_to_non_nullable
as int,currentStreak: null == currentStreak ? _self.currentStreak : currentStreak // ignore: cast_nullable_to_non_nullable
as int,longestStreak: null == longestStreak ? _self.longestStreak : longestStreak // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [CoachProfile].
extension CoachProfilePatterns on CoachProfile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CoachProfile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CoachProfile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CoachProfile value)  $default,){
final _that = this;
switch (_that) {
case _CoachProfile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CoachProfile value)?  $default,){
final _that = this;
switch (_that) {
case _CoachProfile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double? overallBand,  double? targetBand,  int? daysToExam,  int scoredCount,  List<BandPoint> trajectory,  int retryImprovedCount,  int currentStreak,  int longestStreak)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CoachProfile() when $default != null:
return $default(_that.overallBand,_that.targetBand,_that.daysToExam,_that.scoredCount,_that.trajectory,_that.retryImprovedCount,_that.currentStreak,_that.longestStreak);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double? overallBand,  double? targetBand,  int? daysToExam,  int scoredCount,  List<BandPoint> trajectory,  int retryImprovedCount,  int currentStreak,  int longestStreak)  $default,) {final _that = this;
switch (_that) {
case _CoachProfile():
return $default(_that.overallBand,_that.targetBand,_that.daysToExam,_that.scoredCount,_that.trajectory,_that.retryImprovedCount,_that.currentStreak,_that.longestStreak);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double? overallBand,  double? targetBand,  int? daysToExam,  int scoredCount,  List<BandPoint> trajectory,  int retryImprovedCount,  int currentStreak,  int longestStreak)?  $default,) {final _that = this;
switch (_that) {
case _CoachProfile() when $default != null:
return $default(_that.overallBand,_that.targetBand,_that.daysToExam,_that.scoredCount,_that.trajectory,_that.retryImprovedCount,_that.currentStreak,_that.longestStreak);case _:
  return null;

}
}

}

/// @nodoc


class _CoachProfile extends CoachProfile {
  const _CoachProfile({this.overallBand, this.targetBand, this.daysToExam, this.scoredCount = 0, final  List<BandPoint> trajectory = const [], this.retryImprovedCount = 0, this.currentStreak = 0, this.longestStreak = 0}): _trajectory = trajectory,super._();
  

@override final  double? overallBand;
@override final  double? targetBand;
@override final  int? daysToExam;
@override@JsonKey() final  int scoredCount;
 final  List<BandPoint> _trajectory;
@override@JsonKey() List<BandPoint> get trajectory {
  if (_trajectory is EqualUnmodifiableListView) return _trajectory;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_trajectory);
}

@override@JsonKey() final  int retryImprovedCount;
@override@JsonKey() final  int currentStreak;
@override@JsonKey() final  int longestStreak;

/// Create a copy of CoachProfile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CoachProfileCopyWith<_CoachProfile> get copyWith => __$CoachProfileCopyWithImpl<_CoachProfile>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CoachProfile&&(identical(other.overallBand, overallBand) || other.overallBand == overallBand)&&(identical(other.targetBand, targetBand) || other.targetBand == targetBand)&&(identical(other.daysToExam, daysToExam) || other.daysToExam == daysToExam)&&(identical(other.scoredCount, scoredCount) || other.scoredCount == scoredCount)&&const DeepCollectionEquality().equals(other._trajectory, _trajectory)&&(identical(other.retryImprovedCount, retryImprovedCount) || other.retryImprovedCount == retryImprovedCount)&&(identical(other.currentStreak, currentStreak) || other.currentStreak == currentStreak)&&(identical(other.longestStreak, longestStreak) || other.longestStreak == longestStreak));
}


@override
int get hashCode => Object.hash(runtimeType,overallBand,targetBand,daysToExam,scoredCount,const DeepCollectionEquality().hash(_trajectory),retryImprovedCount,currentStreak,longestStreak);

@override
String toString() {
  return 'CoachProfile(overallBand: $overallBand, targetBand: $targetBand, daysToExam: $daysToExam, scoredCount: $scoredCount, trajectory: $trajectory, retryImprovedCount: $retryImprovedCount, currentStreak: $currentStreak, longestStreak: $longestStreak)';
}


}

/// @nodoc
abstract mixin class _$CoachProfileCopyWith<$Res> implements $CoachProfileCopyWith<$Res> {
  factory _$CoachProfileCopyWith(_CoachProfile value, $Res Function(_CoachProfile) _then) = __$CoachProfileCopyWithImpl;
@override @useResult
$Res call({
 double? overallBand, double? targetBand, int? daysToExam, int scoredCount, List<BandPoint> trajectory, int retryImprovedCount, int currentStreak, int longestStreak
});




}
/// @nodoc
class __$CoachProfileCopyWithImpl<$Res>
    implements _$CoachProfileCopyWith<$Res> {
  __$CoachProfileCopyWithImpl(this._self, this._then);

  final _CoachProfile _self;
  final $Res Function(_CoachProfile) _then;

/// Create a copy of CoachProfile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? overallBand = freezed,Object? targetBand = freezed,Object? daysToExam = freezed,Object? scoredCount = null,Object? trajectory = null,Object? retryImprovedCount = null,Object? currentStreak = null,Object? longestStreak = null,}) {
  return _then(_CoachProfile(
overallBand: freezed == overallBand ? _self.overallBand : overallBand // ignore: cast_nullable_to_non_nullable
as double?,targetBand: freezed == targetBand ? _self.targetBand : targetBand // ignore: cast_nullable_to_non_nullable
as double?,daysToExam: freezed == daysToExam ? _self.daysToExam : daysToExam // ignore: cast_nullable_to_non_nullable
as int?,scoredCount: null == scoredCount ? _self.scoredCount : scoredCount // ignore: cast_nullable_to_non_nullable
as int,trajectory: null == trajectory ? _self._trajectory : trajectory // ignore: cast_nullable_to_non_nullable
as List<BandPoint>,retryImprovedCount: null == retryImprovedCount ? _self.retryImprovedCount : retryImprovedCount // ignore: cast_nullable_to_non_nullable
as int,currentStreak: null == currentStreak ? _self.currentStreak : currentStreak // ignore: cast_nullable_to_non_nullable
as int,longestStreak: null == longestStreak ? _self.longestStreak : longestStreak // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$SkillProgress {

/// Chỉ gồm tiêu chí đã có điểm
 Map<String, double> get current;/// Mỗi điểm là trung bình các tiêu chí của một lần
 List<BandPoint> get history;
/// Create a copy of SkillProgress
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SkillProgressCopyWith<SkillProgress> get copyWith => _$SkillProgressCopyWithImpl<SkillProgress>(this as SkillProgress, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SkillProgress&&const DeepCollectionEquality().equals(other.current, current)&&const DeepCollectionEquality().equals(other.history, history));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(current),const DeepCollectionEquality().hash(history));

@override
String toString() {
  return 'SkillProgress(current: $current, history: $history)';
}


}

/// @nodoc
abstract mixin class $SkillProgressCopyWith<$Res>  {
  factory $SkillProgressCopyWith(SkillProgress value, $Res Function(SkillProgress) _then) = _$SkillProgressCopyWithImpl;
@useResult
$Res call({
 Map<String, double> current, List<BandPoint> history
});




}
/// @nodoc
class _$SkillProgressCopyWithImpl<$Res>
    implements $SkillProgressCopyWith<$Res> {
  _$SkillProgressCopyWithImpl(this._self, this._then);

  final SkillProgress _self;
  final $Res Function(SkillProgress) _then;

/// Create a copy of SkillProgress
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? current = null,Object? history = null,}) {
  return _then(_self.copyWith(
current: null == current ? _self.current : current // ignore: cast_nullable_to_non_nullable
as Map<String, double>,history: null == history ? _self.history : history // ignore: cast_nullable_to_non_nullable
as List<BandPoint>,
  ));
}

}


/// Adds pattern-matching-related methods to [SkillProgress].
extension SkillProgressPatterns on SkillProgress {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SkillProgress value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SkillProgress() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SkillProgress value)  $default,){
final _that = this;
switch (_that) {
case _SkillProgress():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SkillProgress value)?  $default,){
final _that = this;
switch (_that) {
case _SkillProgress() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Map<String, double> current,  List<BandPoint> history)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SkillProgress() when $default != null:
return $default(_that.current,_that.history);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Map<String, double> current,  List<BandPoint> history)  $default,) {final _that = this;
switch (_that) {
case _SkillProgress():
return $default(_that.current,_that.history);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Map<String, double> current,  List<BandPoint> history)?  $default,) {final _that = this;
switch (_that) {
case _SkillProgress() when $default != null:
return $default(_that.current,_that.history);case _:
  return null;

}
}

}

/// @nodoc


class _SkillProgress extends SkillProgress {
  const _SkillProgress({final  Map<String, double> current = const {}, final  List<BandPoint> history = const []}): _current = current,_history = history,super._();
  

/// Chỉ gồm tiêu chí đã có điểm
 final  Map<String, double> _current;
/// Chỉ gồm tiêu chí đã có điểm
@override@JsonKey() Map<String, double> get current {
  if (_current is EqualUnmodifiableMapView) return _current;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_current);
}

/// Mỗi điểm là trung bình các tiêu chí của một lần
 final  List<BandPoint> _history;
/// Mỗi điểm là trung bình các tiêu chí của một lần
@override@JsonKey() List<BandPoint> get history {
  if (_history is EqualUnmodifiableListView) return _history;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_history);
}


/// Create a copy of SkillProgress
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SkillProgressCopyWith<_SkillProgress> get copyWith => __$SkillProgressCopyWithImpl<_SkillProgress>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SkillProgress&&const DeepCollectionEquality().equals(other._current, _current)&&const DeepCollectionEquality().equals(other._history, _history));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_current),const DeepCollectionEquality().hash(_history));

@override
String toString() {
  return 'SkillProgress(current: $current, history: $history)';
}


}

/// @nodoc
abstract mixin class _$SkillProgressCopyWith<$Res> implements $SkillProgressCopyWith<$Res> {
  factory _$SkillProgressCopyWith(_SkillProgress value, $Res Function(_SkillProgress) _then) = __$SkillProgressCopyWithImpl;
@override @useResult
$Res call({
 Map<String, double> current, List<BandPoint> history
});




}
/// @nodoc
class __$SkillProgressCopyWithImpl<$Res>
    implements _$SkillProgressCopyWith<$Res> {
  __$SkillProgressCopyWithImpl(this._self, this._then);

  final _SkillProgress _self;
  final $Res Function(_SkillProgress) _then;

/// Create a copy of SkillProgress
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? current = null,Object? history = null,}) {
  return _then(_SkillProgress(
current: null == current ? _self._current : current // ignore: cast_nullable_to_non_nullable
as Map<String, double>,history: null == history ? _self._history : history // ignore: cast_nullable_to_non_nullable
as List<BandPoint>,
  ));
}


}

/// @nodoc
mixin _$SourceCounts {

 int get freeSpeaking; int get ieltsPractice; int get ieltsWriting; int get mockTest;
/// Create a copy of SourceCounts
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SourceCountsCopyWith<SourceCounts> get copyWith => _$SourceCountsCopyWithImpl<SourceCounts>(this as SourceCounts, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SourceCounts&&(identical(other.freeSpeaking, freeSpeaking) || other.freeSpeaking == freeSpeaking)&&(identical(other.ieltsPractice, ieltsPractice) || other.ieltsPractice == ieltsPractice)&&(identical(other.ieltsWriting, ieltsWriting) || other.ieltsWriting == ieltsWriting)&&(identical(other.mockTest, mockTest) || other.mockTest == mockTest));
}


@override
int get hashCode => Object.hash(runtimeType,freeSpeaking,ieltsPractice,ieltsWriting,mockTest);

@override
String toString() {
  return 'SourceCounts(freeSpeaking: $freeSpeaking, ieltsPractice: $ieltsPractice, ieltsWriting: $ieltsWriting, mockTest: $mockTest)';
}


}

/// @nodoc
abstract mixin class $SourceCountsCopyWith<$Res>  {
  factory $SourceCountsCopyWith(SourceCounts value, $Res Function(SourceCounts) _then) = _$SourceCountsCopyWithImpl;
@useResult
$Res call({
 int freeSpeaking, int ieltsPractice, int ieltsWriting, int mockTest
});




}
/// @nodoc
class _$SourceCountsCopyWithImpl<$Res>
    implements $SourceCountsCopyWith<$Res> {
  _$SourceCountsCopyWithImpl(this._self, this._then);

  final SourceCounts _self;
  final $Res Function(SourceCounts) _then;

/// Create a copy of SourceCounts
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? freeSpeaking = null,Object? ieltsPractice = null,Object? ieltsWriting = null,Object? mockTest = null,}) {
  return _then(_self.copyWith(
freeSpeaking: null == freeSpeaking ? _self.freeSpeaking : freeSpeaking // ignore: cast_nullable_to_non_nullable
as int,ieltsPractice: null == ieltsPractice ? _self.ieltsPractice : ieltsPractice // ignore: cast_nullable_to_non_nullable
as int,ieltsWriting: null == ieltsWriting ? _self.ieltsWriting : ieltsWriting // ignore: cast_nullable_to_non_nullable
as int,mockTest: null == mockTest ? _self.mockTest : mockTest // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [SourceCounts].
extension SourceCountsPatterns on SourceCounts {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SourceCounts value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SourceCounts() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SourceCounts value)  $default,){
final _that = this;
switch (_that) {
case _SourceCounts():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SourceCounts value)?  $default,){
final _that = this;
switch (_that) {
case _SourceCounts() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int freeSpeaking,  int ieltsPractice,  int ieltsWriting,  int mockTest)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SourceCounts() when $default != null:
return $default(_that.freeSpeaking,_that.ieltsPractice,_that.ieltsWriting,_that.mockTest);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int freeSpeaking,  int ieltsPractice,  int ieltsWriting,  int mockTest)  $default,) {final _that = this;
switch (_that) {
case _SourceCounts():
return $default(_that.freeSpeaking,_that.ieltsPractice,_that.ieltsWriting,_that.mockTest);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int freeSpeaking,  int ieltsPractice,  int ieltsWriting,  int mockTest)?  $default,) {final _that = this;
switch (_that) {
case _SourceCounts() when $default != null:
return $default(_that.freeSpeaking,_that.ieltsPractice,_that.ieltsWriting,_that.mockTest);case _:
  return null;

}
}

}

/// @nodoc


class _SourceCounts extends SourceCounts {
  const _SourceCounts({this.freeSpeaking = 0, this.ieltsPractice = 0, this.ieltsWriting = 0, this.mockTest = 0}): super._();
  

@override@JsonKey() final  int freeSpeaking;
@override@JsonKey() final  int ieltsPractice;
@override@JsonKey() final  int ieltsWriting;
@override@JsonKey() final  int mockTest;

/// Create a copy of SourceCounts
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SourceCountsCopyWith<_SourceCounts> get copyWith => __$SourceCountsCopyWithImpl<_SourceCounts>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SourceCounts&&(identical(other.freeSpeaking, freeSpeaking) || other.freeSpeaking == freeSpeaking)&&(identical(other.ieltsPractice, ieltsPractice) || other.ieltsPractice == ieltsPractice)&&(identical(other.ieltsWriting, ieltsWriting) || other.ieltsWriting == ieltsWriting)&&(identical(other.mockTest, mockTest) || other.mockTest == mockTest));
}


@override
int get hashCode => Object.hash(runtimeType,freeSpeaking,ieltsPractice,ieltsWriting,mockTest);

@override
String toString() {
  return 'SourceCounts(freeSpeaking: $freeSpeaking, ieltsPractice: $ieltsPractice, ieltsWriting: $ieltsWriting, mockTest: $mockTest)';
}


}

/// @nodoc
abstract mixin class _$SourceCountsCopyWith<$Res> implements $SourceCountsCopyWith<$Res> {
  factory _$SourceCountsCopyWith(_SourceCounts value, $Res Function(_SourceCounts) _then) = __$SourceCountsCopyWithImpl;
@override @useResult
$Res call({
 int freeSpeaking, int ieltsPractice, int ieltsWriting, int mockTest
});




}
/// @nodoc
class __$SourceCountsCopyWithImpl<$Res>
    implements _$SourceCountsCopyWith<$Res> {
  __$SourceCountsCopyWithImpl(this._self, this._then);

  final _SourceCounts _self;
  final $Res Function(_SourceCounts) _then;

/// Create a copy of SourceCounts
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? freeSpeaking = null,Object? ieltsPractice = null,Object? ieltsWriting = null,Object? mockTest = null,}) {
  return _then(_SourceCounts(
freeSpeaking: null == freeSpeaking ? _self.freeSpeaking : freeSpeaking // ignore: cast_nullable_to_non_nullable
as int,ieltsPractice: null == ieltsPractice ? _self.ieltsPractice : ieltsPractice // ignore: cast_nullable_to_non_nullable
as int,ieltsWriting: null == ieltsWriting ? _self.ieltsWriting : ieltsWriting // ignore: cast_nullable_to_non_nullable
as int,mockTest: null == mockTest ? _self.mockTest : mockTest // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$IeltsGoal {

 double? get targetBand;/// Đã đặt band, ngày thi hoặc phần yếu nhất
 bool get isSet;
/// Create a copy of IeltsGoal
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$IeltsGoalCopyWith<IeltsGoal> get copyWith => _$IeltsGoalCopyWithImpl<IeltsGoal>(this as IeltsGoal, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is IeltsGoal&&(identical(other.targetBand, targetBand) || other.targetBand == targetBand)&&(identical(other.isSet, isSet) || other.isSet == isSet));
}


@override
int get hashCode => Object.hash(runtimeType,targetBand,isSet);

@override
String toString() {
  return 'IeltsGoal(targetBand: $targetBand, isSet: $isSet)';
}


}

/// @nodoc
abstract mixin class $IeltsGoalCopyWith<$Res>  {
  factory $IeltsGoalCopyWith(IeltsGoal value, $Res Function(IeltsGoal) _then) = _$IeltsGoalCopyWithImpl;
@useResult
$Res call({
 double? targetBand, bool isSet
});




}
/// @nodoc
class _$IeltsGoalCopyWithImpl<$Res>
    implements $IeltsGoalCopyWith<$Res> {
  _$IeltsGoalCopyWithImpl(this._self, this._then);

  final IeltsGoal _self;
  final $Res Function(IeltsGoal) _then;

/// Create a copy of IeltsGoal
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? targetBand = freezed,Object? isSet = null,}) {
  return _then(_self.copyWith(
targetBand: freezed == targetBand ? _self.targetBand : targetBand // ignore: cast_nullable_to_non_nullable
as double?,isSet: null == isSet ? _self.isSet : isSet // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [IeltsGoal].
extension IeltsGoalPatterns on IeltsGoal {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _IeltsGoal value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _IeltsGoal() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _IeltsGoal value)  $default,){
final _that = this;
switch (_that) {
case _IeltsGoal():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _IeltsGoal value)?  $default,){
final _that = this;
switch (_that) {
case _IeltsGoal() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double? targetBand,  bool isSet)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _IeltsGoal() when $default != null:
return $default(_that.targetBand,_that.isSet);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double? targetBand,  bool isSet)  $default,) {final _that = this;
switch (_that) {
case _IeltsGoal():
return $default(_that.targetBand,_that.isSet);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double? targetBand,  bool isSet)?  $default,) {final _that = this;
switch (_that) {
case _IeltsGoal() when $default != null:
return $default(_that.targetBand,_that.isSet);case _:
  return null;

}
}

}

/// @nodoc


class _IeltsGoal implements IeltsGoal {
  const _IeltsGoal({this.targetBand, this.isSet = false});
  

@override final  double? targetBand;
/// Đã đặt band, ngày thi hoặc phần yếu nhất
@override@JsonKey() final  bool isSet;

/// Create a copy of IeltsGoal
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$IeltsGoalCopyWith<_IeltsGoal> get copyWith => __$IeltsGoalCopyWithImpl<_IeltsGoal>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _IeltsGoal&&(identical(other.targetBand, targetBand) || other.targetBand == targetBand)&&(identical(other.isSet, isSet) || other.isSet == isSet));
}


@override
int get hashCode => Object.hash(runtimeType,targetBand,isSet);

@override
String toString() {
  return 'IeltsGoal(targetBand: $targetBand, isSet: $isSet)';
}


}

/// @nodoc
abstract mixin class _$IeltsGoalCopyWith<$Res> implements $IeltsGoalCopyWith<$Res> {
  factory _$IeltsGoalCopyWith(_IeltsGoal value, $Res Function(_IeltsGoal) _then) = __$IeltsGoalCopyWithImpl;
@override @useResult
$Res call({
 double? targetBand, bool isSet
});




}
/// @nodoc
class __$IeltsGoalCopyWithImpl<$Res>
    implements _$IeltsGoalCopyWith<$Res> {
  __$IeltsGoalCopyWithImpl(this._self, this._then);

  final _IeltsGoal _self;
  final $Res Function(_IeltsGoal) _then;

/// Create a copy of IeltsGoal
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? targetBand = freezed,Object? isSet = null,}) {
  return _then(_IeltsGoal(
targetBand: freezed == targetBand ? _self.targetBand : targetBand // ignore: cast_nullable_to_non_nullable
as double?,isSet: null == isSet ? _self.isSet : isSet // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$CoachActivity {

/// Liên tục và bắt đầu từ Chủ nhật
 List<HeatDay> get days; DateTime? get from; DateTime? get to; DateTime? get firstActivityDate; int get activeDaysTotal;
/// Create a copy of CoachActivity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CoachActivityCopyWith<CoachActivity> get copyWith => _$CoachActivityCopyWithImpl<CoachActivity>(this as CoachActivity, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CoachActivity&&const DeepCollectionEquality().equals(other.days, days)&&(identical(other.from, from) || other.from == from)&&(identical(other.to, to) || other.to == to)&&(identical(other.firstActivityDate, firstActivityDate) || other.firstActivityDate == firstActivityDate)&&(identical(other.activeDaysTotal, activeDaysTotal) || other.activeDaysTotal == activeDaysTotal));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(days),from,to,firstActivityDate,activeDaysTotal);

@override
String toString() {
  return 'CoachActivity(days: $days, from: $from, to: $to, firstActivityDate: $firstActivityDate, activeDaysTotal: $activeDaysTotal)';
}


}

/// @nodoc
abstract mixin class $CoachActivityCopyWith<$Res>  {
  factory $CoachActivityCopyWith(CoachActivity value, $Res Function(CoachActivity) _then) = _$CoachActivityCopyWithImpl;
@useResult
$Res call({
 List<HeatDay> days, DateTime? from, DateTime? to, DateTime? firstActivityDate, int activeDaysTotal
});




}
/// @nodoc
class _$CoachActivityCopyWithImpl<$Res>
    implements $CoachActivityCopyWith<$Res> {
  _$CoachActivityCopyWithImpl(this._self, this._then);

  final CoachActivity _self;
  final $Res Function(CoachActivity) _then;

/// Create a copy of CoachActivity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? days = null,Object? from = freezed,Object? to = freezed,Object? firstActivityDate = freezed,Object? activeDaysTotal = null,}) {
  return _then(_self.copyWith(
days: null == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as List<HeatDay>,from: freezed == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as DateTime?,to: freezed == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as DateTime?,firstActivityDate: freezed == firstActivityDate ? _self.firstActivityDate : firstActivityDate // ignore: cast_nullable_to_non_nullable
as DateTime?,activeDaysTotal: null == activeDaysTotal ? _self.activeDaysTotal : activeDaysTotal // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [CoachActivity].
extension CoachActivityPatterns on CoachActivity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CoachActivity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CoachActivity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CoachActivity value)  $default,){
final _that = this;
switch (_that) {
case _CoachActivity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CoachActivity value)?  $default,){
final _that = this;
switch (_that) {
case _CoachActivity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<HeatDay> days,  DateTime? from,  DateTime? to,  DateTime? firstActivityDate,  int activeDaysTotal)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CoachActivity() when $default != null:
return $default(_that.days,_that.from,_that.to,_that.firstActivityDate,_that.activeDaysTotal);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<HeatDay> days,  DateTime? from,  DateTime? to,  DateTime? firstActivityDate,  int activeDaysTotal)  $default,) {final _that = this;
switch (_that) {
case _CoachActivity():
return $default(_that.days,_that.from,_that.to,_that.firstActivityDate,_that.activeDaysTotal);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<HeatDay> days,  DateTime? from,  DateTime? to,  DateTime? firstActivityDate,  int activeDaysTotal)?  $default,) {final _that = this;
switch (_that) {
case _CoachActivity() when $default != null:
return $default(_that.days,_that.from,_that.to,_that.firstActivityDate,_that.activeDaysTotal);case _:
  return null;

}
}

}

/// @nodoc


class _CoachActivity extends CoachActivity {
  const _CoachActivity({final  List<HeatDay> days = const [], this.from, this.to, this.firstActivityDate, this.activeDaysTotal = 0}): _days = days,super._();
  

/// Liên tục và bắt đầu từ Chủ nhật
 final  List<HeatDay> _days;
/// Liên tục và bắt đầu từ Chủ nhật
@override@JsonKey() List<HeatDay> get days {
  if (_days is EqualUnmodifiableListView) return _days;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_days);
}

@override final  DateTime? from;
@override final  DateTime? to;
@override final  DateTime? firstActivityDate;
@override@JsonKey() final  int activeDaysTotal;

/// Create a copy of CoachActivity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CoachActivityCopyWith<_CoachActivity> get copyWith => __$CoachActivityCopyWithImpl<_CoachActivity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CoachActivity&&const DeepCollectionEquality().equals(other._days, _days)&&(identical(other.from, from) || other.from == from)&&(identical(other.to, to) || other.to == to)&&(identical(other.firstActivityDate, firstActivityDate) || other.firstActivityDate == firstActivityDate)&&(identical(other.activeDaysTotal, activeDaysTotal) || other.activeDaysTotal == activeDaysTotal));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_days),from,to,firstActivityDate,activeDaysTotal);

@override
String toString() {
  return 'CoachActivity(days: $days, from: $from, to: $to, firstActivityDate: $firstActivityDate, activeDaysTotal: $activeDaysTotal)';
}


}

/// @nodoc
abstract mixin class _$CoachActivityCopyWith<$Res> implements $CoachActivityCopyWith<$Res> {
  factory _$CoachActivityCopyWith(_CoachActivity value, $Res Function(_CoachActivity) _then) = __$CoachActivityCopyWithImpl;
@override @useResult
$Res call({
 List<HeatDay> days, DateTime? from, DateTime? to, DateTime? firstActivityDate, int activeDaysTotal
});




}
/// @nodoc
class __$CoachActivityCopyWithImpl<$Res>
    implements _$CoachActivityCopyWith<$Res> {
  __$CoachActivityCopyWithImpl(this._self, this._then);

  final _CoachActivity _self;
  final $Res Function(_CoachActivity) _then;

/// Create a copy of CoachActivity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? days = null,Object? from = freezed,Object? to = freezed,Object? firstActivityDate = freezed,Object? activeDaysTotal = null,}) {
  return _then(_CoachActivity(
days: null == days ? _self._days : days // ignore: cast_nullable_to_non_nullable
as List<HeatDay>,from: freezed == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as DateTime?,to: freezed == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as DateTime?,firstActivityDate: freezed == firstActivityDate ? _self.firstActivityDate : firstActivityDate // ignore: cast_nullable_to_non_nullable
as DateTime?,activeDaysTotal: null == activeDaysTotal ? _self.activeDaysTotal : activeDaysTotal // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$CoachDashboard {

 CoachProfile? get coach; SkillProgress? get speaking; SkillProgress? get writing; SourceCounts? get counts; IeltsGoal? get goal;/// Lượt dùng sắp hết thì hiện pill "N remembered", giống web
 bool? get lowUsage;
/// Create a copy of CoachDashboard
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CoachDashboardCopyWith<CoachDashboard> get copyWith => _$CoachDashboardCopyWithImpl<CoachDashboard>(this as CoachDashboard, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CoachDashboard&&(identical(other.coach, coach) || other.coach == coach)&&(identical(other.speaking, speaking) || other.speaking == speaking)&&(identical(other.writing, writing) || other.writing == writing)&&(identical(other.counts, counts) || other.counts == counts)&&(identical(other.goal, goal) || other.goal == goal)&&(identical(other.lowUsage, lowUsage) || other.lowUsage == lowUsage));
}


@override
int get hashCode => Object.hash(runtimeType,coach,speaking,writing,counts,goal,lowUsage);

@override
String toString() {
  return 'CoachDashboard(coach: $coach, speaking: $speaking, writing: $writing, counts: $counts, goal: $goal, lowUsage: $lowUsage)';
}


}

/// @nodoc
abstract mixin class $CoachDashboardCopyWith<$Res>  {
  factory $CoachDashboardCopyWith(CoachDashboard value, $Res Function(CoachDashboard) _then) = _$CoachDashboardCopyWithImpl;
@useResult
$Res call({
 CoachProfile? coach, SkillProgress? speaking, SkillProgress? writing, SourceCounts? counts, IeltsGoal? goal, bool? lowUsage
});


$CoachProfileCopyWith<$Res>? get coach;$SkillProgressCopyWith<$Res>? get speaking;$SkillProgressCopyWith<$Res>? get writing;$SourceCountsCopyWith<$Res>? get counts;$IeltsGoalCopyWith<$Res>? get goal;

}
/// @nodoc
class _$CoachDashboardCopyWithImpl<$Res>
    implements $CoachDashboardCopyWith<$Res> {
  _$CoachDashboardCopyWithImpl(this._self, this._then);

  final CoachDashboard _self;
  final $Res Function(CoachDashboard) _then;

/// Create a copy of CoachDashboard
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? coach = freezed,Object? speaking = freezed,Object? writing = freezed,Object? counts = freezed,Object? goal = freezed,Object? lowUsage = freezed,}) {
  return _then(_self.copyWith(
coach: freezed == coach ? _self.coach : coach // ignore: cast_nullable_to_non_nullable
as CoachProfile?,speaking: freezed == speaking ? _self.speaking : speaking // ignore: cast_nullable_to_non_nullable
as SkillProgress?,writing: freezed == writing ? _self.writing : writing // ignore: cast_nullable_to_non_nullable
as SkillProgress?,counts: freezed == counts ? _self.counts : counts // ignore: cast_nullable_to_non_nullable
as SourceCounts?,goal: freezed == goal ? _self.goal : goal // ignore: cast_nullable_to_non_nullable
as IeltsGoal?,lowUsage: freezed == lowUsage ? _self.lowUsage : lowUsage // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}
/// Create a copy of CoachDashboard
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CoachProfileCopyWith<$Res>? get coach {
    if (_self.coach == null) {
    return null;
  }

  return $CoachProfileCopyWith<$Res>(_self.coach!, (value) {
    return _then(_self.copyWith(coach: value));
  });
}/// Create a copy of CoachDashboard
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SkillProgressCopyWith<$Res>? get speaking {
    if (_self.speaking == null) {
    return null;
  }

  return $SkillProgressCopyWith<$Res>(_self.speaking!, (value) {
    return _then(_self.copyWith(speaking: value));
  });
}/// Create a copy of CoachDashboard
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SkillProgressCopyWith<$Res>? get writing {
    if (_self.writing == null) {
    return null;
  }

  return $SkillProgressCopyWith<$Res>(_self.writing!, (value) {
    return _then(_self.copyWith(writing: value));
  });
}/// Create a copy of CoachDashboard
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SourceCountsCopyWith<$Res>? get counts {
    if (_self.counts == null) {
    return null;
  }

  return $SourceCountsCopyWith<$Res>(_self.counts!, (value) {
    return _then(_self.copyWith(counts: value));
  });
}/// Create a copy of CoachDashboard
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$IeltsGoalCopyWith<$Res>? get goal {
    if (_self.goal == null) {
    return null;
  }

  return $IeltsGoalCopyWith<$Res>(_self.goal!, (value) {
    return _then(_self.copyWith(goal: value));
  });
}
}


/// Adds pattern-matching-related methods to [CoachDashboard].
extension CoachDashboardPatterns on CoachDashboard {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CoachDashboard value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CoachDashboard() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CoachDashboard value)  $default,){
final _that = this;
switch (_that) {
case _CoachDashboard():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CoachDashboard value)?  $default,){
final _that = this;
switch (_that) {
case _CoachDashboard() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CoachProfile? coach,  SkillProgress? speaking,  SkillProgress? writing,  SourceCounts? counts,  IeltsGoal? goal,  bool? lowUsage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CoachDashboard() when $default != null:
return $default(_that.coach,_that.speaking,_that.writing,_that.counts,_that.goal,_that.lowUsage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CoachProfile? coach,  SkillProgress? speaking,  SkillProgress? writing,  SourceCounts? counts,  IeltsGoal? goal,  bool? lowUsage)  $default,) {final _that = this;
switch (_that) {
case _CoachDashboard():
return $default(_that.coach,_that.speaking,_that.writing,_that.counts,_that.goal,_that.lowUsage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CoachProfile? coach,  SkillProgress? speaking,  SkillProgress? writing,  SourceCounts? counts,  IeltsGoal? goal,  bool? lowUsage)?  $default,) {final _that = this;
switch (_that) {
case _CoachDashboard() when $default != null:
return $default(_that.coach,_that.speaking,_that.writing,_that.counts,_that.goal,_that.lowUsage);case _:
  return null;

}
}

}

/// @nodoc


class _CoachDashboard extends CoachDashboard {
  const _CoachDashboard({this.coach, this.speaking, this.writing, this.counts, this.goal, this.lowUsage}): super._();
  

@override final  CoachProfile? coach;
@override final  SkillProgress? speaking;
@override final  SkillProgress? writing;
@override final  SourceCounts? counts;
@override final  IeltsGoal? goal;
/// Lượt dùng sắp hết thì hiện pill "N remembered", giống web
@override final  bool? lowUsage;

/// Create a copy of CoachDashboard
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CoachDashboardCopyWith<_CoachDashboard> get copyWith => __$CoachDashboardCopyWithImpl<_CoachDashboard>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CoachDashboard&&(identical(other.coach, coach) || other.coach == coach)&&(identical(other.speaking, speaking) || other.speaking == speaking)&&(identical(other.writing, writing) || other.writing == writing)&&(identical(other.counts, counts) || other.counts == counts)&&(identical(other.goal, goal) || other.goal == goal)&&(identical(other.lowUsage, lowUsage) || other.lowUsage == lowUsage));
}


@override
int get hashCode => Object.hash(runtimeType,coach,speaking,writing,counts,goal,lowUsage);

@override
String toString() {
  return 'CoachDashboard(coach: $coach, speaking: $speaking, writing: $writing, counts: $counts, goal: $goal, lowUsage: $lowUsage)';
}


}

/// @nodoc
abstract mixin class _$CoachDashboardCopyWith<$Res> implements $CoachDashboardCopyWith<$Res> {
  factory _$CoachDashboardCopyWith(_CoachDashboard value, $Res Function(_CoachDashboard) _then) = __$CoachDashboardCopyWithImpl;
@override @useResult
$Res call({
 CoachProfile? coach, SkillProgress? speaking, SkillProgress? writing, SourceCounts? counts, IeltsGoal? goal, bool? lowUsage
});


@override $CoachProfileCopyWith<$Res>? get coach;@override $SkillProgressCopyWith<$Res>? get speaking;@override $SkillProgressCopyWith<$Res>? get writing;@override $SourceCountsCopyWith<$Res>? get counts;@override $IeltsGoalCopyWith<$Res>? get goal;

}
/// @nodoc
class __$CoachDashboardCopyWithImpl<$Res>
    implements _$CoachDashboardCopyWith<$Res> {
  __$CoachDashboardCopyWithImpl(this._self, this._then);

  final _CoachDashboard _self;
  final $Res Function(_CoachDashboard) _then;

/// Create a copy of CoachDashboard
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? coach = freezed,Object? speaking = freezed,Object? writing = freezed,Object? counts = freezed,Object? goal = freezed,Object? lowUsage = freezed,}) {
  return _then(_CoachDashboard(
coach: freezed == coach ? _self.coach : coach // ignore: cast_nullable_to_non_nullable
as CoachProfile?,speaking: freezed == speaking ? _self.speaking : speaking // ignore: cast_nullable_to_non_nullable
as SkillProgress?,writing: freezed == writing ? _self.writing : writing // ignore: cast_nullable_to_non_nullable
as SkillProgress?,counts: freezed == counts ? _self.counts : counts // ignore: cast_nullable_to_non_nullable
as SourceCounts?,goal: freezed == goal ? _self.goal : goal // ignore: cast_nullable_to_non_nullable
as IeltsGoal?,lowUsage: freezed == lowUsage ? _self.lowUsage : lowUsage // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

/// Create a copy of CoachDashboard
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CoachProfileCopyWith<$Res>? get coach {
    if (_self.coach == null) {
    return null;
  }

  return $CoachProfileCopyWith<$Res>(_self.coach!, (value) {
    return _then(_self.copyWith(coach: value));
  });
}/// Create a copy of CoachDashboard
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SkillProgressCopyWith<$Res>? get speaking {
    if (_self.speaking == null) {
    return null;
  }

  return $SkillProgressCopyWith<$Res>(_self.speaking!, (value) {
    return _then(_self.copyWith(speaking: value));
  });
}/// Create a copy of CoachDashboard
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SkillProgressCopyWith<$Res>? get writing {
    if (_self.writing == null) {
    return null;
  }

  return $SkillProgressCopyWith<$Res>(_self.writing!, (value) {
    return _then(_self.copyWith(writing: value));
  });
}/// Create a copy of CoachDashboard
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SourceCountsCopyWith<$Res>? get counts {
    if (_self.counts == null) {
    return null;
  }

  return $SourceCountsCopyWith<$Res>(_self.counts!, (value) {
    return _then(_self.copyWith(counts: value));
  });
}/// Create a copy of CoachDashboard
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$IeltsGoalCopyWith<$Res>? get goal {
    if (_self.goal == null) {
    return null;
  }

  return $IeltsGoalCopyWith<$Res>(_self.goal!, (value) {
    return _then(_self.copyWith(goal: value));
  });
}
}

// dart format on
