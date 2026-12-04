// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'recent_attempt.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RecentAttempt {

 String get question; String? get topic; int? get part; double? get band; DateTime? get createdAt;
/// Create a copy of RecentAttempt
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecentAttemptCopyWith<RecentAttempt> get copyWith => _$RecentAttemptCopyWithImpl<RecentAttempt>(this as RecentAttempt, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RecentAttempt&&(identical(other.question, question) || other.question == question)&&(identical(other.topic, topic) || other.topic == topic)&&(identical(other.part, part) || other.part == part)&&(identical(other.band, band) || other.band == band)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}


@override
int get hashCode => Object.hash(runtimeType,question,topic,part,band,createdAt);

@override
String toString() {
  return 'RecentAttempt(question: $question, topic: $topic, part: $part, band: $band, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $RecentAttemptCopyWith<$Res>  {
  factory $RecentAttemptCopyWith(RecentAttempt value, $Res Function(RecentAttempt) _then) = _$RecentAttemptCopyWithImpl;
@useResult
$Res call({
 String question, String? topic, int? part, double? band, DateTime? createdAt
});




}
/// @nodoc
class _$RecentAttemptCopyWithImpl<$Res>
    implements $RecentAttemptCopyWith<$Res> {
  _$RecentAttemptCopyWithImpl(this._self, this._then);

  final RecentAttempt _self;
  final $Res Function(RecentAttempt) _then;

/// Create a copy of RecentAttempt
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? question = null,Object? topic = freezed,Object? part = freezed,Object? band = freezed,Object? createdAt = freezed,}) {
  return _then(_self.copyWith(
question: null == question ? _self.question : question // ignore: cast_nullable_to_non_nullable
as String,topic: freezed == topic ? _self.topic : topic // ignore: cast_nullable_to_non_nullable
as String?,part: freezed == part ? _self.part : part // ignore: cast_nullable_to_non_nullable
as int?,band: freezed == band ? _self.band : band // ignore: cast_nullable_to_non_nullable
as double?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [RecentAttempt].
extension RecentAttemptPatterns on RecentAttempt {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RecentAttempt value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RecentAttempt() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RecentAttempt value)  $default,){
final _that = this;
switch (_that) {
case _RecentAttempt():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RecentAttempt value)?  $default,){
final _that = this;
switch (_that) {
case _RecentAttempt() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String question,  String? topic,  int? part,  double? band,  DateTime? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RecentAttempt() when $default != null:
return $default(_that.question,_that.topic,_that.part,_that.band,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String question,  String? topic,  int? part,  double? band,  DateTime? createdAt)  $default,) {final _that = this;
switch (_that) {
case _RecentAttempt():
return $default(_that.question,_that.topic,_that.part,_that.band,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String question,  String? topic,  int? part,  double? band,  DateTime? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _RecentAttempt() when $default != null:
return $default(_that.question,_that.topic,_that.part,_that.band,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc


class _RecentAttempt implements RecentAttempt {
  const _RecentAttempt({required this.question, this.topic, this.part, this.band, this.createdAt});
  

@override final  String question;
@override final  String? topic;
@override final  int? part;
@override final  double? band;
@override final  DateTime? createdAt;

/// Create a copy of RecentAttempt
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecentAttemptCopyWith<_RecentAttempt> get copyWith => __$RecentAttemptCopyWithImpl<_RecentAttempt>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RecentAttempt&&(identical(other.question, question) || other.question == question)&&(identical(other.topic, topic) || other.topic == topic)&&(identical(other.part, part) || other.part == part)&&(identical(other.band, band) || other.band == band)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}


@override
int get hashCode => Object.hash(runtimeType,question,topic,part,band,createdAt);

@override
String toString() {
  return 'RecentAttempt(question: $question, topic: $topic, part: $part, band: $band, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$RecentAttemptCopyWith<$Res> implements $RecentAttemptCopyWith<$Res> {
  factory _$RecentAttemptCopyWith(_RecentAttempt value, $Res Function(_RecentAttempt) _then) = __$RecentAttemptCopyWithImpl;
@override @useResult
$Res call({
 String question, String? topic, int? part, double? band, DateTime? createdAt
});




}
/// @nodoc
class __$RecentAttemptCopyWithImpl<$Res>
    implements _$RecentAttemptCopyWith<$Res> {
  __$RecentAttemptCopyWithImpl(this._self, this._then);

  final _RecentAttempt _self;
  final $Res Function(_RecentAttempt) _then;

/// Create a copy of RecentAttempt
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? question = null,Object? topic = freezed,Object? part = freezed,Object? band = freezed,Object? createdAt = freezed,}) {
  return _then(_RecentAttempt(
question: null == question ? _self.question : question // ignore: cast_nullable_to_non_nullable
as String,topic: freezed == topic ? _self.topic : topic // ignore: cast_nullable_to_non_nullable
as String?,part: freezed == part ? _self.part : part // ignore: cast_nullable_to_non_nullable
as int?,band: freezed == band ? _self.band : band // ignore: cast_nullable_to_non_nullable
as double?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
