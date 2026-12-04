// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'band_progress.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BandProgress {

 double? get current; double get target; String get label; String get targetLabel; int? get examInDays;
/// Create a copy of BandProgress
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BandProgressCopyWith<BandProgress> get copyWith => _$BandProgressCopyWithImpl<BandProgress>(this as BandProgress, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BandProgress&&(identical(other.current, current) || other.current == current)&&(identical(other.target, target) || other.target == target)&&(identical(other.label, label) || other.label == label)&&(identical(other.targetLabel, targetLabel) || other.targetLabel == targetLabel)&&(identical(other.examInDays, examInDays) || other.examInDays == examInDays));
}


@override
int get hashCode => Object.hash(runtimeType,current,target,label,targetLabel,examInDays);

@override
String toString() {
  return 'BandProgress(current: $current, target: $target, label: $label, targetLabel: $targetLabel, examInDays: $examInDays)';
}


}

/// @nodoc
abstract mixin class $BandProgressCopyWith<$Res>  {
  factory $BandProgressCopyWith(BandProgress value, $Res Function(BandProgress) _then) = _$BandProgressCopyWithImpl;
@useResult
$Res call({
 double? current, double target, String label, String targetLabel, int? examInDays
});




}
/// @nodoc
class _$BandProgressCopyWithImpl<$Res>
    implements $BandProgressCopyWith<$Res> {
  _$BandProgressCopyWithImpl(this._self, this._then);

  final BandProgress _self;
  final $Res Function(BandProgress) _then;

/// Create a copy of BandProgress
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? current = freezed,Object? target = null,Object? label = null,Object? targetLabel = null,Object? examInDays = freezed,}) {
  return _then(_self.copyWith(
current: freezed == current ? _self.current : current // ignore: cast_nullable_to_non_nullable
as double?,target: null == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as double,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,targetLabel: null == targetLabel ? _self.targetLabel : targetLabel // ignore: cast_nullable_to_non_nullable
as String,examInDays: freezed == examInDays ? _self.examInDays : examInDays // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [BandProgress].
extension BandProgressPatterns on BandProgress {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BandProgress value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BandProgress() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BandProgress value)  $default,){
final _that = this;
switch (_that) {
case _BandProgress():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BandProgress value)?  $default,){
final _that = this;
switch (_that) {
case _BandProgress() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double? current,  double target,  String label,  String targetLabel,  int? examInDays)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BandProgress() when $default != null:
return $default(_that.current,_that.target,_that.label,_that.targetLabel,_that.examInDays);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double? current,  double target,  String label,  String targetLabel,  int? examInDays)  $default,) {final _that = this;
switch (_that) {
case _BandProgress():
return $default(_that.current,_that.target,_that.label,_that.targetLabel,_that.examInDays);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double? current,  double target,  String label,  String targetLabel,  int? examInDays)?  $default,) {final _that = this;
switch (_that) {
case _BandProgress() when $default != null:
return $default(_that.current,_that.target,_that.label,_that.targetLabel,_that.examInDays);case _:
  return null;

}
}

}

/// @nodoc


class _BandProgress implements BandProgress {
  const _BandProgress({this.current, required this.target, this.label = '', this.targetLabel = '', this.examInDays});
  

@override final  double? current;
@override final  double target;
@override@JsonKey() final  String label;
@override@JsonKey() final  String targetLabel;
@override final  int? examInDays;

/// Create a copy of BandProgress
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BandProgressCopyWith<_BandProgress> get copyWith => __$BandProgressCopyWithImpl<_BandProgress>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BandProgress&&(identical(other.current, current) || other.current == current)&&(identical(other.target, target) || other.target == target)&&(identical(other.label, label) || other.label == label)&&(identical(other.targetLabel, targetLabel) || other.targetLabel == targetLabel)&&(identical(other.examInDays, examInDays) || other.examInDays == examInDays));
}


@override
int get hashCode => Object.hash(runtimeType,current,target,label,targetLabel,examInDays);

@override
String toString() {
  return 'BandProgress(current: $current, target: $target, label: $label, targetLabel: $targetLabel, examInDays: $examInDays)';
}


}

/// @nodoc
abstract mixin class _$BandProgressCopyWith<$Res> implements $BandProgressCopyWith<$Res> {
  factory _$BandProgressCopyWith(_BandProgress value, $Res Function(_BandProgress) _then) = __$BandProgressCopyWithImpl;
@override @useResult
$Res call({
 double? current, double target, String label, String targetLabel, int? examInDays
});




}
/// @nodoc
class __$BandProgressCopyWithImpl<$Res>
    implements _$BandProgressCopyWith<$Res> {
  __$BandProgressCopyWithImpl(this._self, this._then);

  final _BandProgress _self;
  final $Res Function(_BandProgress) _then;

/// Create a copy of BandProgress
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? current = freezed,Object? target = null,Object? label = null,Object? targetLabel = null,Object? examInDays = freezed,}) {
  return _then(_BandProgress(
current: freezed == current ? _self.current : current // ignore: cast_nullable_to_non_nullable
as double?,target: null == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as double,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,targetLabel: null == targetLabel ? _self.targetLabel : targetLabel // ignore: cast_nullable_to_non_nullable
as String,examInDays: freezed == examInDays ? _self.examInDays : examInDays // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
