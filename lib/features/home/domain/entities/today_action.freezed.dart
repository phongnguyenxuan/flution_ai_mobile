// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'today_action.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TodayAction {

/// `speaking_part1..3`, `writing_task2`, `pronunciation`, `free_speaking`
 String get mode; String get tab; String get prompt;/// `answer_out_loud`, `start_writing`, `read_aloud`, `start_talking`
 String get verb; bool get noScore;
/// Create a copy of TodayAction
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TodayActionCopyWith<TodayAction> get copyWith => _$TodayActionCopyWithImpl<TodayAction>(this as TodayAction, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TodayAction&&(identical(other.mode, mode) || other.mode == mode)&&(identical(other.tab, tab) || other.tab == tab)&&(identical(other.prompt, prompt) || other.prompt == prompt)&&(identical(other.verb, verb) || other.verb == verb)&&(identical(other.noScore, noScore) || other.noScore == noScore));
}


@override
int get hashCode => Object.hash(runtimeType,mode,tab,prompt,verb,noScore);

@override
String toString() {
  return 'TodayAction(mode: $mode, tab: $tab, prompt: $prompt, verb: $verb, noScore: $noScore)';
}


}

/// @nodoc
abstract mixin class $TodayActionCopyWith<$Res>  {
  factory $TodayActionCopyWith(TodayAction value, $Res Function(TodayAction) _then) = _$TodayActionCopyWithImpl;
@useResult
$Res call({
 String mode, String tab, String prompt, String verb, bool noScore
});




}
/// @nodoc
class _$TodayActionCopyWithImpl<$Res>
    implements $TodayActionCopyWith<$Res> {
  _$TodayActionCopyWithImpl(this._self, this._then);

  final TodayAction _self;
  final $Res Function(TodayAction) _then;

/// Create a copy of TodayAction
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? mode = null,Object? tab = null,Object? prompt = null,Object? verb = null,Object? noScore = null,}) {
  return _then(_self.copyWith(
mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as String,tab: null == tab ? _self.tab : tab // ignore: cast_nullable_to_non_nullable
as String,prompt: null == prompt ? _self.prompt : prompt // ignore: cast_nullable_to_non_nullable
as String,verb: null == verb ? _self.verb : verb // ignore: cast_nullable_to_non_nullable
as String,noScore: null == noScore ? _self.noScore : noScore // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [TodayAction].
extension TodayActionPatterns on TodayAction {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TodayAction value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TodayAction() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TodayAction value)  $default,){
final _that = this;
switch (_that) {
case _TodayAction():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TodayAction value)?  $default,){
final _that = this;
switch (_that) {
case _TodayAction() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String mode,  String tab,  String prompt,  String verb,  bool noScore)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TodayAction() when $default != null:
return $default(_that.mode,_that.tab,_that.prompt,_that.verb,_that.noScore);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String mode,  String tab,  String prompt,  String verb,  bool noScore)  $default,) {final _that = this;
switch (_that) {
case _TodayAction():
return $default(_that.mode,_that.tab,_that.prompt,_that.verb,_that.noScore);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String mode,  String tab,  String prompt,  String verb,  bool noScore)?  $default,) {final _that = this;
switch (_that) {
case _TodayAction() when $default != null:
return $default(_that.mode,_that.tab,_that.prompt,_that.verb,_that.noScore);case _:
  return null;

}
}

}

/// @nodoc


class _TodayAction implements TodayAction {
  const _TodayAction({required this.mode, required this.tab, required this.prompt, required this.verb, this.noScore = false});
  

/// `speaking_part1..3`, `writing_task2`, `pronunciation`, `free_speaking`
@override final  String mode;
@override final  String tab;
@override final  String prompt;
/// `answer_out_loud`, `start_writing`, `read_aloud`, `start_talking`
@override final  String verb;
@override@JsonKey() final  bool noScore;

/// Create a copy of TodayAction
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TodayActionCopyWith<_TodayAction> get copyWith => __$TodayActionCopyWithImpl<_TodayAction>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TodayAction&&(identical(other.mode, mode) || other.mode == mode)&&(identical(other.tab, tab) || other.tab == tab)&&(identical(other.prompt, prompt) || other.prompt == prompt)&&(identical(other.verb, verb) || other.verb == verb)&&(identical(other.noScore, noScore) || other.noScore == noScore));
}


@override
int get hashCode => Object.hash(runtimeType,mode,tab,prompt,verb,noScore);

@override
String toString() {
  return 'TodayAction(mode: $mode, tab: $tab, prompt: $prompt, verb: $verb, noScore: $noScore)';
}


}

/// @nodoc
abstract mixin class _$TodayActionCopyWith<$Res> implements $TodayActionCopyWith<$Res> {
  factory _$TodayActionCopyWith(_TodayAction value, $Res Function(_TodayAction) _then) = __$TodayActionCopyWithImpl;
@override @useResult
$Res call({
 String mode, String tab, String prompt, String verb, bool noScore
});




}
/// @nodoc
class __$TodayActionCopyWithImpl<$Res>
    implements _$TodayActionCopyWith<$Res> {
  __$TodayActionCopyWithImpl(this._self, this._then);

  final _TodayAction _self;
  final $Res Function(_TodayAction) _then;

/// Create a copy of TodayAction
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? mode = null,Object? tab = null,Object? prompt = null,Object? verb = null,Object? noScore = null,}) {
  return _then(_TodayAction(
mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as String,tab: null == tab ? _self.tab : tab // ignore: cast_nullable_to_non_nullable
as String,prompt: null == prompt ? _self.prompt : prompt // ignore: cast_nullable_to_non_nullable
as String,verb: null == verb ? _self.verb : verb // ignore: cast_nullable_to_non_nullable
as String,noScore: null == noScore ? _self.noScore : noScore // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
