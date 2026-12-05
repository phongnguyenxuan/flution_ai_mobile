// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'voice_session_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$VoiceSessionState {

 OrbState get orb; bool get connecting; bool get connected; bool get micBlocked; bool get hintsEnabled; bool get tutored; bool get outOfCredits; bool get completing;/// Cuộc này đã kết thúc, màn hình nên đóng
 bool get ended; List<String> get suggestions; List<SessionMessage> get messages;/// Phụ đề của câu AI đang nói
 String get subtitle; TurnCap? get turnCap;/// Lời nhắc ngắn thay cho nhãn dưới nút micro
 String? get micLabel; String? get error;/// Lỗi kết nối thì cho thử lại
 bool get canRetry;
/// Create a copy of VoiceSessionState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VoiceSessionStateCopyWith<VoiceSessionState> get copyWith => _$VoiceSessionStateCopyWithImpl<VoiceSessionState>(this as VoiceSessionState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VoiceSessionState&&(identical(other.orb, orb) || other.orb == orb)&&(identical(other.connecting, connecting) || other.connecting == connecting)&&(identical(other.connected, connected) || other.connected == connected)&&(identical(other.micBlocked, micBlocked) || other.micBlocked == micBlocked)&&(identical(other.hintsEnabled, hintsEnabled) || other.hintsEnabled == hintsEnabled)&&(identical(other.tutored, tutored) || other.tutored == tutored)&&(identical(other.outOfCredits, outOfCredits) || other.outOfCredits == outOfCredits)&&(identical(other.completing, completing) || other.completing == completing)&&(identical(other.ended, ended) || other.ended == ended)&&const DeepCollectionEquality().equals(other.suggestions, suggestions)&&const DeepCollectionEquality().equals(other.messages, messages)&&(identical(other.subtitle, subtitle) || other.subtitle == subtitle)&&(identical(other.turnCap, turnCap) || other.turnCap == turnCap)&&(identical(other.micLabel, micLabel) || other.micLabel == micLabel)&&(identical(other.error, error) || other.error == error)&&(identical(other.canRetry, canRetry) || other.canRetry == canRetry));
}


@override
int get hashCode => Object.hash(runtimeType,orb,connecting,connected,micBlocked,hintsEnabled,tutored,outOfCredits,completing,ended,const DeepCollectionEquality().hash(suggestions),const DeepCollectionEquality().hash(messages),subtitle,turnCap,micLabel,error,canRetry);

@override
String toString() {
  return 'VoiceSessionState(orb: $orb, connecting: $connecting, connected: $connected, micBlocked: $micBlocked, hintsEnabled: $hintsEnabled, tutored: $tutored, outOfCredits: $outOfCredits, completing: $completing, ended: $ended, suggestions: $suggestions, messages: $messages, subtitle: $subtitle, turnCap: $turnCap, micLabel: $micLabel, error: $error, canRetry: $canRetry)';
}


}

/// @nodoc
abstract mixin class $VoiceSessionStateCopyWith<$Res>  {
  factory $VoiceSessionStateCopyWith(VoiceSessionState value, $Res Function(VoiceSessionState) _then) = _$VoiceSessionStateCopyWithImpl;
@useResult
$Res call({
 OrbState orb, bool connecting, bool connected, bool micBlocked, bool hintsEnabled, bool tutored, bool outOfCredits, bool completing, bool ended, List<String> suggestions, List<SessionMessage> messages, String subtitle, TurnCap? turnCap, String? micLabel, String? error, bool canRetry
});


$TurnCapCopyWith<$Res>? get turnCap;

}
/// @nodoc
class _$VoiceSessionStateCopyWithImpl<$Res>
    implements $VoiceSessionStateCopyWith<$Res> {
  _$VoiceSessionStateCopyWithImpl(this._self, this._then);

  final VoiceSessionState _self;
  final $Res Function(VoiceSessionState) _then;

/// Create a copy of VoiceSessionState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? orb = null,Object? connecting = null,Object? connected = null,Object? micBlocked = null,Object? hintsEnabled = null,Object? tutored = null,Object? outOfCredits = null,Object? completing = null,Object? ended = null,Object? suggestions = null,Object? messages = null,Object? subtitle = null,Object? turnCap = freezed,Object? micLabel = freezed,Object? error = freezed,Object? canRetry = null,}) {
  return _then(_self.copyWith(
orb: null == orb ? _self.orb : orb // ignore: cast_nullable_to_non_nullable
as OrbState,connecting: null == connecting ? _self.connecting : connecting // ignore: cast_nullable_to_non_nullable
as bool,connected: null == connected ? _self.connected : connected // ignore: cast_nullable_to_non_nullable
as bool,micBlocked: null == micBlocked ? _self.micBlocked : micBlocked // ignore: cast_nullable_to_non_nullable
as bool,hintsEnabled: null == hintsEnabled ? _self.hintsEnabled : hintsEnabled // ignore: cast_nullable_to_non_nullable
as bool,tutored: null == tutored ? _self.tutored : tutored // ignore: cast_nullable_to_non_nullable
as bool,outOfCredits: null == outOfCredits ? _self.outOfCredits : outOfCredits // ignore: cast_nullable_to_non_nullable
as bool,completing: null == completing ? _self.completing : completing // ignore: cast_nullable_to_non_nullable
as bool,ended: null == ended ? _self.ended : ended // ignore: cast_nullable_to_non_nullable
as bool,suggestions: null == suggestions ? _self.suggestions : suggestions // ignore: cast_nullable_to_non_nullable
as List<String>,messages: null == messages ? _self.messages : messages // ignore: cast_nullable_to_non_nullable
as List<SessionMessage>,subtitle: null == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String,turnCap: freezed == turnCap ? _self.turnCap : turnCap // ignore: cast_nullable_to_non_nullable
as TurnCap?,micLabel: freezed == micLabel ? _self.micLabel : micLabel // ignore: cast_nullable_to_non_nullable
as String?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,canRetry: null == canRetry ? _self.canRetry : canRetry // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of VoiceSessionState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TurnCapCopyWith<$Res>? get turnCap {
    if (_self.turnCap == null) {
    return null;
  }

  return $TurnCapCopyWith<$Res>(_self.turnCap!, (value) {
    return _then(_self.copyWith(turnCap: value));
  });
}
}


/// Adds pattern-matching-related methods to [VoiceSessionState].
extension VoiceSessionStatePatterns on VoiceSessionState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VoiceSessionState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VoiceSessionState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VoiceSessionState value)  $default,){
final _that = this;
switch (_that) {
case _VoiceSessionState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VoiceSessionState value)?  $default,){
final _that = this;
switch (_that) {
case _VoiceSessionState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( OrbState orb,  bool connecting,  bool connected,  bool micBlocked,  bool hintsEnabled,  bool tutored,  bool outOfCredits,  bool completing,  bool ended,  List<String> suggestions,  List<SessionMessage> messages,  String subtitle,  TurnCap? turnCap,  String? micLabel,  String? error,  bool canRetry)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VoiceSessionState() when $default != null:
return $default(_that.orb,_that.connecting,_that.connected,_that.micBlocked,_that.hintsEnabled,_that.tutored,_that.outOfCredits,_that.completing,_that.ended,_that.suggestions,_that.messages,_that.subtitle,_that.turnCap,_that.micLabel,_that.error,_that.canRetry);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( OrbState orb,  bool connecting,  bool connected,  bool micBlocked,  bool hintsEnabled,  bool tutored,  bool outOfCredits,  bool completing,  bool ended,  List<String> suggestions,  List<SessionMessage> messages,  String subtitle,  TurnCap? turnCap,  String? micLabel,  String? error,  bool canRetry)  $default,) {final _that = this;
switch (_that) {
case _VoiceSessionState():
return $default(_that.orb,_that.connecting,_that.connected,_that.micBlocked,_that.hintsEnabled,_that.tutored,_that.outOfCredits,_that.completing,_that.ended,_that.suggestions,_that.messages,_that.subtitle,_that.turnCap,_that.micLabel,_that.error,_that.canRetry);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( OrbState orb,  bool connecting,  bool connected,  bool micBlocked,  bool hintsEnabled,  bool tutored,  bool outOfCredits,  bool completing,  bool ended,  List<String> suggestions,  List<SessionMessage> messages,  String subtitle,  TurnCap? turnCap,  String? micLabel,  String? error,  bool canRetry)?  $default,) {final _that = this;
switch (_that) {
case _VoiceSessionState() when $default != null:
return $default(_that.orb,_that.connecting,_that.connected,_that.micBlocked,_that.hintsEnabled,_that.tutored,_that.outOfCredits,_that.completing,_that.ended,_that.suggestions,_that.messages,_that.subtitle,_that.turnCap,_that.micLabel,_that.error,_that.canRetry);case _:
  return null;

}
}

}

/// @nodoc


class _VoiceSessionState extends VoiceSessionState {
  const _VoiceSessionState({this.orb = OrbState.idle, this.connecting = false, this.connected = false, this.micBlocked = false, this.hintsEnabled = true, this.tutored = false, this.outOfCredits = false, this.completing = false, this.ended = false, final  List<String> suggestions = const [], final  List<SessionMessage> messages = const [], this.subtitle = '', this.turnCap, this.micLabel, this.error, this.canRetry = false}): _suggestions = suggestions,_messages = messages,super._();
  

@override@JsonKey() final  OrbState orb;
@override@JsonKey() final  bool connecting;
@override@JsonKey() final  bool connected;
@override@JsonKey() final  bool micBlocked;
@override@JsonKey() final  bool hintsEnabled;
@override@JsonKey() final  bool tutored;
@override@JsonKey() final  bool outOfCredits;
@override@JsonKey() final  bool completing;
/// Cuộc này đã kết thúc, màn hình nên đóng
@override@JsonKey() final  bool ended;
 final  List<String> _suggestions;
@override@JsonKey() List<String> get suggestions {
  if (_suggestions is EqualUnmodifiableListView) return _suggestions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_suggestions);
}

 final  List<SessionMessage> _messages;
@override@JsonKey() List<SessionMessage> get messages {
  if (_messages is EqualUnmodifiableListView) return _messages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_messages);
}

/// Phụ đề của câu AI đang nói
@override@JsonKey() final  String subtitle;
@override final  TurnCap? turnCap;
/// Lời nhắc ngắn thay cho nhãn dưới nút micro
@override final  String? micLabel;
@override final  String? error;
/// Lỗi kết nối thì cho thử lại
@override@JsonKey() final  bool canRetry;

/// Create a copy of VoiceSessionState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VoiceSessionStateCopyWith<_VoiceSessionState> get copyWith => __$VoiceSessionStateCopyWithImpl<_VoiceSessionState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _VoiceSessionState&&(identical(other.orb, orb) || other.orb == orb)&&(identical(other.connecting, connecting) || other.connecting == connecting)&&(identical(other.connected, connected) || other.connected == connected)&&(identical(other.micBlocked, micBlocked) || other.micBlocked == micBlocked)&&(identical(other.hintsEnabled, hintsEnabled) || other.hintsEnabled == hintsEnabled)&&(identical(other.tutored, tutored) || other.tutored == tutored)&&(identical(other.outOfCredits, outOfCredits) || other.outOfCredits == outOfCredits)&&(identical(other.completing, completing) || other.completing == completing)&&(identical(other.ended, ended) || other.ended == ended)&&const DeepCollectionEquality().equals(other._suggestions, _suggestions)&&const DeepCollectionEquality().equals(other._messages, _messages)&&(identical(other.subtitle, subtitle) || other.subtitle == subtitle)&&(identical(other.turnCap, turnCap) || other.turnCap == turnCap)&&(identical(other.micLabel, micLabel) || other.micLabel == micLabel)&&(identical(other.error, error) || other.error == error)&&(identical(other.canRetry, canRetry) || other.canRetry == canRetry));
}


@override
int get hashCode => Object.hash(runtimeType,orb,connecting,connected,micBlocked,hintsEnabled,tutored,outOfCredits,completing,ended,const DeepCollectionEquality().hash(_suggestions),const DeepCollectionEquality().hash(_messages),subtitle,turnCap,micLabel,error,canRetry);

@override
String toString() {
  return 'VoiceSessionState(orb: $orb, connecting: $connecting, connected: $connected, micBlocked: $micBlocked, hintsEnabled: $hintsEnabled, tutored: $tutored, outOfCredits: $outOfCredits, completing: $completing, ended: $ended, suggestions: $suggestions, messages: $messages, subtitle: $subtitle, turnCap: $turnCap, micLabel: $micLabel, error: $error, canRetry: $canRetry)';
}


}

/// @nodoc
abstract mixin class _$VoiceSessionStateCopyWith<$Res> implements $VoiceSessionStateCopyWith<$Res> {
  factory _$VoiceSessionStateCopyWith(_VoiceSessionState value, $Res Function(_VoiceSessionState) _then) = __$VoiceSessionStateCopyWithImpl;
@override @useResult
$Res call({
 OrbState orb, bool connecting, bool connected, bool micBlocked, bool hintsEnabled, bool tutored, bool outOfCredits, bool completing, bool ended, List<String> suggestions, List<SessionMessage> messages, String subtitle, TurnCap? turnCap, String? micLabel, String? error, bool canRetry
});


@override $TurnCapCopyWith<$Res>? get turnCap;

}
/// @nodoc
class __$VoiceSessionStateCopyWithImpl<$Res>
    implements _$VoiceSessionStateCopyWith<$Res> {
  __$VoiceSessionStateCopyWithImpl(this._self, this._then);

  final _VoiceSessionState _self;
  final $Res Function(_VoiceSessionState) _then;

/// Create a copy of VoiceSessionState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? orb = null,Object? connecting = null,Object? connected = null,Object? micBlocked = null,Object? hintsEnabled = null,Object? tutored = null,Object? outOfCredits = null,Object? completing = null,Object? ended = null,Object? suggestions = null,Object? messages = null,Object? subtitle = null,Object? turnCap = freezed,Object? micLabel = freezed,Object? error = freezed,Object? canRetry = null,}) {
  return _then(_VoiceSessionState(
orb: null == orb ? _self.orb : orb // ignore: cast_nullable_to_non_nullable
as OrbState,connecting: null == connecting ? _self.connecting : connecting // ignore: cast_nullable_to_non_nullable
as bool,connected: null == connected ? _self.connected : connected // ignore: cast_nullable_to_non_nullable
as bool,micBlocked: null == micBlocked ? _self.micBlocked : micBlocked // ignore: cast_nullable_to_non_nullable
as bool,hintsEnabled: null == hintsEnabled ? _self.hintsEnabled : hintsEnabled // ignore: cast_nullable_to_non_nullable
as bool,tutored: null == tutored ? _self.tutored : tutored // ignore: cast_nullable_to_non_nullable
as bool,outOfCredits: null == outOfCredits ? _self.outOfCredits : outOfCredits // ignore: cast_nullable_to_non_nullable
as bool,completing: null == completing ? _self.completing : completing // ignore: cast_nullable_to_non_nullable
as bool,ended: null == ended ? _self.ended : ended // ignore: cast_nullable_to_non_nullable
as bool,suggestions: null == suggestions ? _self._suggestions : suggestions // ignore: cast_nullable_to_non_nullable
as List<String>,messages: null == messages ? _self._messages : messages // ignore: cast_nullable_to_non_nullable
as List<SessionMessage>,subtitle: null == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String,turnCap: freezed == turnCap ? _self.turnCap : turnCap // ignore: cast_nullable_to_non_nullable
as TurnCap?,micLabel: freezed == micLabel ? _self.micLabel : micLabel // ignore: cast_nullable_to_non_nullable
as String?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,canRetry: null == canRetry ? _self.canRetry : canRetry // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of VoiceSessionState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TurnCapCopyWith<$Res>? get turnCap {
    if (_self.turnCap == null) {
    return null;
  }

  return $TurnCapCopyWith<$Res>(_self.turnCap!, (value) {
    return _then(_self.copyWith(turnCap: value));
  });
}
}

// dart format on
