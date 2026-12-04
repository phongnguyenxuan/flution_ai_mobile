// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'recent_attempt_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RecentAttemptModel {

@JsonKey(name: 'question_text') String get question;@JsonKey(name: 'topic_name') String? get topic; Object? get part;@JsonKey(name: 'estimated_band') num? get band;@JsonKey(name: 'created_at') Object? get createdAt;
/// Create a copy of RecentAttemptModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecentAttemptModelCopyWith<RecentAttemptModel> get copyWith => _$RecentAttemptModelCopyWithImpl<RecentAttemptModel>(this as RecentAttemptModel, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RecentAttemptModel&&(identical(other.question, question) || other.question == question)&&(identical(other.topic, topic) || other.topic == topic)&&const DeepCollectionEquality().equals(other.part, part)&&(identical(other.band, band) || other.band == band)&&const DeepCollectionEquality().equals(other.createdAt, createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,question,topic,const DeepCollectionEquality().hash(part),band,const DeepCollectionEquality().hash(createdAt));

@override
String toString() {
  return 'RecentAttemptModel(question: $question, topic: $topic, part: $part, band: $band, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $RecentAttemptModelCopyWith<$Res>  {
  factory $RecentAttemptModelCopyWith(RecentAttemptModel value, $Res Function(RecentAttemptModel) _then) = _$RecentAttemptModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'question_text') String question,@JsonKey(name: 'topic_name') String? topic, Object? part,@JsonKey(name: 'estimated_band') num? band,@JsonKey(name: 'created_at') Object? createdAt
});




}
/// @nodoc
class _$RecentAttemptModelCopyWithImpl<$Res>
    implements $RecentAttemptModelCopyWith<$Res> {
  _$RecentAttemptModelCopyWithImpl(this._self, this._then);

  final RecentAttemptModel _self;
  final $Res Function(RecentAttemptModel) _then;

/// Create a copy of RecentAttemptModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? question = null,Object? topic = freezed,Object? part = freezed,Object? band = freezed,Object? createdAt = freezed,}) {
  return _then(_self.copyWith(
question: null == question ? _self.question : question // ignore: cast_nullable_to_non_nullable
as String,topic: freezed == topic ? _self.topic : topic // ignore: cast_nullable_to_non_nullable
as String?,part: freezed == part ? _self.part : part ,band: freezed == band ? _self.band : band // ignore: cast_nullable_to_non_nullable
as num?,createdAt: freezed == createdAt ? _self.createdAt : createdAt ,
  ));
}

}


/// Adds pattern-matching-related methods to [RecentAttemptModel].
extension RecentAttemptModelPatterns on RecentAttemptModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RecentAttemptModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RecentAttemptModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RecentAttemptModel value)  $default,){
final _that = this;
switch (_that) {
case _RecentAttemptModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RecentAttemptModel value)?  $default,){
final _that = this;
switch (_that) {
case _RecentAttemptModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'question_text')  String question, @JsonKey(name: 'topic_name')  String? topic,  Object? part, @JsonKey(name: 'estimated_band')  num? band, @JsonKey(name: 'created_at')  Object? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RecentAttemptModel() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'question_text')  String question, @JsonKey(name: 'topic_name')  String? topic,  Object? part, @JsonKey(name: 'estimated_band')  num? band, @JsonKey(name: 'created_at')  Object? createdAt)  $default,) {final _that = this;
switch (_that) {
case _RecentAttemptModel():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'question_text')  String question, @JsonKey(name: 'topic_name')  String? topic,  Object? part, @JsonKey(name: 'estimated_band')  num? band, @JsonKey(name: 'created_at')  Object? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _RecentAttemptModel() when $default != null:
return $default(_that.question,_that.topic,_that.part,_that.band,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createToJson: false)

class _RecentAttemptModel extends RecentAttemptModel {
  const _RecentAttemptModel({@JsonKey(name: 'question_text') this.question = '', @JsonKey(name: 'topic_name') this.topic, this.part, @JsonKey(name: 'estimated_band') this.band, @JsonKey(name: 'created_at') this.createdAt}): super._();
  factory _RecentAttemptModel.fromJson(Map<String, dynamic> json) => _$RecentAttemptModelFromJson(json);

@override@JsonKey(name: 'question_text') final  String question;
@override@JsonKey(name: 'topic_name') final  String? topic;
@override final  Object? part;
@override@JsonKey(name: 'estimated_band') final  num? band;
@override@JsonKey(name: 'created_at') final  Object? createdAt;

/// Create a copy of RecentAttemptModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecentAttemptModelCopyWith<_RecentAttemptModel> get copyWith => __$RecentAttemptModelCopyWithImpl<_RecentAttemptModel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RecentAttemptModel&&(identical(other.question, question) || other.question == question)&&(identical(other.topic, topic) || other.topic == topic)&&const DeepCollectionEquality().equals(other.part, part)&&(identical(other.band, band) || other.band == band)&&const DeepCollectionEquality().equals(other.createdAt, createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,question,topic,const DeepCollectionEquality().hash(part),band,const DeepCollectionEquality().hash(createdAt));

@override
String toString() {
  return 'RecentAttemptModel(question: $question, topic: $topic, part: $part, band: $band, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$RecentAttemptModelCopyWith<$Res> implements $RecentAttemptModelCopyWith<$Res> {
  factory _$RecentAttemptModelCopyWith(_RecentAttemptModel value, $Res Function(_RecentAttemptModel) _then) = __$RecentAttemptModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'question_text') String question,@JsonKey(name: 'topic_name') String? topic, Object? part,@JsonKey(name: 'estimated_band') num? band,@JsonKey(name: 'created_at') Object? createdAt
});




}
/// @nodoc
class __$RecentAttemptModelCopyWithImpl<$Res>
    implements _$RecentAttemptModelCopyWith<$Res> {
  __$RecentAttemptModelCopyWithImpl(this._self, this._then);

  final _RecentAttemptModel _self;
  final $Res Function(_RecentAttemptModel) _then;

/// Create a copy of RecentAttemptModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? question = null,Object? topic = freezed,Object? part = freezed,Object? band = freezed,Object? createdAt = freezed,}) {
  return _then(_RecentAttemptModel(
question: null == question ? _self.question : question // ignore: cast_nullable_to_non_nullable
as String,topic: freezed == topic ? _self.topic : topic // ignore: cast_nullable_to_non_nullable
as String?,part: freezed == part ? _self.part : part ,band: freezed == band ? _self.band : band // ignore: cast_nullable_to_non_nullable
as num?,createdAt: freezed == createdAt ? _self.createdAt : createdAt ,
  ));
}


}


/// @nodoc
mixin _$RecentAttemptsModel {

@JsonKey(readValue: _firstThree) List<RecentAttemptModel> get items;
/// Create a copy of RecentAttemptsModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecentAttemptsModelCopyWith<RecentAttemptsModel> get copyWith => _$RecentAttemptsModelCopyWithImpl<RecentAttemptsModel>(this as RecentAttemptsModel, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RecentAttemptsModel&&const DeepCollectionEquality().equals(other.items, items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(items));

@override
String toString() {
  return 'RecentAttemptsModel(items: $items)';
}


}

/// @nodoc
abstract mixin class $RecentAttemptsModelCopyWith<$Res>  {
  factory $RecentAttemptsModelCopyWith(RecentAttemptsModel value, $Res Function(RecentAttemptsModel) _then) = _$RecentAttemptsModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(readValue: _firstThree) List<RecentAttemptModel> items
});




}
/// @nodoc
class _$RecentAttemptsModelCopyWithImpl<$Res>
    implements $RecentAttemptsModelCopyWith<$Res> {
  _$RecentAttemptsModelCopyWithImpl(this._self, this._then);

  final RecentAttemptsModel _self;
  final $Res Function(RecentAttemptsModel) _then;

/// Create a copy of RecentAttemptsModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,}) {
  return _then(_self.copyWith(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<RecentAttemptModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [RecentAttemptsModel].
extension RecentAttemptsModelPatterns on RecentAttemptsModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RecentAttemptsModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RecentAttemptsModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RecentAttemptsModel value)  $default,){
final _that = this;
switch (_that) {
case _RecentAttemptsModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RecentAttemptsModel value)?  $default,){
final _that = this;
switch (_that) {
case _RecentAttemptsModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(readValue: _firstThree)  List<RecentAttemptModel> items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RecentAttemptsModel() when $default != null:
return $default(_that.items);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(readValue: _firstThree)  List<RecentAttemptModel> items)  $default,) {final _that = this;
switch (_that) {
case _RecentAttemptsModel():
return $default(_that.items);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(readValue: _firstThree)  List<RecentAttemptModel> items)?  $default,) {final _that = this;
switch (_that) {
case _RecentAttemptsModel() when $default != null:
return $default(_that.items);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createToJson: false)

class _RecentAttemptsModel extends RecentAttemptsModel {
  const _RecentAttemptsModel({@JsonKey(readValue: _firstThree) final  List<RecentAttemptModel> items = const []}): _items = items,super._();
  factory _RecentAttemptsModel.fromJson(Map<String, dynamic> json) => _$RecentAttemptsModelFromJson(json);

 final  List<RecentAttemptModel> _items;
@override@JsonKey(readValue: _firstThree) List<RecentAttemptModel> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


/// Create a copy of RecentAttemptsModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecentAttemptsModelCopyWith<_RecentAttemptsModel> get copyWith => __$RecentAttemptsModelCopyWithImpl<_RecentAttemptsModel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RecentAttemptsModel&&const DeepCollectionEquality().equals(other._items, _items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_items));

@override
String toString() {
  return 'RecentAttemptsModel(items: $items)';
}


}

/// @nodoc
abstract mixin class _$RecentAttemptsModelCopyWith<$Res> implements $RecentAttemptsModelCopyWith<$Res> {
  factory _$RecentAttemptsModelCopyWith(_RecentAttemptsModel value, $Res Function(_RecentAttemptsModel) _then) = __$RecentAttemptsModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(readValue: _firstThree) List<RecentAttemptModel> items
});




}
/// @nodoc
class __$RecentAttemptsModelCopyWithImpl<$Res>
    implements _$RecentAttemptsModelCopyWith<$Res> {
  __$RecentAttemptsModelCopyWithImpl(this._self, this._then);

  final _RecentAttemptsModel _self;
  final $Res Function(_RecentAttemptsModel) _then;

/// Create a copy of RecentAttemptsModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,}) {
  return _then(_RecentAttemptsModel(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<RecentAttemptModel>,
  ));
}


}

// dart format on
