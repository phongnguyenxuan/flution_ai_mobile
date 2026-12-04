// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ielts_entities.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Forecast {

/// Ví dụ `Q4 2026`
 String get quarter; int get questionCount;
/// Create a copy of Forecast
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ForecastCopyWith<Forecast> get copyWith => _$ForecastCopyWithImpl<Forecast>(this as Forecast, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Forecast&&(identical(other.quarter, quarter) || other.quarter == quarter)&&(identical(other.questionCount, questionCount) || other.questionCount == questionCount));
}


@override
int get hashCode => Object.hash(runtimeType,quarter,questionCount);

@override
String toString() {
  return 'Forecast(quarter: $quarter, questionCount: $questionCount)';
}


}

/// @nodoc
abstract mixin class $ForecastCopyWith<$Res>  {
  factory $ForecastCopyWith(Forecast value, $Res Function(Forecast) _then) = _$ForecastCopyWithImpl;
@useResult
$Res call({
 String quarter, int questionCount
});




}
/// @nodoc
class _$ForecastCopyWithImpl<$Res>
    implements $ForecastCopyWith<$Res> {
  _$ForecastCopyWithImpl(this._self, this._then);

  final Forecast _self;
  final $Res Function(Forecast) _then;

/// Create a copy of Forecast
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? quarter = null,Object? questionCount = null,}) {
  return _then(_self.copyWith(
quarter: null == quarter ? _self.quarter : quarter // ignore: cast_nullable_to_non_nullable
as String,questionCount: null == questionCount ? _self.questionCount : questionCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [Forecast].
extension ForecastPatterns on Forecast {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Forecast value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Forecast() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Forecast value)  $default,){
final _that = this;
switch (_that) {
case _Forecast():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Forecast value)?  $default,){
final _that = this;
switch (_that) {
case _Forecast() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String quarter,  int questionCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Forecast() when $default != null:
return $default(_that.quarter,_that.questionCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String quarter,  int questionCount)  $default,) {final _that = this;
switch (_that) {
case _Forecast():
return $default(_that.quarter,_that.questionCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String quarter,  int questionCount)?  $default,) {final _that = this;
switch (_that) {
case _Forecast() when $default != null:
return $default(_that.quarter,_that.questionCount);case _:
  return null;

}
}

}

/// @nodoc


class _Forecast implements Forecast {
  const _Forecast({required this.quarter, this.questionCount = 0});
  

/// Ví dụ `Q4 2026`
@override final  String quarter;
@override@JsonKey() final  int questionCount;

/// Create a copy of Forecast
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ForecastCopyWith<_Forecast> get copyWith => __$ForecastCopyWithImpl<_Forecast>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Forecast&&(identical(other.quarter, quarter) || other.quarter == quarter)&&(identical(other.questionCount, questionCount) || other.questionCount == questionCount));
}


@override
int get hashCode => Object.hash(runtimeType,quarter,questionCount);

@override
String toString() {
  return 'Forecast(quarter: $quarter, questionCount: $questionCount)';
}


}

/// @nodoc
abstract mixin class _$ForecastCopyWith<$Res> implements $ForecastCopyWith<$Res> {
  factory _$ForecastCopyWith(_Forecast value, $Res Function(_Forecast) _then) = __$ForecastCopyWithImpl;
@override @useResult
$Res call({
 String quarter, int questionCount
});




}
/// @nodoc
class __$ForecastCopyWithImpl<$Res>
    implements _$ForecastCopyWith<$Res> {
  __$ForecastCopyWithImpl(this._self, this._then);

  final _Forecast _self;
  final $Res Function(_Forecast) _then;

/// Create a copy of Forecast
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? quarter = null,Object? questionCount = null,}) {
  return _then(_Forecast(
quarter: null == quarter ? _self.quarter : quarter // ignore: cast_nullable_to_non_nullable
as String,questionCount: null == questionCount ? _self.questionCount : questionCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$DuelsSummary {

 int get total;/// Đối thủ không trùng tên
 List<Challenger> get challengers;
/// Create a copy of DuelsSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DuelsSummaryCopyWith<DuelsSummary> get copyWith => _$DuelsSummaryCopyWithImpl<DuelsSummary>(this as DuelsSummary, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DuelsSummary&&(identical(other.total, total) || other.total == total)&&const DeepCollectionEquality().equals(other.challengers, challengers));
}


@override
int get hashCode => Object.hash(runtimeType,total,const DeepCollectionEquality().hash(challengers));

@override
String toString() {
  return 'DuelsSummary(total: $total, challengers: $challengers)';
}


}

/// @nodoc
abstract mixin class $DuelsSummaryCopyWith<$Res>  {
  factory $DuelsSummaryCopyWith(DuelsSummary value, $Res Function(DuelsSummary) _then) = _$DuelsSummaryCopyWithImpl;
@useResult
$Res call({
 int total, List<Challenger> challengers
});




}
/// @nodoc
class _$DuelsSummaryCopyWithImpl<$Res>
    implements $DuelsSummaryCopyWith<$Res> {
  _$DuelsSummaryCopyWithImpl(this._self, this._then);

  final DuelsSummary _self;
  final $Res Function(DuelsSummary) _then;

/// Create a copy of DuelsSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? total = null,Object? challengers = null,}) {
  return _then(_self.copyWith(
total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,challengers: null == challengers ? _self.challengers : challengers // ignore: cast_nullable_to_non_nullable
as List<Challenger>,
  ));
}

}


/// Adds pattern-matching-related methods to [DuelsSummary].
extension DuelsSummaryPatterns on DuelsSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DuelsSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DuelsSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DuelsSummary value)  $default,){
final _that = this;
switch (_that) {
case _DuelsSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DuelsSummary value)?  $default,){
final _that = this;
switch (_that) {
case _DuelsSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int total,  List<Challenger> challengers)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DuelsSummary() when $default != null:
return $default(_that.total,_that.challengers);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int total,  List<Challenger> challengers)  $default,) {final _that = this;
switch (_that) {
case _DuelsSummary():
return $default(_that.total,_that.challengers);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int total,  List<Challenger> challengers)?  $default,) {final _that = this;
switch (_that) {
case _DuelsSummary() when $default != null:
return $default(_that.total,_that.challengers);case _:
  return null;

}
}

}

/// @nodoc


class _DuelsSummary implements DuelsSummary {
  const _DuelsSummary({this.total = 0, final  List<Challenger> challengers = const []}): _challengers = challengers;
  

@override@JsonKey() final  int total;
/// Đối thủ không trùng tên
 final  List<Challenger> _challengers;
/// Đối thủ không trùng tên
@override@JsonKey() List<Challenger> get challengers {
  if (_challengers is EqualUnmodifiableListView) return _challengers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_challengers);
}


/// Create a copy of DuelsSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DuelsSummaryCopyWith<_DuelsSummary> get copyWith => __$DuelsSummaryCopyWithImpl<_DuelsSummary>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DuelsSummary&&(identical(other.total, total) || other.total == total)&&const DeepCollectionEquality().equals(other._challengers, _challengers));
}


@override
int get hashCode => Object.hash(runtimeType,total,const DeepCollectionEquality().hash(_challengers));

@override
String toString() {
  return 'DuelsSummary(total: $total, challengers: $challengers)';
}


}

/// @nodoc
abstract mixin class _$DuelsSummaryCopyWith<$Res> implements $DuelsSummaryCopyWith<$Res> {
  factory _$DuelsSummaryCopyWith(_DuelsSummary value, $Res Function(_DuelsSummary) _then) = __$DuelsSummaryCopyWithImpl;
@override @useResult
$Res call({
 int total, List<Challenger> challengers
});




}
/// @nodoc
class __$DuelsSummaryCopyWithImpl<$Res>
    implements _$DuelsSummaryCopyWith<$Res> {
  __$DuelsSummaryCopyWithImpl(this._self, this._then);

  final _DuelsSummary _self;
  final $Res Function(_DuelsSummary) _then;

/// Create a copy of DuelsSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? total = null,Object? challengers = null,}) {
  return _then(_DuelsSummary(
total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,challengers: null == challengers ? _self._challengers : challengers // ignore: cast_nullable_to_non_nullable
as List<Challenger>,
  ));
}


}

/// @nodoc
mixin _$IeltsHub {

/// Giữ dạng chữ như API trả, web cũng hiện nguyên như vậy
 String? get targetBand;/// `null` khi không có đợt nào hoặc tải lỗi
 Forecast? get forecast; DuelsSummary? get duels;
/// Create a copy of IeltsHub
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$IeltsHubCopyWith<IeltsHub> get copyWith => _$IeltsHubCopyWithImpl<IeltsHub>(this as IeltsHub, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is IeltsHub&&(identical(other.targetBand, targetBand) || other.targetBand == targetBand)&&(identical(other.forecast, forecast) || other.forecast == forecast)&&(identical(other.duels, duels) || other.duels == duels));
}


@override
int get hashCode => Object.hash(runtimeType,targetBand,forecast,duels);

@override
String toString() {
  return 'IeltsHub(targetBand: $targetBand, forecast: $forecast, duels: $duels)';
}


}

/// @nodoc
abstract mixin class $IeltsHubCopyWith<$Res>  {
  factory $IeltsHubCopyWith(IeltsHub value, $Res Function(IeltsHub) _then) = _$IeltsHubCopyWithImpl;
@useResult
$Res call({
 String? targetBand, Forecast? forecast, DuelsSummary? duels
});


$ForecastCopyWith<$Res>? get forecast;$DuelsSummaryCopyWith<$Res>? get duels;

}
/// @nodoc
class _$IeltsHubCopyWithImpl<$Res>
    implements $IeltsHubCopyWith<$Res> {
  _$IeltsHubCopyWithImpl(this._self, this._then);

  final IeltsHub _self;
  final $Res Function(IeltsHub) _then;

/// Create a copy of IeltsHub
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? targetBand = freezed,Object? forecast = freezed,Object? duels = freezed,}) {
  return _then(_self.copyWith(
targetBand: freezed == targetBand ? _self.targetBand : targetBand // ignore: cast_nullable_to_non_nullable
as String?,forecast: freezed == forecast ? _self.forecast : forecast // ignore: cast_nullable_to_non_nullable
as Forecast?,duels: freezed == duels ? _self.duels : duels // ignore: cast_nullable_to_non_nullable
as DuelsSummary?,
  ));
}
/// Create a copy of IeltsHub
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ForecastCopyWith<$Res>? get forecast {
    if (_self.forecast == null) {
    return null;
  }

  return $ForecastCopyWith<$Res>(_self.forecast!, (value) {
    return _then(_self.copyWith(forecast: value));
  });
}/// Create a copy of IeltsHub
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DuelsSummaryCopyWith<$Res>? get duels {
    if (_self.duels == null) {
    return null;
  }

  return $DuelsSummaryCopyWith<$Res>(_self.duels!, (value) {
    return _then(_self.copyWith(duels: value));
  });
}
}


/// Adds pattern-matching-related methods to [IeltsHub].
extension IeltsHubPatterns on IeltsHub {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _IeltsHub value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _IeltsHub() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _IeltsHub value)  $default,){
final _that = this;
switch (_that) {
case _IeltsHub():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _IeltsHub value)?  $default,){
final _that = this;
switch (_that) {
case _IeltsHub() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? targetBand,  Forecast? forecast,  DuelsSummary? duels)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _IeltsHub() when $default != null:
return $default(_that.targetBand,_that.forecast,_that.duels);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? targetBand,  Forecast? forecast,  DuelsSummary? duels)  $default,) {final _that = this;
switch (_that) {
case _IeltsHub():
return $default(_that.targetBand,_that.forecast,_that.duels);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? targetBand,  Forecast? forecast,  DuelsSummary? duels)?  $default,) {final _that = this;
switch (_that) {
case _IeltsHub() when $default != null:
return $default(_that.targetBand,_that.forecast,_that.duels);case _:
  return null;

}
}

}

/// @nodoc


class _IeltsHub implements IeltsHub {
  const _IeltsHub({this.targetBand, this.forecast, this.duels});
  

/// Giữ dạng chữ như API trả, web cũng hiện nguyên như vậy
@override final  String? targetBand;
/// `null` khi không có đợt nào hoặc tải lỗi
@override final  Forecast? forecast;
@override final  DuelsSummary? duels;

/// Create a copy of IeltsHub
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$IeltsHubCopyWith<_IeltsHub> get copyWith => __$IeltsHubCopyWithImpl<_IeltsHub>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _IeltsHub&&(identical(other.targetBand, targetBand) || other.targetBand == targetBand)&&(identical(other.forecast, forecast) || other.forecast == forecast)&&(identical(other.duels, duels) || other.duels == duels));
}


@override
int get hashCode => Object.hash(runtimeType,targetBand,forecast,duels);

@override
String toString() {
  return 'IeltsHub(targetBand: $targetBand, forecast: $forecast, duels: $duels)';
}


}

/// @nodoc
abstract mixin class _$IeltsHubCopyWith<$Res> implements $IeltsHubCopyWith<$Res> {
  factory _$IeltsHubCopyWith(_IeltsHub value, $Res Function(_IeltsHub) _then) = __$IeltsHubCopyWithImpl;
@override @useResult
$Res call({
 String? targetBand, Forecast? forecast, DuelsSummary? duels
});


@override $ForecastCopyWith<$Res>? get forecast;@override $DuelsSummaryCopyWith<$Res>? get duels;

}
/// @nodoc
class __$IeltsHubCopyWithImpl<$Res>
    implements _$IeltsHubCopyWith<$Res> {
  __$IeltsHubCopyWithImpl(this._self, this._then);

  final _IeltsHub _self;
  final $Res Function(_IeltsHub) _then;

/// Create a copy of IeltsHub
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? targetBand = freezed,Object? forecast = freezed,Object? duels = freezed,}) {
  return _then(_IeltsHub(
targetBand: freezed == targetBand ? _self.targetBand : targetBand // ignore: cast_nullable_to_non_nullable
as String?,forecast: freezed == forecast ? _self.forecast : forecast // ignore: cast_nullable_to_non_nullable
as Forecast?,duels: freezed == duels ? _self.duels : duels // ignore: cast_nullable_to_non_nullable
as DuelsSummary?,
  ));
}

/// Create a copy of IeltsHub
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ForecastCopyWith<$Res>? get forecast {
    if (_self.forecast == null) {
    return null;
  }

  return $ForecastCopyWith<$Res>(_self.forecast!, (value) {
    return _then(_self.copyWith(forecast: value));
  });
}/// Create a copy of IeltsHub
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DuelsSummaryCopyWith<$Res>? get duels {
    if (_self.duels == null) {
    return null;
  }

  return $DuelsSummaryCopyWith<$Res>(_self.duels!, (value) {
    return _then(_self.copyWith(duels: value));
  });
}
}

// dart format on
