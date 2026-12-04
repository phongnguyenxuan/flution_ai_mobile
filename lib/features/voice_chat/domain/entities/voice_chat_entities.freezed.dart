// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'voice_chat_entities.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ResumeSession {

 String get id; String get title; String? get emoji; int get progressPercent; int get minutesLeft;
/// Create a copy of ResumeSession
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ResumeSessionCopyWith<ResumeSession> get copyWith => _$ResumeSessionCopyWithImpl<ResumeSession>(this as ResumeSession, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ResumeSession&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.emoji, emoji) || other.emoji == emoji)&&(identical(other.progressPercent, progressPercent) || other.progressPercent == progressPercent)&&(identical(other.minutesLeft, minutesLeft) || other.minutesLeft == minutesLeft));
}


@override
int get hashCode => Object.hash(runtimeType,id,title,emoji,progressPercent,minutesLeft);

@override
String toString() {
  return 'ResumeSession(id: $id, title: $title, emoji: $emoji, progressPercent: $progressPercent, minutesLeft: $minutesLeft)';
}


}

/// @nodoc
abstract mixin class $ResumeSessionCopyWith<$Res>  {
  factory $ResumeSessionCopyWith(ResumeSession value, $Res Function(ResumeSession) _then) = _$ResumeSessionCopyWithImpl;
@useResult
$Res call({
 String id, String title, String? emoji, int progressPercent, int minutesLeft
});




}
/// @nodoc
class _$ResumeSessionCopyWithImpl<$Res>
    implements $ResumeSessionCopyWith<$Res> {
  _$ResumeSessionCopyWithImpl(this._self, this._then);

  final ResumeSession _self;
  final $Res Function(ResumeSession) _then;

/// Create a copy of ResumeSession
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? emoji = freezed,Object? progressPercent = null,Object? minutesLeft = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,emoji: freezed == emoji ? _self.emoji : emoji // ignore: cast_nullable_to_non_nullable
as String?,progressPercent: null == progressPercent ? _self.progressPercent : progressPercent // ignore: cast_nullable_to_non_nullable
as int,minutesLeft: null == minutesLeft ? _self.minutesLeft : minutesLeft // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ResumeSession].
extension ResumeSessionPatterns on ResumeSession {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ResumeSession value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ResumeSession() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ResumeSession value)  $default,){
final _that = this;
switch (_that) {
case _ResumeSession():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ResumeSession value)?  $default,){
final _that = this;
switch (_that) {
case _ResumeSession() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String? emoji,  int progressPercent,  int minutesLeft)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ResumeSession() when $default != null:
return $default(_that.id,_that.title,_that.emoji,_that.progressPercent,_that.minutesLeft);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String? emoji,  int progressPercent,  int minutesLeft)  $default,) {final _that = this;
switch (_that) {
case _ResumeSession():
return $default(_that.id,_that.title,_that.emoji,_that.progressPercent,_that.minutesLeft);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String? emoji,  int progressPercent,  int minutesLeft)?  $default,) {final _that = this;
switch (_that) {
case _ResumeSession() when $default != null:
return $default(_that.id,_that.title,_that.emoji,_that.progressPercent,_that.minutesLeft);case _:
  return null;

}
}

}

/// @nodoc


class _ResumeSession implements ResumeSession {
  const _ResumeSession({required this.id, required this.title, this.emoji, this.progressPercent = 0, this.minutesLeft = 0});
  

@override final  String id;
@override final  String title;
@override final  String? emoji;
@override@JsonKey() final  int progressPercent;
@override@JsonKey() final  int minutesLeft;

/// Create a copy of ResumeSession
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ResumeSessionCopyWith<_ResumeSession> get copyWith => __$ResumeSessionCopyWithImpl<_ResumeSession>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ResumeSession&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.emoji, emoji) || other.emoji == emoji)&&(identical(other.progressPercent, progressPercent) || other.progressPercent == progressPercent)&&(identical(other.minutesLeft, minutesLeft) || other.minutesLeft == minutesLeft));
}


@override
int get hashCode => Object.hash(runtimeType,id,title,emoji,progressPercent,minutesLeft);

@override
String toString() {
  return 'ResumeSession(id: $id, title: $title, emoji: $emoji, progressPercent: $progressPercent, minutesLeft: $minutesLeft)';
}


}

/// @nodoc
abstract mixin class _$ResumeSessionCopyWith<$Res> implements $ResumeSessionCopyWith<$Res> {
  factory _$ResumeSessionCopyWith(_ResumeSession value, $Res Function(_ResumeSession) _then) = __$ResumeSessionCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String? emoji, int progressPercent, int minutesLeft
});




}
/// @nodoc
class __$ResumeSessionCopyWithImpl<$Res>
    implements _$ResumeSessionCopyWith<$Res> {
  __$ResumeSessionCopyWithImpl(this._self, this._then);

  final _ResumeSession _self;
  final $Res Function(_ResumeSession) _then;

/// Create a copy of ResumeSession
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? emoji = freezed,Object? progressPercent = null,Object? minutesLeft = null,}) {
  return _then(_ResumeSession(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,emoji: freezed == emoji ? _self.emoji : emoji // ignore: cast_nullable_to_non_nullable
as String?,progressPercent: null == progressPercent ? _self.progressPercent : progressPercent // ignore: cast_nullable_to_non_nullable
as int,minutesLeft: null == minutesLeft ? _self.minutesLeft : minutesLeft // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$TopicPrompt {

 int get id; String get label; String? get emoji;
/// Create a copy of TopicPrompt
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TopicPromptCopyWith<TopicPrompt> get copyWith => _$TopicPromptCopyWithImpl<TopicPrompt>(this as TopicPrompt, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TopicPrompt&&(identical(other.id, id) || other.id == id)&&(identical(other.label, label) || other.label == label)&&(identical(other.emoji, emoji) || other.emoji == emoji));
}


@override
int get hashCode => Object.hash(runtimeType,id,label,emoji);

@override
String toString() {
  return 'TopicPrompt(id: $id, label: $label, emoji: $emoji)';
}


}

/// @nodoc
abstract mixin class $TopicPromptCopyWith<$Res>  {
  factory $TopicPromptCopyWith(TopicPrompt value, $Res Function(TopicPrompt) _then) = _$TopicPromptCopyWithImpl;
@useResult
$Res call({
 int id, String label, String? emoji
});




}
/// @nodoc
class _$TopicPromptCopyWithImpl<$Res>
    implements $TopicPromptCopyWith<$Res> {
  _$TopicPromptCopyWithImpl(this._self, this._then);

  final TopicPrompt _self;
  final $Res Function(TopicPrompt) _then;

/// Create a copy of TopicPrompt
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? label = null,Object? emoji = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,emoji: freezed == emoji ? _self.emoji : emoji // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [TopicPrompt].
extension TopicPromptPatterns on TopicPrompt {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TopicPrompt value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TopicPrompt() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TopicPrompt value)  $default,){
final _that = this;
switch (_that) {
case _TopicPrompt():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TopicPrompt value)?  $default,){
final _that = this;
switch (_that) {
case _TopicPrompt() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String label,  String? emoji)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TopicPrompt() when $default != null:
return $default(_that.id,_that.label,_that.emoji);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String label,  String? emoji)  $default,) {final _that = this;
switch (_that) {
case _TopicPrompt():
return $default(_that.id,_that.label,_that.emoji);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String label,  String? emoji)?  $default,) {final _that = this;
switch (_that) {
case _TopicPrompt() when $default != null:
return $default(_that.id,_that.label,_that.emoji);case _:
  return null;

}
}

}

/// @nodoc


class _TopicPrompt implements TopicPrompt {
  const _TopicPrompt({required this.id, required this.label, this.emoji});
  

@override final  int id;
@override final  String label;
@override final  String? emoji;

/// Create a copy of TopicPrompt
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TopicPromptCopyWith<_TopicPrompt> get copyWith => __$TopicPromptCopyWithImpl<_TopicPrompt>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TopicPrompt&&(identical(other.id, id) || other.id == id)&&(identical(other.label, label) || other.label == label)&&(identical(other.emoji, emoji) || other.emoji == emoji));
}


@override
int get hashCode => Object.hash(runtimeType,id,label,emoji);

@override
String toString() {
  return 'TopicPrompt(id: $id, label: $label, emoji: $emoji)';
}


}

/// @nodoc
abstract mixin class _$TopicPromptCopyWith<$Res> implements $TopicPromptCopyWith<$Res> {
  factory _$TopicPromptCopyWith(_TopicPrompt value, $Res Function(_TopicPrompt) _then) = __$TopicPromptCopyWithImpl;
@override @useResult
$Res call({
 int id, String label, String? emoji
});




}
/// @nodoc
class __$TopicPromptCopyWithImpl<$Res>
    implements _$TopicPromptCopyWith<$Res> {
  __$TopicPromptCopyWithImpl(this._self, this._then);

  final _TopicPrompt _self;
  final $Res Function(_TopicPrompt) _then;

/// Create a copy of TopicPrompt
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? label = null,Object? emoji = freezed,}) {
  return _then(_TopicPrompt(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,emoji: freezed == emoji ? _self.emoji : emoji // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$VoiceChatHub {

 ResumeSession? get resume; List<TopicPrompt>? get prompts;/// Tổng số cuộc nói chuyện đã có
 int? get totalSessions;
/// Create a copy of VoiceChatHub
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VoiceChatHubCopyWith<VoiceChatHub> get copyWith => _$VoiceChatHubCopyWithImpl<VoiceChatHub>(this as VoiceChatHub, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VoiceChatHub&&(identical(other.resume, resume) || other.resume == resume)&&const DeepCollectionEquality().equals(other.prompts, prompts)&&(identical(other.totalSessions, totalSessions) || other.totalSessions == totalSessions));
}


@override
int get hashCode => Object.hash(runtimeType,resume,const DeepCollectionEquality().hash(prompts),totalSessions);

@override
String toString() {
  return 'VoiceChatHub(resume: $resume, prompts: $prompts, totalSessions: $totalSessions)';
}


}

/// @nodoc
abstract mixin class $VoiceChatHubCopyWith<$Res>  {
  factory $VoiceChatHubCopyWith(VoiceChatHub value, $Res Function(VoiceChatHub) _then) = _$VoiceChatHubCopyWithImpl;
@useResult
$Res call({
 ResumeSession? resume, List<TopicPrompt>? prompts, int? totalSessions
});


$ResumeSessionCopyWith<$Res>? get resume;

}
/// @nodoc
class _$VoiceChatHubCopyWithImpl<$Res>
    implements $VoiceChatHubCopyWith<$Res> {
  _$VoiceChatHubCopyWithImpl(this._self, this._then);

  final VoiceChatHub _self;
  final $Res Function(VoiceChatHub) _then;

/// Create a copy of VoiceChatHub
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? resume = freezed,Object? prompts = freezed,Object? totalSessions = freezed,}) {
  return _then(_self.copyWith(
resume: freezed == resume ? _self.resume : resume // ignore: cast_nullable_to_non_nullable
as ResumeSession?,prompts: freezed == prompts ? _self.prompts : prompts // ignore: cast_nullable_to_non_nullable
as List<TopicPrompt>?,totalSessions: freezed == totalSessions ? _self.totalSessions : totalSessions // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of VoiceChatHub
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ResumeSessionCopyWith<$Res>? get resume {
    if (_self.resume == null) {
    return null;
  }

  return $ResumeSessionCopyWith<$Res>(_self.resume!, (value) {
    return _then(_self.copyWith(resume: value));
  });
}
}


/// Adds pattern-matching-related methods to [VoiceChatHub].
extension VoiceChatHubPatterns on VoiceChatHub {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VoiceChatHub value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VoiceChatHub() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VoiceChatHub value)  $default,){
final _that = this;
switch (_that) {
case _VoiceChatHub():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VoiceChatHub value)?  $default,){
final _that = this;
switch (_that) {
case _VoiceChatHub() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ResumeSession? resume,  List<TopicPrompt>? prompts,  int? totalSessions)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VoiceChatHub() when $default != null:
return $default(_that.resume,_that.prompts,_that.totalSessions);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ResumeSession? resume,  List<TopicPrompt>? prompts,  int? totalSessions)  $default,) {final _that = this;
switch (_that) {
case _VoiceChatHub():
return $default(_that.resume,_that.prompts,_that.totalSessions);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ResumeSession? resume,  List<TopicPrompt>? prompts,  int? totalSessions)?  $default,) {final _that = this;
switch (_that) {
case _VoiceChatHub() when $default != null:
return $default(_that.resume,_that.prompts,_that.totalSessions);case _:
  return null;

}
}

}

/// @nodoc


class _VoiceChatHub extends VoiceChatHub {
  const _VoiceChatHub({this.resume, final  List<TopicPrompt>? prompts, this.totalSessions}): _prompts = prompts,super._();
  

@override final  ResumeSession? resume;
 final  List<TopicPrompt>? _prompts;
@override List<TopicPrompt>? get prompts {
  final value = _prompts;
  if (value == null) return null;
  if (_prompts is EqualUnmodifiableListView) return _prompts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

/// Tổng số cuộc nói chuyện đã có
@override final  int? totalSessions;

/// Create a copy of VoiceChatHub
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VoiceChatHubCopyWith<_VoiceChatHub> get copyWith => __$VoiceChatHubCopyWithImpl<_VoiceChatHub>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _VoiceChatHub&&(identical(other.resume, resume) || other.resume == resume)&&const DeepCollectionEquality().equals(other._prompts, _prompts)&&(identical(other.totalSessions, totalSessions) || other.totalSessions == totalSessions));
}


@override
int get hashCode => Object.hash(runtimeType,resume,const DeepCollectionEquality().hash(_prompts),totalSessions);

@override
String toString() {
  return 'VoiceChatHub(resume: $resume, prompts: $prompts, totalSessions: $totalSessions)';
}


}

/// @nodoc
abstract mixin class _$VoiceChatHubCopyWith<$Res> implements $VoiceChatHubCopyWith<$Res> {
  factory _$VoiceChatHubCopyWith(_VoiceChatHub value, $Res Function(_VoiceChatHub) _then) = __$VoiceChatHubCopyWithImpl;
@override @useResult
$Res call({
 ResumeSession? resume, List<TopicPrompt>? prompts, int? totalSessions
});


@override $ResumeSessionCopyWith<$Res>? get resume;

}
/// @nodoc
class __$VoiceChatHubCopyWithImpl<$Res>
    implements _$VoiceChatHubCopyWith<$Res> {
  __$VoiceChatHubCopyWithImpl(this._self, this._then);

  final _VoiceChatHub _self;
  final $Res Function(_VoiceChatHub) _then;

/// Create a copy of VoiceChatHub
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? resume = freezed,Object? prompts = freezed,Object? totalSessions = freezed,}) {
  return _then(_VoiceChatHub(
resume: freezed == resume ? _self.resume : resume // ignore: cast_nullable_to_non_nullable
as ResumeSession?,prompts: freezed == prompts ? _self._prompts : prompts // ignore: cast_nullable_to_non_nullable
as List<TopicPrompt>?,totalSessions: freezed == totalSessions ? _self.totalSessions : totalSessions // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of VoiceChatHub
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ResumeSessionCopyWith<$Res>? get resume {
    if (_self.resume == null) {
    return null;
  }

  return $ResumeSessionCopyWith<$Res>(_self.resume!, (value) {
    return _then(_self.copyWith(resume: value));
  });
}
}

// dart format on
