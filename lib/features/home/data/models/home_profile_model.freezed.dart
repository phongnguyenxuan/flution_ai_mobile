// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'home_profile_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$HomeProfileModel {

@JsonKey(name: 'first_name') Object? get firstName; Object? get displayName;/// API trả số thập phân dạng chuỗi
@JsonKey(name: 'target_band_score') Object? get targetBandScore;
/// Create a copy of HomeProfileModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeProfileModelCopyWith<HomeProfileModel> get copyWith => _$HomeProfileModelCopyWithImpl<HomeProfileModel>(this as HomeProfileModel, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeProfileModel&&const DeepCollectionEquality().equals(other.firstName, firstName)&&const DeepCollectionEquality().equals(other.displayName, displayName)&&const DeepCollectionEquality().equals(other.targetBandScore, targetBandScore));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(firstName),const DeepCollectionEquality().hash(displayName),const DeepCollectionEquality().hash(targetBandScore));

@override
String toString() {
  return 'HomeProfileModel(firstName: $firstName, displayName: $displayName, targetBandScore: $targetBandScore)';
}


}

/// @nodoc
abstract mixin class $HomeProfileModelCopyWith<$Res>  {
  factory $HomeProfileModelCopyWith(HomeProfileModel value, $Res Function(HomeProfileModel) _then) = _$HomeProfileModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'first_name') Object? firstName, Object? displayName,@JsonKey(name: 'target_band_score') Object? targetBandScore
});




}
/// @nodoc
class _$HomeProfileModelCopyWithImpl<$Res>
    implements $HomeProfileModelCopyWith<$Res> {
  _$HomeProfileModelCopyWithImpl(this._self, this._then);

  final HomeProfileModel _self;
  final $Res Function(HomeProfileModel) _then;

/// Create a copy of HomeProfileModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? firstName = freezed,Object? displayName = freezed,Object? targetBandScore = freezed,}) {
  return _then(_self.copyWith(
firstName: freezed == firstName ? _self.firstName : firstName ,displayName: freezed == displayName ? _self.displayName : displayName ,targetBandScore: freezed == targetBandScore ? _self.targetBandScore : targetBandScore ,
  ));
}

}


/// Adds pattern-matching-related methods to [HomeProfileModel].
extension HomeProfileModelPatterns on HomeProfileModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HomeProfileModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HomeProfileModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HomeProfileModel value)  $default,){
final _that = this;
switch (_that) {
case _HomeProfileModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HomeProfileModel value)?  $default,){
final _that = this;
switch (_that) {
case _HomeProfileModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'first_name')  Object? firstName,  Object? displayName, @JsonKey(name: 'target_band_score')  Object? targetBandScore)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HomeProfileModel() when $default != null:
return $default(_that.firstName,_that.displayName,_that.targetBandScore);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'first_name')  Object? firstName,  Object? displayName, @JsonKey(name: 'target_band_score')  Object? targetBandScore)  $default,) {final _that = this;
switch (_that) {
case _HomeProfileModel():
return $default(_that.firstName,_that.displayName,_that.targetBandScore);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'first_name')  Object? firstName,  Object? displayName, @JsonKey(name: 'target_band_score')  Object? targetBandScore)?  $default,) {final _that = this;
switch (_that) {
case _HomeProfileModel() when $default != null:
return $default(_that.firstName,_that.displayName,_that.targetBandScore);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createToJson: false)

class _HomeProfileModel extends HomeProfileModel {
  const _HomeProfileModel({@JsonKey(name: 'first_name') this.firstName, this.displayName, @JsonKey(name: 'target_band_score') this.targetBandScore}): super._();
  factory _HomeProfileModel.fromJson(Map<String, dynamic> json) => _$HomeProfileModelFromJson(json);

@override@JsonKey(name: 'first_name') final  Object? firstName;
@override final  Object? displayName;
/// API trả số thập phân dạng chuỗi
@override@JsonKey(name: 'target_band_score') final  Object? targetBandScore;

/// Create a copy of HomeProfileModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HomeProfileModelCopyWith<_HomeProfileModel> get copyWith => __$HomeProfileModelCopyWithImpl<_HomeProfileModel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HomeProfileModel&&const DeepCollectionEquality().equals(other.firstName, firstName)&&const DeepCollectionEquality().equals(other.displayName, displayName)&&const DeepCollectionEquality().equals(other.targetBandScore, targetBandScore));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(firstName),const DeepCollectionEquality().hash(displayName),const DeepCollectionEquality().hash(targetBandScore));

@override
String toString() {
  return 'HomeProfileModel(firstName: $firstName, displayName: $displayName, targetBandScore: $targetBandScore)';
}


}

/// @nodoc
abstract mixin class _$HomeProfileModelCopyWith<$Res> implements $HomeProfileModelCopyWith<$Res> {
  factory _$HomeProfileModelCopyWith(_HomeProfileModel value, $Res Function(_HomeProfileModel) _then) = __$HomeProfileModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'first_name') Object? firstName, Object? displayName,@JsonKey(name: 'target_band_score') Object? targetBandScore
});




}
/// @nodoc
class __$HomeProfileModelCopyWithImpl<$Res>
    implements _$HomeProfileModelCopyWith<$Res> {
  __$HomeProfileModelCopyWithImpl(this._self, this._then);

  final _HomeProfileModel _self;
  final $Res Function(_HomeProfileModel) _then;

/// Create a copy of HomeProfileModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? firstName = freezed,Object? displayName = freezed,Object? targetBandScore = freezed,}) {
  return _then(_HomeProfileModel(
firstName: freezed == firstName ? _self.firstName : firstName ,displayName: freezed == displayName ? _self.displayName : displayName ,targetBandScore: freezed == targetBandScore ? _self.targetBandScore : targetBandScore ,
  ));
}


}

// dart format on
