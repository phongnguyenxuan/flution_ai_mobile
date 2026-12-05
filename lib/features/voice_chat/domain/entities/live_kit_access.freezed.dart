// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'live_kit_access.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LiveKitAccess {

 String get url; String get token;
/// Create a copy of LiveKitAccess
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LiveKitAccessCopyWith<LiveKitAccess> get copyWith => _$LiveKitAccessCopyWithImpl<LiveKitAccess>(this as LiveKitAccess, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LiveKitAccess&&(identical(other.url, url) || other.url == url)&&(identical(other.token, token) || other.token == token));
}


@override
int get hashCode => Object.hash(runtimeType,url,token);

@override
String toString() {
  return 'LiveKitAccess(url: $url, token: $token)';
}


}

/// @nodoc
abstract mixin class $LiveKitAccessCopyWith<$Res>  {
  factory $LiveKitAccessCopyWith(LiveKitAccess value, $Res Function(LiveKitAccess) _then) = _$LiveKitAccessCopyWithImpl;
@useResult
$Res call({
 String url, String token
});




}
/// @nodoc
class _$LiveKitAccessCopyWithImpl<$Res>
    implements $LiveKitAccessCopyWith<$Res> {
  _$LiveKitAccessCopyWithImpl(this._self, this._then);

  final LiveKitAccess _self;
  final $Res Function(LiveKitAccess) _then;

/// Create a copy of LiveKitAccess
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? url = null,Object? token = null,}) {
  return _then(_self.copyWith(
url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [LiveKitAccess].
extension LiveKitAccessPatterns on LiveKitAccess {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LiveKitAccess value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LiveKitAccess() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LiveKitAccess value)  $default,){
final _that = this;
switch (_that) {
case _LiveKitAccess():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LiveKitAccess value)?  $default,){
final _that = this;
switch (_that) {
case _LiveKitAccess() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String url,  String token)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LiveKitAccess() when $default != null:
return $default(_that.url,_that.token);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String url,  String token)  $default,) {final _that = this;
switch (_that) {
case _LiveKitAccess():
return $default(_that.url,_that.token);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String url,  String token)?  $default,) {final _that = this;
switch (_that) {
case _LiveKitAccess() when $default != null:
return $default(_that.url,_that.token);case _:
  return null;

}
}

}

/// @nodoc


class _LiveKitAccess implements LiveKitAccess {
  const _LiveKitAccess({required this.url, required this.token});
  

@override final  String url;
@override final  String token;

/// Create a copy of LiveKitAccess
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LiveKitAccessCopyWith<_LiveKitAccess> get copyWith => __$LiveKitAccessCopyWithImpl<_LiveKitAccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LiveKitAccess&&(identical(other.url, url) || other.url == url)&&(identical(other.token, token) || other.token == token));
}


@override
int get hashCode => Object.hash(runtimeType,url,token);

@override
String toString() {
  return 'LiveKitAccess(url: $url, token: $token)';
}


}

/// @nodoc
abstract mixin class _$LiveKitAccessCopyWith<$Res> implements $LiveKitAccessCopyWith<$Res> {
  factory _$LiveKitAccessCopyWith(_LiveKitAccess value, $Res Function(_LiveKitAccess) _then) = __$LiveKitAccessCopyWithImpl;
@override @useResult
$Res call({
 String url, String token
});




}
/// @nodoc
class __$LiveKitAccessCopyWithImpl<$Res>
    implements _$LiveKitAccessCopyWith<$Res> {
  __$LiveKitAccessCopyWithImpl(this._self, this._then);

  final _LiveKitAccess _self;
  final $Res Function(_LiveKitAccess) _then;

/// Create a copy of LiveKitAccess
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? url = null,Object? token = null,}) {
  return _then(_LiveKitAccess(
url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
