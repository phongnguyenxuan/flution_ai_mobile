// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'writing_draft_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WritingSessionsModel {

/// Chỉ cần `status`, phần tử không phải object thì bỏ qua
 List<Object?> get data;
/// Create a copy of WritingSessionsModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WritingSessionsModelCopyWith<WritingSessionsModel> get copyWith => _$WritingSessionsModelCopyWithImpl<WritingSessionsModel>(this as WritingSessionsModel, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WritingSessionsModel&&const DeepCollectionEquality().equals(other.data, data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data));

@override
String toString() {
  return 'WritingSessionsModel(data: $data)';
}


}

/// @nodoc
abstract mixin class $WritingSessionsModelCopyWith<$Res>  {
  factory $WritingSessionsModelCopyWith(WritingSessionsModel value, $Res Function(WritingSessionsModel) _then) = _$WritingSessionsModelCopyWithImpl;
@useResult
$Res call({
 List<Object?> data
});




}
/// @nodoc
class _$WritingSessionsModelCopyWithImpl<$Res>
    implements $WritingSessionsModelCopyWith<$Res> {
  _$WritingSessionsModelCopyWithImpl(this._self, this._then);

  final WritingSessionsModel _self;
  final $Res Function(WritingSessionsModel) _then;

/// Create a copy of WritingSessionsModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? data = null,}) {
  return _then(_self.copyWith(
data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as List<Object?>,
  ));
}

}


/// Adds pattern-matching-related methods to [WritingSessionsModel].
extension WritingSessionsModelPatterns on WritingSessionsModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WritingSessionsModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WritingSessionsModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WritingSessionsModel value)  $default,){
final _that = this;
switch (_that) {
case _WritingSessionsModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WritingSessionsModel value)?  $default,){
final _that = this;
switch (_that) {
case _WritingSessionsModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Object?> data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WritingSessionsModel() when $default != null:
return $default(_that.data);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Object?> data)  $default,) {final _that = this;
switch (_that) {
case _WritingSessionsModel():
return $default(_that.data);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Object?> data)?  $default,) {final _that = this;
switch (_that) {
case _WritingSessionsModel() when $default != null:
return $default(_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createToJson: false)

class _WritingSessionsModel extends WritingSessionsModel {
  const _WritingSessionsModel({final  List<Object?> data = const []}): _data = data,super._();
  factory _WritingSessionsModel.fromJson(Map<String, dynamic> json) => _$WritingSessionsModelFromJson(json);

/// Chỉ cần `status`, phần tử không phải object thì bỏ qua
 final  List<Object?> _data;
/// Chỉ cần `status`, phần tử không phải object thì bỏ qua
@override@JsonKey() List<Object?> get data {
  if (_data is EqualUnmodifiableListView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_data);
}


/// Create a copy of WritingSessionsModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WritingSessionsModelCopyWith<_WritingSessionsModel> get copyWith => __$WritingSessionsModelCopyWithImpl<_WritingSessionsModel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WritingSessionsModel&&const DeepCollectionEquality().equals(other._data, _data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_data));

@override
String toString() {
  return 'WritingSessionsModel(data: $data)';
}


}

/// @nodoc
abstract mixin class _$WritingSessionsModelCopyWith<$Res> implements $WritingSessionsModelCopyWith<$Res> {
  factory _$WritingSessionsModelCopyWith(_WritingSessionsModel value, $Res Function(_WritingSessionsModel) _then) = __$WritingSessionsModelCopyWithImpl;
@override @useResult
$Res call({
 List<Object?> data
});




}
/// @nodoc
class __$WritingSessionsModelCopyWithImpl<$Res>
    implements _$WritingSessionsModelCopyWith<$Res> {
  __$WritingSessionsModelCopyWithImpl(this._self, this._then);

  final _WritingSessionsModel _self;
  final $Res Function(_WritingSessionsModel) _then;

/// Create a copy of WritingSessionsModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? data = null,}) {
  return _then(_WritingSessionsModel(
data: null == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as List<Object?>,
  ));
}


}

// dart format on
