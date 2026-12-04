// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'today_pick.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TodayPick {

/// Đã luyện xong hôm nay
 bool get isDone; TodayAction? get action;/// Gợi ý đổi sang hoạt động khác ("Rather write today?")
 TodayAction? get switchAction;/// Tiến độ tới mục tiêu band, `null` nếu server không trả
 BandProgress? get band;
/// Create a copy of TodayPick
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TodayPickCopyWith<TodayPick> get copyWith => _$TodayPickCopyWithImpl<TodayPick>(this as TodayPick, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TodayPick&&(identical(other.isDone, isDone) || other.isDone == isDone)&&(identical(other.action, action) || other.action == action)&&(identical(other.switchAction, switchAction) || other.switchAction == switchAction)&&(identical(other.band, band) || other.band == band));
}


@override
int get hashCode => Object.hash(runtimeType,isDone,action,switchAction,band);

@override
String toString() {
  return 'TodayPick(isDone: $isDone, action: $action, switchAction: $switchAction, band: $band)';
}


}

/// @nodoc
abstract mixin class $TodayPickCopyWith<$Res>  {
  factory $TodayPickCopyWith(TodayPick value, $Res Function(TodayPick) _then) = _$TodayPickCopyWithImpl;
@useResult
$Res call({
 bool isDone, TodayAction? action, TodayAction? switchAction, BandProgress? band
});


$TodayActionCopyWith<$Res>? get action;$TodayActionCopyWith<$Res>? get switchAction;$BandProgressCopyWith<$Res>? get band;

}
/// @nodoc
class _$TodayPickCopyWithImpl<$Res>
    implements $TodayPickCopyWith<$Res> {
  _$TodayPickCopyWithImpl(this._self, this._then);

  final TodayPick _self;
  final $Res Function(TodayPick) _then;

/// Create a copy of TodayPick
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isDone = null,Object? action = freezed,Object? switchAction = freezed,Object? band = freezed,}) {
  return _then(_self.copyWith(
isDone: null == isDone ? _self.isDone : isDone // ignore: cast_nullable_to_non_nullable
as bool,action: freezed == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as TodayAction?,switchAction: freezed == switchAction ? _self.switchAction : switchAction // ignore: cast_nullable_to_non_nullable
as TodayAction?,band: freezed == band ? _self.band : band // ignore: cast_nullable_to_non_nullable
as BandProgress?,
  ));
}
/// Create a copy of TodayPick
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TodayActionCopyWith<$Res>? get action {
    if (_self.action == null) {
    return null;
  }

  return $TodayActionCopyWith<$Res>(_self.action!, (value) {
    return _then(_self.copyWith(action: value));
  });
}/// Create a copy of TodayPick
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TodayActionCopyWith<$Res>? get switchAction {
    if (_self.switchAction == null) {
    return null;
  }

  return $TodayActionCopyWith<$Res>(_self.switchAction!, (value) {
    return _then(_self.copyWith(switchAction: value));
  });
}/// Create a copy of TodayPick
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BandProgressCopyWith<$Res>? get band {
    if (_self.band == null) {
    return null;
  }

  return $BandProgressCopyWith<$Res>(_self.band!, (value) {
    return _then(_self.copyWith(band: value));
  });
}
}


/// Adds pattern-matching-related methods to [TodayPick].
extension TodayPickPatterns on TodayPick {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TodayPick value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TodayPick() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TodayPick value)  $default,){
final _that = this;
switch (_that) {
case _TodayPick():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TodayPick value)?  $default,){
final _that = this;
switch (_that) {
case _TodayPick() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isDone,  TodayAction? action,  TodayAction? switchAction,  BandProgress? band)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TodayPick() when $default != null:
return $default(_that.isDone,_that.action,_that.switchAction,_that.band);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isDone,  TodayAction? action,  TodayAction? switchAction,  BandProgress? band)  $default,) {final _that = this;
switch (_that) {
case _TodayPick():
return $default(_that.isDone,_that.action,_that.switchAction,_that.band);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isDone,  TodayAction? action,  TodayAction? switchAction,  BandProgress? band)?  $default,) {final _that = this;
switch (_that) {
case _TodayPick() when $default != null:
return $default(_that.isDone,_that.action,_that.switchAction,_that.band);case _:
  return null;

}
}

}

/// @nodoc


class _TodayPick implements TodayPick {
  const _TodayPick({this.isDone = false, this.action, this.switchAction, this.band});
  

/// Đã luyện xong hôm nay
@override@JsonKey() final  bool isDone;
@override final  TodayAction? action;
/// Gợi ý đổi sang hoạt động khác ("Rather write today?")
@override final  TodayAction? switchAction;
/// Tiến độ tới mục tiêu band, `null` nếu server không trả
@override final  BandProgress? band;

/// Create a copy of TodayPick
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TodayPickCopyWith<_TodayPick> get copyWith => __$TodayPickCopyWithImpl<_TodayPick>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TodayPick&&(identical(other.isDone, isDone) || other.isDone == isDone)&&(identical(other.action, action) || other.action == action)&&(identical(other.switchAction, switchAction) || other.switchAction == switchAction)&&(identical(other.band, band) || other.band == band));
}


@override
int get hashCode => Object.hash(runtimeType,isDone,action,switchAction,band);

@override
String toString() {
  return 'TodayPick(isDone: $isDone, action: $action, switchAction: $switchAction, band: $band)';
}


}

/// @nodoc
abstract mixin class _$TodayPickCopyWith<$Res> implements $TodayPickCopyWith<$Res> {
  factory _$TodayPickCopyWith(_TodayPick value, $Res Function(_TodayPick) _then) = __$TodayPickCopyWithImpl;
@override @useResult
$Res call({
 bool isDone, TodayAction? action, TodayAction? switchAction, BandProgress? band
});


@override $TodayActionCopyWith<$Res>? get action;@override $TodayActionCopyWith<$Res>? get switchAction;@override $BandProgressCopyWith<$Res>? get band;

}
/// @nodoc
class __$TodayPickCopyWithImpl<$Res>
    implements _$TodayPickCopyWith<$Res> {
  __$TodayPickCopyWithImpl(this._self, this._then);

  final _TodayPick _self;
  final $Res Function(_TodayPick) _then;

/// Create a copy of TodayPick
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isDone = null,Object? action = freezed,Object? switchAction = freezed,Object? band = freezed,}) {
  return _then(_TodayPick(
isDone: null == isDone ? _self.isDone : isDone // ignore: cast_nullable_to_non_nullable
as bool,action: freezed == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as TodayAction?,switchAction: freezed == switchAction ? _self.switchAction : switchAction // ignore: cast_nullable_to_non_nullable
as TodayAction?,band: freezed == band ? _self.band : band // ignore: cast_nullable_to_non_nullable
as BandProgress?,
  ));
}

/// Create a copy of TodayPick
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TodayActionCopyWith<$Res>? get action {
    if (_self.action == null) {
    return null;
  }

  return $TodayActionCopyWith<$Res>(_self.action!, (value) {
    return _then(_self.copyWith(action: value));
  });
}/// Create a copy of TodayPick
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TodayActionCopyWith<$Res>? get switchAction {
    if (_self.switchAction == null) {
    return null;
  }

  return $TodayActionCopyWith<$Res>(_self.switchAction!, (value) {
    return _then(_self.copyWith(switchAction: value));
  });
}/// Create a copy of TodayPick
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BandProgressCopyWith<$Res>? get band {
    if (_self.band == null) {
    return null;
  }

  return $BandProgressCopyWith<$Res>(_self.band!, (value) {
    return _then(_self.copyWith(band: value));
  });
}
}

// dart format on
