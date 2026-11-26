// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'active_exam_session.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ActiveExamSession {

 String get presetId; bool get isPaused; DateTime get sessionStartedAt; int get accumulatedSeconds; List<String> get triggeredReminderIds; DateTime? get runningSince;
/// Create a copy of ActiveExamSession
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ActiveExamSessionCopyWith<ActiveExamSession> get copyWith => _$ActiveExamSessionCopyWithImpl<ActiveExamSession>(this as ActiveExamSession, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ActiveExamSession;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ActiveExamSession&&(identical(other.presetId, _this.presetId) || other.presetId == _this.presetId)&&(identical(other.isPaused, _this.isPaused) || other.isPaused == _this.isPaused)&&(identical(other.sessionStartedAt, _this.sessionStartedAt) || other.sessionStartedAt == _this.sessionStartedAt)&&(identical(other.accumulatedSeconds, _this.accumulatedSeconds) || other.accumulatedSeconds == _this.accumulatedSeconds)&&const DeepCollectionEquality().equals(other.triggeredReminderIds, _this.triggeredReminderIds)&&(identical(other.runningSince, _this.runningSince) || other.runningSince == _this.runningSince));
}


@override
int get hashCode {
  final _this = this as ActiveExamSession;
  return Object.hash(runtimeType,_this.presetId,_this.isPaused,_this.sessionStartedAt,_this.accumulatedSeconds,const DeepCollectionEquality().hash(_this.triggeredReminderIds),_this.runningSince);
}

@override
String toString() {
  final _this = this as ActiveExamSession;
  return 'ActiveExamSession(presetId: ${_this.presetId}, isPaused: ${_this.isPaused}, sessionStartedAt: ${_this.sessionStartedAt}, accumulatedSeconds: ${_this.accumulatedSeconds}, triggeredReminderIds: ${_this.triggeredReminderIds}, runningSince: ${_this.runningSince})';
}


}

/// @nodoc
abstract mixin class $ActiveExamSessionCopyWith<$Res>  {
  factory $ActiveExamSessionCopyWith(ActiveExamSession value, $Res Function(ActiveExamSession) _then) = _$ActiveExamSessionCopyWithImpl;
@useResult
$Res call({
 String presetId, bool isPaused, DateTime sessionStartedAt, int accumulatedSeconds, List<String> triggeredReminderIds, DateTime? runningSince
});




}
/// @nodoc
class _$ActiveExamSessionCopyWithImpl<$Res>
    implements $ActiveExamSessionCopyWith<$Res> {
  _$ActiveExamSessionCopyWithImpl(this._self, this._then);

  final ActiveExamSession _self;
  final $Res Function(ActiveExamSession) _then;

/// Create a copy of ActiveExamSession
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? presetId = null,Object? isPaused = null,Object? sessionStartedAt = null,Object? accumulatedSeconds = null,Object? triggeredReminderIds = null,Object? runningSince = freezed,}) {
  return _then(ActiveExamSession(
presetId: null == presetId ? _self.presetId : presetId // ignore: cast_nullable_to_non_nullable
as String,isPaused: null == isPaused ? _self.isPaused : isPaused // ignore: cast_nullable_to_non_nullable
as bool,sessionStartedAt: null == sessionStartedAt ? _self.sessionStartedAt : sessionStartedAt // ignore: cast_nullable_to_non_nullable
as DateTime,accumulatedSeconds: null == accumulatedSeconds ? _self.accumulatedSeconds : accumulatedSeconds // ignore: cast_nullable_to_non_nullable
as int,triggeredReminderIds: null == triggeredReminderIds ? _self.triggeredReminderIds : triggeredReminderIds // ignore: cast_nullable_to_non_nullable
as List<String>,runningSince: freezed == runningSince ? _self.runningSince : runningSince // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [ActiveExamSession].
extension ActiveExamSessionPatterns on ActiveExamSession {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ActiveExamSession value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ActiveExamSession() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ActiveExamSession value)  $default,){
final _that = this;
switch (_that) {
case _ActiveExamSession():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ActiveExamSession value)?  $default,){
final _that = this;
switch (_that) {
case _ActiveExamSession() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String presetId,  bool isPaused,  DateTime sessionStartedAt,  int accumulatedSeconds,  List<String> triggeredReminderIds,  DateTime? runningSince)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ActiveExamSession() when $default != null:
return $default(_that.presetId,_that.isPaused,_that.sessionStartedAt,_that.accumulatedSeconds,_that.triggeredReminderIds,_that.runningSince);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String presetId,  bool isPaused,  DateTime sessionStartedAt,  int accumulatedSeconds,  List<String> triggeredReminderIds,  DateTime? runningSince)  $default,) {final _that = this;
switch (_that) {
case _ActiveExamSession():
return $default(_that.presetId,_that.isPaused,_that.sessionStartedAt,_that.accumulatedSeconds,_that.triggeredReminderIds,_that.runningSince);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String presetId,  bool isPaused,  DateTime sessionStartedAt,  int accumulatedSeconds,  List<String> triggeredReminderIds,  DateTime? runningSince)?  $default,) {final _that = this;
switch (_that) {
case _ActiveExamSession() when $default != null:
return $default(_that.presetId,_that.isPaused,_that.sessionStartedAt,_that.accumulatedSeconds,_that.triggeredReminderIds,_that.runningSince);case _:
  return null;

}
}

}

/// @nodoc


class _ActiveExamSession implements ActiveExamSession {
  const _ActiveExamSession({required this.presetId, required this.isPaused, required this.sessionStartedAt, required this.accumulatedSeconds, required  List<String> triggeredReminderIds, this.runningSince}): _triggeredReminderIds = triggeredReminderIds;
  

@override final  String presetId;
@override final  bool isPaused;
@override final  DateTime sessionStartedAt;
@override final  int accumulatedSeconds;
 final  List<String> _triggeredReminderIds;
@override List<String> get triggeredReminderIds {
  if (_triggeredReminderIds is EqualUnmodifiableListView) return _triggeredReminderIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_triggeredReminderIds);
}

@override final  DateTime? runningSince;

/// Create a copy of ActiveExamSession
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ActiveExamSessionCopyWith<_ActiveExamSession> get copyWith => __$ActiveExamSessionCopyWithImpl<_ActiveExamSession>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ActiveExamSession&&(identical(other.presetId, presetId) || other.presetId == presetId)&&(identical(other.isPaused, isPaused) || other.isPaused == isPaused)&&(identical(other.sessionStartedAt, sessionStartedAt) || other.sessionStartedAt == sessionStartedAt)&&(identical(other.accumulatedSeconds, accumulatedSeconds) || other.accumulatedSeconds == accumulatedSeconds)&&const DeepCollectionEquality().equals(other.triggeredReminderIds, _triggeredReminderIds)&&(identical(other.runningSince, runningSince) || other.runningSince == runningSince));
}


@override
int get hashCode {
    return Object.hash(runtimeType,presetId,isPaused,sessionStartedAt,accumulatedSeconds,const DeepCollectionEquality().hash(_triggeredReminderIds),runningSince);
}

@override
String toString() {
    return 'ActiveExamSession(presetId: $presetId, isPaused: $isPaused, sessionStartedAt: $sessionStartedAt, accumulatedSeconds: $accumulatedSeconds, triggeredReminderIds: $triggeredReminderIds, runningSince: $runningSince)';
}


}

/// @nodoc
abstract mixin class _$ActiveExamSessionCopyWith<$Res> implements $ActiveExamSessionCopyWith<$Res> {
  factory _$ActiveExamSessionCopyWith(_ActiveExamSession value, $Res Function(_ActiveExamSession) _then) = __$ActiveExamSessionCopyWithImpl;
@override @useResult
$Res call({
 String presetId, bool isPaused, DateTime sessionStartedAt, int accumulatedSeconds, List<String> triggeredReminderIds, DateTime? runningSince
});




}
/// @nodoc
class __$ActiveExamSessionCopyWithImpl<$Res>
    implements _$ActiveExamSessionCopyWith<$Res> {
  __$ActiveExamSessionCopyWithImpl(this._self, this._then);

  final _ActiveExamSession _self;
  final $Res Function(_ActiveExamSession) _then;

/// Create a copy of ActiveExamSession
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? presetId = null,Object? isPaused = null,Object? sessionStartedAt = null,Object? accumulatedSeconds = null,Object? triggeredReminderIds = null,Object? runningSince = freezed,}) {
  return _then(_ActiveExamSession(
presetId: null == presetId ? _self.presetId : presetId // ignore: cast_nullable_to_non_nullable
as String,isPaused: null == isPaused ? _self.isPaused : isPaused // ignore: cast_nullable_to_non_nullable
as bool,sessionStartedAt: null == sessionStartedAt ? _self.sessionStartedAt : sessionStartedAt // ignore: cast_nullable_to_non_nullable
as DateTime,accumulatedSeconds: null == accumulatedSeconds ? _self.accumulatedSeconds : accumulatedSeconds // ignore: cast_nullable_to_non_nullable
as int,triggeredReminderIds: null == triggeredReminderIds ? _self._triggeredReminderIds : triggeredReminderIds // ignore: cast_nullable_to_non_nullable
as List<String>,runningSince: freezed == runningSince ? _self.runningSince : runningSince // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
