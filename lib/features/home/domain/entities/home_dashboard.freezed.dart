// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'home_dashboard.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HomeDashboard {

 TodayPick? get today; WeeklyStreak? get streak; HomeProfile? get profile; UserLevel? get level; ActivityHeatmap? get activity; List<RecentAttempt>? get attempts; bool? get hasDraft;
/// Create a copy of HomeDashboard
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeDashboardCopyWith<HomeDashboard> get copyWith => _$HomeDashboardCopyWithImpl<HomeDashboard>(this as HomeDashboard, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeDashboard&&(identical(other.today, today) || other.today == today)&&(identical(other.streak, streak) || other.streak == streak)&&(identical(other.profile, profile) || other.profile == profile)&&(identical(other.level, level) || other.level == level)&&(identical(other.activity, activity) || other.activity == activity)&&const DeepCollectionEquality().equals(other.attempts, attempts)&&(identical(other.hasDraft, hasDraft) || other.hasDraft == hasDraft));
}


@override
int get hashCode => Object.hash(runtimeType,today,streak,profile,level,activity,const DeepCollectionEquality().hash(attempts),hasDraft);

@override
String toString() {
  return 'HomeDashboard(today: $today, streak: $streak, profile: $profile, level: $level, activity: $activity, attempts: $attempts, hasDraft: $hasDraft)';
}


}

/// @nodoc
abstract mixin class $HomeDashboardCopyWith<$Res>  {
  factory $HomeDashboardCopyWith(HomeDashboard value, $Res Function(HomeDashboard) _then) = _$HomeDashboardCopyWithImpl;
@useResult
$Res call({
 TodayPick? today, WeeklyStreak? streak, HomeProfile? profile, UserLevel? level, ActivityHeatmap? activity, List<RecentAttempt>? attempts, bool? hasDraft
});


$TodayPickCopyWith<$Res>? get today;$WeeklyStreakCopyWith<$Res>? get streak;$HomeProfileCopyWith<$Res>? get profile;$UserLevelCopyWith<$Res>? get level;$ActivityHeatmapCopyWith<$Res>? get activity;

}
/// @nodoc
class _$HomeDashboardCopyWithImpl<$Res>
    implements $HomeDashboardCopyWith<$Res> {
  _$HomeDashboardCopyWithImpl(this._self, this._then);

  final HomeDashboard _self;
  final $Res Function(HomeDashboard) _then;

/// Create a copy of HomeDashboard
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? today = freezed,Object? streak = freezed,Object? profile = freezed,Object? level = freezed,Object? activity = freezed,Object? attempts = freezed,Object? hasDraft = freezed,}) {
  return _then(_self.copyWith(
today: freezed == today ? _self.today : today // ignore: cast_nullable_to_non_nullable
as TodayPick?,streak: freezed == streak ? _self.streak : streak // ignore: cast_nullable_to_non_nullable
as WeeklyStreak?,profile: freezed == profile ? _self.profile : profile // ignore: cast_nullable_to_non_nullable
as HomeProfile?,level: freezed == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as UserLevel?,activity: freezed == activity ? _self.activity : activity // ignore: cast_nullable_to_non_nullable
as ActivityHeatmap?,attempts: freezed == attempts ? _self.attempts : attempts // ignore: cast_nullable_to_non_nullable
as List<RecentAttempt>?,hasDraft: freezed == hasDraft ? _self.hasDraft : hasDraft // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}
/// Create a copy of HomeDashboard
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TodayPickCopyWith<$Res>? get today {
    if (_self.today == null) {
    return null;
  }

  return $TodayPickCopyWith<$Res>(_self.today!, (value) {
    return _then(_self.copyWith(today: value));
  });
}/// Create a copy of HomeDashboard
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WeeklyStreakCopyWith<$Res>? get streak {
    if (_self.streak == null) {
    return null;
  }

  return $WeeklyStreakCopyWith<$Res>(_self.streak!, (value) {
    return _then(_self.copyWith(streak: value));
  });
}/// Create a copy of HomeDashboard
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HomeProfileCopyWith<$Res>? get profile {
    if (_self.profile == null) {
    return null;
  }

  return $HomeProfileCopyWith<$Res>(_self.profile!, (value) {
    return _then(_self.copyWith(profile: value));
  });
}/// Create a copy of HomeDashboard
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserLevelCopyWith<$Res>? get level {
    if (_self.level == null) {
    return null;
  }

  return $UserLevelCopyWith<$Res>(_self.level!, (value) {
    return _then(_self.copyWith(level: value));
  });
}/// Create a copy of HomeDashboard
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ActivityHeatmapCopyWith<$Res>? get activity {
    if (_self.activity == null) {
    return null;
  }

  return $ActivityHeatmapCopyWith<$Res>(_self.activity!, (value) {
    return _then(_self.copyWith(activity: value));
  });
}
}


/// Adds pattern-matching-related methods to [HomeDashboard].
extension HomeDashboardPatterns on HomeDashboard {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HomeDashboard value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HomeDashboard() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HomeDashboard value)  $default,){
final _that = this;
switch (_that) {
case _HomeDashboard():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HomeDashboard value)?  $default,){
final _that = this;
switch (_that) {
case _HomeDashboard() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( TodayPick? today,  WeeklyStreak? streak,  HomeProfile? profile,  UserLevel? level,  ActivityHeatmap? activity,  List<RecentAttempt>? attempts,  bool? hasDraft)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HomeDashboard() when $default != null:
return $default(_that.today,_that.streak,_that.profile,_that.level,_that.activity,_that.attempts,_that.hasDraft);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( TodayPick? today,  WeeklyStreak? streak,  HomeProfile? profile,  UserLevel? level,  ActivityHeatmap? activity,  List<RecentAttempt>? attempts,  bool? hasDraft)  $default,) {final _that = this;
switch (_that) {
case _HomeDashboard():
return $default(_that.today,_that.streak,_that.profile,_that.level,_that.activity,_that.attempts,_that.hasDraft);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( TodayPick? today,  WeeklyStreak? streak,  HomeProfile? profile,  UserLevel? level,  ActivityHeatmap? activity,  List<RecentAttempt>? attempts,  bool? hasDraft)?  $default,) {final _that = this;
switch (_that) {
case _HomeDashboard() when $default != null:
return $default(_that.today,_that.streak,_that.profile,_that.level,_that.activity,_that.attempts,_that.hasDraft);case _:
  return null;

}
}

}

/// @nodoc


class _HomeDashboard extends HomeDashboard {
  const _HomeDashboard({this.today, this.streak, this.profile, this.level, this.activity, final  List<RecentAttempt>? attempts, this.hasDraft}): _attempts = attempts,super._();
  

@override final  TodayPick? today;
@override final  WeeklyStreak? streak;
@override final  HomeProfile? profile;
@override final  UserLevel? level;
@override final  ActivityHeatmap? activity;
 final  List<RecentAttempt>? _attempts;
@override List<RecentAttempt>? get attempts {
  final value = _attempts;
  if (value == null) return null;
  if (_attempts is EqualUnmodifiableListView) return _attempts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  bool? hasDraft;

/// Create a copy of HomeDashboard
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HomeDashboardCopyWith<_HomeDashboard> get copyWith => __$HomeDashboardCopyWithImpl<_HomeDashboard>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HomeDashboard&&(identical(other.today, today) || other.today == today)&&(identical(other.streak, streak) || other.streak == streak)&&(identical(other.profile, profile) || other.profile == profile)&&(identical(other.level, level) || other.level == level)&&(identical(other.activity, activity) || other.activity == activity)&&const DeepCollectionEquality().equals(other._attempts, _attempts)&&(identical(other.hasDraft, hasDraft) || other.hasDraft == hasDraft));
}


@override
int get hashCode => Object.hash(runtimeType,today,streak,profile,level,activity,const DeepCollectionEquality().hash(_attempts),hasDraft);

@override
String toString() {
  return 'HomeDashboard(today: $today, streak: $streak, profile: $profile, level: $level, activity: $activity, attempts: $attempts, hasDraft: $hasDraft)';
}


}

/// @nodoc
abstract mixin class _$HomeDashboardCopyWith<$Res> implements $HomeDashboardCopyWith<$Res> {
  factory _$HomeDashboardCopyWith(_HomeDashboard value, $Res Function(_HomeDashboard) _then) = __$HomeDashboardCopyWithImpl;
@override @useResult
$Res call({
 TodayPick? today, WeeklyStreak? streak, HomeProfile? profile, UserLevel? level, ActivityHeatmap? activity, List<RecentAttempt>? attempts, bool? hasDraft
});


@override $TodayPickCopyWith<$Res>? get today;@override $WeeklyStreakCopyWith<$Res>? get streak;@override $HomeProfileCopyWith<$Res>? get profile;@override $UserLevelCopyWith<$Res>? get level;@override $ActivityHeatmapCopyWith<$Res>? get activity;

}
/// @nodoc
class __$HomeDashboardCopyWithImpl<$Res>
    implements _$HomeDashboardCopyWith<$Res> {
  __$HomeDashboardCopyWithImpl(this._self, this._then);

  final _HomeDashboard _self;
  final $Res Function(_HomeDashboard) _then;

/// Create a copy of HomeDashboard
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? today = freezed,Object? streak = freezed,Object? profile = freezed,Object? level = freezed,Object? activity = freezed,Object? attempts = freezed,Object? hasDraft = freezed,}) {
  return _then(_HomeDashboard(
today: freezed == today ? _self.today : today // ignore: cast_nullable_to_non_nullable
as TodayPick?,streak: freezed == streak ? _self.streak : streak // ignore: cast_nullable_to_non_nullable
as WeeklyStreak?,profile: freezed == profile ? _self.profile : profile // ignore: cast_nullable_to_non_nullable
as HomeProfile?,level: freezed == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as UserLevel?,activity: freezed == activity ? _self.activity : activity // ignore: cast_nullable_to_non_nullable
as ActivityHeatmap?,attempts: freezed == attempts ? _self._attempts : attempts // ignore: cast_nullable_to_non_nullable
as List<RecentAttempt>?,hasDraft: freezed == hasDraft ? _self.hasDraft : hasDraft // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

/// Create a copy of HomeDashboard
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TodayPickCopyWith<$Res>? get today {
    if (_self.today == null) {
    return null;
  }

  return $TodayPickCopyWith<$Res>(_self.today!, (value) {
    return _then(_self.copyWith(today: value));
  });
}/// Create a copy of HomeDashboard
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WeeklyStreakCopyWith<$Res>? get streak {
    if (_self.streak == null) {
    return null;
  }

  return $WeeklyStreakCopyWith<$Res>(_self.streak!, (value) {
    return _then(_self.copyWith(streak: value));
  });
}/// Create a copy of HomeDashboard
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HomeProfileCopyWith<$Res>? get profile {
    if (_self.profile == null) {
    return null;
  }

  return $HomeProfileCopyWith<$Res>(_self.profile!, (value) {
    return _then(_self.copyWith(profile: value));
  });
}/// Create a copy of HomeDashboard
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserLevelCopyWith<$Res>? get level {
    if (_self.level == null) {
    return null;
  }

  return $UserLevelCopyWith<$Res>(_self.level!, (value) {
    return _then(_self.copyWith(level: value));
  });
}/// Create a copy of HomeDashboard
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ActivityHeatmapCopyWith<$Res>? get activity {
    if (_self.activity == null) {
    return null;
  }

  return $ActivityHeatmapCopyWith<$Res>(_self.activity!, (value) {
    return _then(_self.copyWith(activity: value));
  });
}
}

// dart format on
