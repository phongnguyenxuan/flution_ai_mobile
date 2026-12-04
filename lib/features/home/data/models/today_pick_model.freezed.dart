// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'today_pick_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TodayActionModel {

 String get mode; String get tab; String get prompt; String get verb;@JsonKey(name: 'no_score') Object? get noScore;
/// Create a copy of TodayActionModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TodayActionModelCopyWith<TodayActionModel> get copyWith => _$TodayActionModelCopyWithImpl<TodayActionModel>(this as TodayActionModel, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TodayActionModel&&(identical(other.mode, mode) || other.mode == mode)&&(identical(other.tab, tab) || other.tab == tab)&&(identical(other.prompt, prompt) || other.prompt == prompt)&&(identical(other.verb, verb) || other.verb == verb)&&const DeepCollectionEquality().equals(other.noScore, noScore));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,mode,tab,prompt,verb,const DeepCollectionEquality().hash(noScore));

@override
String toString() {
  return 'TodayActionModel(mode: $mode, tab: $tab, prompt: $prompt, verb: $verb, noScore: $noScore)';
}


}

/// @nodoc
abstract mixin class $TodayActionModelCopyWith<$Res>  {
  factory $TodayActionModelCopyWith(TodayActionModel value, $Res Function(TodayActionModel) _then) = _$TodayActionModelCopyWithImpl;
@useResult
$Res call({
 String mode, String tab, String prompt, String verb,@JsonKey(name: 'no_score') Object? noScore
});




}
/// @nodoc
class _$TodayActionModelCopyWithImpl<$Res>
    implements $TodayActionModelCopyWith<$Res> {
  _$TodayActionModelCopyWithImpl(this._self, this._then);

  final TodayActionModel _self;
  final $Res Function(TodayActionModel) _then;

/// Create a copy of TodayActionModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? mode = null,Object? tab = null,Object? prompt = null,Object? verb = null,Object? noScore = freezed,}) {
  return _then(_self.copyWith(
mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as String,tab: null == tab ? _self.tab : tab // ignore: cast_nullable_to_non_nullable
as String,prompt: null == prompt ? _self.prompt : prompt // ignore: cast_nullable_to_non_nullable
as String,verb: null == verb ? _self.verb : verb // ignore: cast_nullable_to_non_nullable
as String,noScore: freezed == noScore ? _self.noScore : noScore ,
  ));
}

}


/// Adds pattern-matching-related methods to [TodayActionModel].
extension TodayActionModelPatterns on TodayActionModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TodayActionModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TodayActionModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TodayActionModel value)  $default,){
final _that = this;
switch (_that) {
case _TodayActionModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TodayActionModel value)?  $default,){
final _that = this;
switch (_that) {
case _TodayActionModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String mode,  String tab,  String prompt,  String verb, @JsonKey(name: 'no_score')  Object? noScore)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TodayActionModel() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String mode,  String tab,  String prompt,  String verb, @JsonKey(name: 'no_score')  Object? noScore)  $default,) {final _that = this;
switch (_that) {
case _TodayActionModel():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String mode,  String tab,  String prompt,  String verb, @JsonKey(name: 'no_score')  Object? noScore)?  $default,) {final _that = this;
switch (_that) {
case _TodayActionModel() when $default != null:
return $default(_that.mode,_that.tab,_that.prompt,_that.verb,_that.noScore);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createToJson: false)

class _TodayActionModel extends TodayActionModel {
  const _TodayActionModel({this.mode = '', this.tab = '', this.prompt = '', this.verb = '', @JsonKey(name: 'no_score') this.noScore}): super._();
  factory _TodayActionModel.fromJson(Map<String, dynamic> json) => _$TodayActionModelFromJson(json);

@override@JsonKey() final  String mode;
@override@JsonKey() final  String tab;
@override@JsonKey() final  String prompt;
@override@JsonKey() final  String verb;
@override@JsonKey(name: 'no_score') final  Object? noScore;

/// Create a copy of TodayActionModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TodayActionModelCopyWith<_TodayActionModel> get copyWith => __$TodayActionModelCopyWithImpl<_TodayActionModel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TodayActionModel&&(identical(other.mode, mode) || other.mode == mode)&&(identical(other.tab, tab) || other.tab == tab)&&(identical(other.prompt, prompt) || other.prompt == prompt)&&(identical(other.verb, verb) || other.verb == verb)&&const DeepCollectionEquality().equals(other.noScore, noScore));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,mode,tab,prompt,verb,const DeepCollectionEquality().hash(noScore));

@override
String toString() {
  return 'TodayActionModel(mode: $mode, tab: $tab, prompt: $prompt, verb: $verb, noScore: $noScore)';
}


}

/// @nodoc
abstract mixin class _$TodayActionModelCopyWith<$Res> implements $TodayActionModelCopyWith<$Res> {
  factory _$TodayActionModelCopyWith(_TodayActionModel value, $Res Function(_TodayActionModel) _then) = __$TodayActionModelCopyWithImpl;
@override @useResult
$Res call({
 String mode, String tab, String prompt, String verb,@JsonKey(name: 'no_score') Object? noScore
});




}
/// @nodoc
class __$TodayActionModelCopyWithImpl<$Res>
    implements _$TodayActionModelCopyWith<$Res> {
  __$TodayActionModelCopyWithImpl(this._self, this._then);

  final _TodayActionModel _self;
  final $Res Function(_TodayActionModel) _then;

/// Create a copy of TodayActionModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? mode = null,Object? tab = null,Object? prompt = null,Object? verb = null,Object? noScore = freezed,}) {
  return _then(_TodayActionModel(
mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as String,tab: null == tab ? _self.tab : tab // ignore: cast_nullable_to_non_nullable
as String,prompt: null == prompt ? _self.prompt : prompt // ignore: cast_nullable_to_non_nullable
as String,verb: null == verb ? _self.verb : verb // ignore: cast_nullable_to_non_nullable
as String,noScore: freezed == noScore ? _self.noScore : noScore ,
  ));
}


}


/// @nodoc
mixin _$TodayPickModel {

 Object? get state; List<TodayActionModel> get actions;/// Có nhiều loại, chỉ đọc loại `band` nên giữ nguyên JSON
 Object? get progress;
/// Create a copy of TodayPickModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TodayPickModelCopyWith<TodayPickModel> get copyWith => _$TodayPickModelCopyWithImpl<TodayPickModel>(this as TodayPickModel, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TodayPickModel&&const DeepCollectionEquality().equals(other.state, state)&&const DeepCollectionEquality().equals(other.actions, actions)&&const DeepCollectionEquality().equals(other.progress, progress));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(state),const DeepCollectionEquality().hash(actions),const DeepCollectionEquality().hash(progress));

@override
String toString() {
  return 'TodayPickModel(state: $state, actions: $actions, progress: $progress)';
}


}

/// @nodoc
abstract mixin class $TodayPickModelCopyWith<$Res>  {
  factory $TodayPickModelCopyWith(TodayPickModel value, $Res Function(TodayPickModel) _then) = _$TodayPickModelCopyWithImpl;
@useResult
$Res call({
 Object? state, List<TodayActionModel> actions, Object? progress
});




}
/// @nodoc
class _$TodayPickModelCopyWithImpl<$Res>
    implements $TodayPickModelCopyWith<$Res> {
  _$TodayPickModelCopyWithImpl(this._self, this._then);

  final TodayPickModel _self;
  final $Res Function(TodayPickModel) _then;

/// Create a copy of TodayPickModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? state = freezed,Object? actions = null,Object? progress = freezed,}) {
  return _then(_self.copyWith(
state: freezed == state ? _self.state : state ,actions: null == actions ? _self.actions : actions // ignore: cast_nullable_to_non_nullable
as List<TodayActionModel>,progress: freezed == progress ? _self.progress : progress ,
  ));
}

}


/// Adds pattern-matching-related methods to [TodayPickModel].
extension TodayPickModelPatterns on TodayPickModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TodayPickModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TodayPickModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TodayPickModel value)  $default,){
final _that = this;
switch (_that) {
case _TodayPickModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TodayPickModel value)?  $default,){
final _that = this;
switch (_that) {
case _TodayPickModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Object? state,  List<TodayActionModel> actions,  Object? progress)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TodayPickModel() when $default != null:
return $default(_that.state,_that.actions,_that.progress);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Object? state,  List<TodayActionModel> actions,  Object? progress)  $default,) {final _that = this;
switch (_that) {
case _TodayPickModel():
return $default(_that.state,_that.actions,_that.progress);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Object? state,  List<TodayActionModel> actions,  Object? progress)?  $default,) {final _that = this;
switch (_that) {
case _TodayPickModel() when $default != null:
return $default(_that.state,_that.actions,_that.progress);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createToJson: false)

class _TodayPickModel extends TodayPickModel {
  const _TodayPickModel({this.state, final  List<TodayActionModel> actions = const [], this.progress}): _actions = actions,super._();
  factory _TodayPickModel.fromJson(Map<String, dynamic> json) => _$TodayPickModelFromJson(json);

@override final  Object? state;
 final  List<TodayActionModel> _actions;
@override@JsonKey() List<TodayActionModel> get actions {
  if (_actions is EqualUnmodifiableListView) return _actions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_actions);
}

/// Có nhiều loại, chỉ đọc loại `band` nên giữ nguyên JSON
@override final  Object? progress;

/// Create a copy of TodayPickModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TodayPickModelCopyWith<_TodayPickModel> get copyWith => __$TodayPickModelCopyWithImpl<_TodayPickModel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TodayPickModel&&const DeepCollectionEquality().equals(other.state, state)&&const DeepCollectionEquality().equals(other._actions, _actions)&&const DeepCollectionEquality().equals(other.progress, progress));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(state),const DeepCollectionEquality().hash(_actions),const DeepCollectionEquality().hash(progress));

@override
String toString() {
  return 'TodayPickModel(state: $state, actions: $actions, progress: $progress)';
}


}

/// @nodoc
abstract mixin class _$TodayPickModelCopyWith<$Res> implements $TodayPickModelCopyWith<$Res> {
  factory _$TodayPickModelCopyWith(_TodayPickModel value, $Res Function(_TodayPickModel) _then) = __$TodayPickModelCopyWithImpl;
@override @useResult
$Res call({
 Object? state, List<TodayActionModel> actions, Object? progress
});




}
/// @nodoc
class __$TodayPickModelCopyWithImpl<$Res>
    implements _$TodayPickModelCopyWith<$Res> {
  __$TodayPickModelCopyWithImpl(this._self, this._then);

  final _TodayPickModel _self;
  final $Res Function(_TodayPickModel) _then;

/// Create a copy of TodayPickModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? state = freezed,Object? actions = null,Object? progress = freezed,}) {
  return _then(_TodayPickModel(
state: freezed == state ? _self.state : state ,actions: null == actions ? _self._actions : actions // ignore: cast_nullable_to_non_nullable
as List<TodayActionModel>,progress: freezed == progress ? _self.progress : progress ,
  ));
}


}


/// @nodoc
mixin _$BandProgressModel {

 num? get current; num get target; Object? get label; Object? get targetLabel; num? get examInDays;
/// Create a copy of BandProgressModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BandProgressModelCopyWith<BandProgressModel> get copyWith => _$BandProgressModelCopyWithImpl<BandProgressModel>(this as BandProgressModel, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BandProgressModel&&(identical(other.current, current) || other.current == current)&&(identical(other.target, target) || other.target == target)&&const DeepCollectionEquality().equals(other.label, label)&&const DeepCollectionEquality().equals(other.targetLabel, targetLabel)&&(identical(other.examInDays, examInDays) || other.examInDays == examInDays));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,current,target,const DeepCollectionEquality().hash(label),const DeepCollectionEquality().hash(targetLabel),examInDays);

@override
String toString() {
  return 'BandProgressModel(current: $current, target: $target, label: $label, targetLabel: $targetLabel, examInDays: $examInDays)';
}


}

/// @nodoc
abstract mixin class $BandProgressModelCopyWith<$Res>  {
  factory $BandProgressModelCopyWith(BandProgressModel value, $Res Function(BandProgressModel) _then) = _$BandProgressModelCopyWithImpl;
@useResult
$Res call({
 num? current, num target, Object? label, Object? targetLabel, num? examInDays
});




}
/// @nodoc
class _$BandProgressModelCopyWithImpl<$Res>
    implements $BandProgressModelCopyWith<$Res> {
  _$BandProgressModelCopyWithImpl(this._self, this._then);

  final BandProgressModel _self;
  final $Res Function(BandProgressModel) _then;

/// Create a copy of BandProgressModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? current = freezed,Object? target = null,Object? label = freezed,Object? targetLabel = freezed,Object? examInDays = freezed,}) {
  return _then(_self.copyWith(
current: freezed == current ? _self.current : current // ignore: cast_nullable_to_non_nullable
as num?,target: null == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as num,label: freezed == label ? _self.label : label ,targetLabel: freezed == targetLabel ? _self.targetLabel : targetLabel ,examInDays: freezed == examInDays ? _self.examInDays : examInDays // ignore: cast_nullable_to_non_nullable
as num?,
  ));
}

}


/// Adds pattern-matching-related methods to [BandProgressModel].
extension BandProgressModelPatterns on BandProgressModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BandProgressModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BandProgressModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BandProgressModel value)  $default,){
final _that = this;
switch (_that) {
case _BandProgressModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BandProgressModel value)?  $default,){
final _that = this;
switch (_that) {
case _BandProgressModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( num? current,  num target,  Object? label,  Object? targetLabel,  num? examInDays)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BandProgressModel() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( num? current,  num target,  Object? label,  Object? targetLabel,  num? examInDays)  $default,) {final _that = this;
switch (_that) {
case _BandProgressModel():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( num? current,  num target,  Object? label,  Object? targetLabel,  num? examInDays)?  $default,) {final _that = this;
switch (_that) {
case _BandProgressModel() when $default != null:
return $default(_that.current,_that.target,_that.label,_that.targetLabel,_that.examInDays);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createToJson: false)

class _BandProgressModel extends BandProgressModel {
  const _BandProgressModel({this.current, this.target = 0, this.label, this.targetLabel, this.examInDays}): super._();
  factory _BandProgressModel.fromJson(Map<String, dynamic> json) => _$BandProgressModelFromJson(json);

@override final  num? current;
@override@JsonKey() final  num target;
@override final  Object? label;
@override final  Object? targetLabel;
@override final  num? examInDays;

/// Create a copy of BandProgressModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BandProgressModelCopyWith<_BandProgressModel> get copyWith => __$BandProgressModelCopyWithImpl<_BandProgressModel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BandProgressModel&&(identical(other.current, current) || other.current == current)&&(identical(other.target, target) || other.target == target)&&const DeepCollectionEquality().equals(other.label, label)&&const DeepCollectionEquality().equals(other.targetLabel, targetLabel)&&(identical(other.examInDays, examInDays) || other.examInDays == examInDays));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,current,target,const DeepCollectionEquality().hash(label),const DeepCollectionEquality().hash(targetLabel),examInDays);

@override
String toString() {
  return 'BandProgressModel(current: $current, target: $target, label: $label, targetLabel: $targetLabel, examInDays: $examInDays)';
}


}

/// @nodoc
abstract mixin class _$BandProgressModelCopyWith<$Res> implements $BandProgressModelCopyWith<$Res> {
  factory _$BandProgressModelCopyWith(_BandProgressModel value, $Res Function(_BandProgressModel) _then) = __$BandProgressModelCopyWithImpl;
@override @useResult
$Res call({
 num? current, num target, Object? label, Object? targetLabel, num? examInDays
});




}
/// @nodoc
class __$BandProgressModelCopyWithImpl<$Res>
    implements _$BandProgressModelCopyWith<$Res> {
  __$BandProgressModelCopyWithImpl(this._self, this._then);

  final _BandProgressModel _self;
  final $Res Function(_BandProgressModel) _then;

/// Create a copy of BandProgressModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? current = freezed,Object? target = null,Object? label = freezed,Object? targetLabel = freezed,Object? examInDays = freezed,}) {
  return _then(_BandProgressModel(
current: freezed == current ? _self.current : current // ignore: cast_nullable_to_non_nullable
as num?,target: null == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as num,label: freezed == label ? _self.label : label ,targetLabel: freezed == targetLabel ? _self.targetLabel : targetLabel ,examInDays: freezed == examInDays ? _self.examInDays : examInDays // ignore: cast_nullable_to_non_nullable
as num?,
  ));
}


}

// dart format on
