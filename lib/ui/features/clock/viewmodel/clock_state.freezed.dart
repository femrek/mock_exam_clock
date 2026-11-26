// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'clock_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ClockBannerEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ClockBannerEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ClockBannerEvent()';
}


}

/// @nodoc
class $ClockBannerEventCopyWith<$Res>  {
$ClockBannerEventCopyWith(ClockBannerEvent _, $Res Function(ClockBannerEvent) __);
}


/// Adds pattern-matching-related methods to [ClockBannerEvent].
extension ClockBannerEventPatterns on ClockBannerEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ClockReminderBanner value)?  reminder,TResult Function( ClockCompletedBanner value)?  completed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ClockReminderBanner() when reminder != null:
return reminder(_that);case ClockCompletedBanner() when completed != null:
return completed(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ClockReminderBanner value)  reminder,required TResult Function( ClockCompletedBanner value)  completed,}){
final _that = this;
switch (_that) {
case ClockReminderBanner():
return reminder(_that);case ClockCompletedBanner():
return completed(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ClockReminderBanner value)?  reminder,TResult? Function( ClockCompletedBanner value)?  completed,}){
final _that = this;
switch (_that) {
case ClockReminderBanner() when reminder != null:
return reminder(_that);case ClockCompletedBanner() when completed != null:
return completed(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int minutesRemaining,  String? customLabel)?  reminder,TResult Function()?  completed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ClockReminderBanner() when reminder != null:
return reminder(_that.minutesRemaining,_that.customLabel);case ClockCompletedBanner() when completed != null:
return completed();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int minutesRemaining,  String? customLabel)  reminder,required TResult Function()  completed,}) {final _that = this;
switch (_that) {
case ClockReminderBanner():
return reminder(_that.minutesRemaining,_that.customLabel);case ClockCompletedBanner():
return completed();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int minutesRemaining,  String? customLabel)?  reminder,TResult? Function()?  completed,}) {final _that = this;
switch (_that) {
case ClockReminderBanner() when reminder != null:
return reminder(_that.minutesRemaining,_that.customLabel);case ClockCompletedBanner() when completed != null:
return completed();case _:
  return null;

}
}

}

/// @nodoc


class ClockReminderBanner implements ClockBannerEvent {
  const ClockReminderBanner({required this.minutesRemaining, this.customLabel});
  

 final  int minutesRemaining;
 final  String? customLabel;

/// Create a copy of ClockBannerEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ClockReminderBannerCopyWith<ClockReminderBanner> get copyWith => _$ClockReminderBannerCopyWithImpl<ClockReminderBanner>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ClockReminderBanner&&(identical(other.minutesRemaining, minutesRemaining) || other.minutesRemaining == minutesRemaining)&&(identical(other.customLabel, customLabel) || other.customLabel == customLabel));
}


@override
int get hashCode {
    return Object.hash(runtimeType,minutesRemaining,customLabel);
}

@override
String toString() {
    return 'ClockBannerEvent.reminder(minutesRemaining: $minutesRemaining, customLabel: $customLabel)';
}


}

/// @nodoc
abstract mixin class $ClockReminderBannerCopyWith<$Res> implements $ClockBannerEventCopyWith<$Res> {
  factory $ClockReminderBannerCopyWith(ClockReminderBanner value, $Res Function(ClockReminderBanner) _then) = _$ClockReminderBannerCopyWithImpl;
@useResult
$Res call({
 int minutesRemaining, String? customLabel
});




}
/// @nodoc
class _$ClockReminderBannerCopyWithImpl<$Res>
    implements $ClockReminderBannerCopyWith<$Res> {
  _$ClockReminderBannerCopyWithImpl(this._self, this._then);

  final ClockReminderBanner _self;
  final $Res Function(ClockReminderBanner) _then;

/// Create a copy of ClockBannerEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? minutesRemaining = null,Object? customLabel = freezed,}) {
  return _then(ClockReminderBanner(
minutesRemaining: null == minutesRemaining ? _self.minutesRemaining : minutesRemaining // ignore: cast_nullable_to_non_nullable
as int,customLabel: freezed == customLabel ? _self.customLabel : customLabel // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class ClockCompletedBanner implements ClockBannerEvent {
  const ClockCompletedBanner();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ClockCompletedBanner);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ClockBannerEvent.completed()';
}


}




/// @nodoc
mixin _$ClockState {

 DateTime get displayTime; ExamPreset? get selectedPreset; ExamClockSessionStatus get sessionStatus; int get elapsedSeconds; Set<String> get triggeredReminderIds; ClockBannerEvent? get activeBanner; bool get controlsVisible; Failure? get failure;
/// Create a copy of ClockState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ClockStateCopyWith<ClockState> get copyWith => _$ClockStateCopyWithImpl<ClockState>(this as ClockState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ClockState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ClockState&&(identical(other.displayTime, _this.displayTime) || other.displayTime == _this.displayTime)&&(identical(other.selectedPreset, _this.selectedPreset) || other.selectedPreset == _this.selectedPreset)&&(identical(other.sessionStatus, _this.sessionStatus) || other.sessionStatus == _this.sessionStatus)&&(identical(other.elapsedSeconds, _this.elapsedSeconds) || other.elapsedSeconds == _this.elapsedSeconds)&&const DeepCollectionEquality().equals(other.triggeredReminderIds, _this.triggeredReminderIds)&&(identical(other.activeBanner, _this.activeBanner) || other.activeBanner == _this.activeBanner)&&(identical(other.controlsVisible, _this.controlsVisible) || other.controlsVisible == _this.controlsVisible)&&(identical(other.failure, _this.failure) || other.failure == _this.failure));
}


@override
int get hashCode {
  final _this = this as ClockState;
  return Object.hash(runtimeType,_this.displayTime,_this.selectedPreset,_this.sessionStatus,_this.elapsedSeconds,const DeepCollectionEquality().hash(_this.triggeredReminderIds),_this.activeBanner,_this.controlsVisible,_this.failure);
}

@override
String toString() {
  final _this = this as ClockState;
  return 'ClockState(displayTime: ${_this.displayTime}, selectedPreset: ${_this.selectedPreset}, sessionStatus: ${_this.sessionStatus}, elapsedSeconds: ${_this.elapsedSeconds}, triggeredReminderIds: ${_this.triggeredReminderIds}, activeBanner: ${_this.activeBanner}, controlsVisible: ${_this.controlsVisible}, failure: ${_this.failure})';
}


}

/// @nodoc
abstract mixin class $ClockStateCopyWith<$Res>  {
  factory $ClockStateCopyWith(ClockState value, $Res Function(ClockState) _then) = _$ClockStateCopyWithImpl;
@useResult
$Res call({
 DateTime displayTime, ExamPreset? selectedPreset, ExamClockSessionStatus sessionStatus, int elapsedSeconds, Set<String> triggeredReminderIds, ClockBannerEvent? activeBanner, bool controlsVisible, Failure? failure
});


$ExamPresetCopyWith<$Res>? get selectedPreset;$ClockBannerEventCopyWith<$Res>? get activeBanner;

}
/// @nodoc
class _$ClockStateCopyWithImpl<$Res>
    implements $ClockStateCopyWith<$Res> {
  _$ClockStateCopyWithImpl(this._self, this._then);

  final ClockState _self;
  final $Res Function(ClockState) _then;

/// Create a copy of ClockState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? displayTime = null,Object? selectedPreset = freezed,Object? sessionStatus = null,Object? elapsedSeconds = null,Object? triggeredReminderIds = null,Object? activeBanner = freezed,Object? controlsVisible = null,Object? failure = freezed,}) {
  return _then(ClockState(
displayTime: null == displayTime ? _self.displayTime : displayTime // ignore: cast_nullable_to_non_nullable
as DateTime,selectedPreset: freezed == selectedPreset ? _self.selectedPreset : selectedPreset // ignore: cast_nullable_to_non_nullable
as ExamPreset?,sessionStatus: null == sessionStatus ? _self.sessionStatus : sessionStatus // ignore: cast_nullable_to_non_nullable
as ExamClockSessionStatus,elapsedSeconds: null == elapsedSeconds ? _self.elapsedSeconds : elapsedSeconds // ignore: cast_nullable_to_non_nullable
as int,triggeredReminderIds: null == triggeredReminderIds ? _self.triggeredReminderIds : triggeredReminderIds // ignore: cast_nullable_to_non_nullable
as Set<String>,activeBanner: freezed == activeBanner ? _self.activeBanner : activeBanner // ignore: cast_nullable_to_non_nullable
as ClockBannerEvent?,controlsVisible: null == controlsVisible ? _self.controlsVisible : controlsVisible // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}
/// Create a copy of ClockState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExamPresetCopyWith<$Res>? get selectedPreset {
    if (_self.selectedPreset == null) {
    return null;
  }

  return $ExamPresetCopyWith<$Res>(_self.selectedPreset!, (value) {
    return _then(_self.copyWith(selectedPreset: value));
  });
}/// Create a copy of ClockState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ClockBannerEventCopyWith<$Res>? get activeBanner {
    if (_self.activeBanner == null) {
    return null;
  }

  return $ClockBannerEventCopyWith<$Res>(_self.activeBanner!, (value) {
    return _then(_self.copyWith(activeBanner: value));
  });
}
}


/// Adds pattern-matching-related methods to [ClockState].
extension ClockStatePatterns on ClockState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ClockState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ClockState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ClockState value)  $default,){
final _that = this;
switch (_that) {
case _ClockState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ClockState value)?  $default,){
final _that = this;
switch (_that) {
case _ClockState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime displayTime,  ExamPreset? selectedPreset,  ExamClockSessionStatus sessionStatus,  int elapsedSeconds,  Set<String> triggeredReminderIds,  ClockBannerEvent? activeBanner,  bool controlsVisible,  Failure? failure)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ClockState() when $default != null:
return $default(_that.displayTime,_that.selectedPreset,_that.sessionStatus,_that.elapsedSeconds,_that.triggeredReminderIds,_that.activeBanner,_that.controlsVisible,_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime displayTime,  ExamPreset? selectedPreset,  ExamClockSessionStatus sessionStatus,  int elapsedSeconds,  Set<String> triggeredReminderIds,  ClockBannerEvent? activeBanner,  bool controlsVisible,  Failure? failure)  $default,) {final _that = this;
switch (_that) {
case _ClockState():
return $default(_that.displayTime,_that.selectedPreset,_that.sessionStatus,_that.elapsedSeconds,_that.triggeredReminderIds,_that.activeBanner,_that.controlsVisible,_that.failure);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime displayTime,  ExamPreset? selectedPreset,  ExamClockSessionStatus sessionStatus,  int elapsedSeconds,  Set<String> triggeredReminderIds,  ClockBannerEvent? activeBanner,  bool controlsVisible,  Failure? failure)?  $default,) {final _that = this;
switch (_that) {
case _ClockState() when $default != null:
return $default(_that.displayTime,_that.selectedPreset,_that.sessionStatus,_that.elapsedSeconds,_that.triggeredReminderIds,_that.activeBanner,_that.controlsVisible,_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class _ClockState implements ClockState {
  const _ClockState({required this.displayTime, this.selectedPreset, this.sessionStatus = ExamClockSessionStatus.idle, this.elapsedSeconds = 0,  Set<String> triggeredReminderIds = const <String>{}, this.activeBanner, this.controlsVisible = true, this.failure}): _triggeredReminderIds = triggeredReminderIds;
  

@override final  DateTime displayTime;
@override final  ExamPreset? selectedPreset;
@override@JsonKey() final  ExamClockSessionStatus sessionStatus;
@override@JsonKey() final  int elapsedSeconds;
 final  Set<String> _triggeredReminderIds;
@override@JsonKey() Set<String> get triggeredReminderIds {
  if (_triggeredReminderIds is EqualUnmodifiableSetView) return _triggeredReminderIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_triggeredReminderIds);
}

@override final  ClockBannerEvent? activeBanner;
@override@JsonKey() final  bool controlsVisible;
@override final  Failure? failure;

/// Create a copy of ClockState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ClockStateCopyWith<_ClockState> get copyWith => __$ClockStateCopyWithImpl<_ClockState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClockState&&(identical(other.displayTime, displayTime) || other.displayTime == displayTime)&&(identical(other.selectedPreset, selectedPreset) || other.selectedPreset == selectedPreset)&&(identical(other.sessionStatus, sessionStatus) || other.sessionStatus == sessionStatus)&&(identical(other.elapsedSeconds, elapsedSeconds) || other.elapsedSeconds == elapsedSeconds)&&const DeepCollectionEquality().equals(other.triggeredReminderIds, _triggeredReminderIds)&&(identical(other.activeBanner, activeBanner) || other.activeBanner == activeBanner)&&(identical(other.controlsVisible, controlsVisible) || other.controlsVisible == controlsVisible)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,displayTime,selectedPreset,sessionStatus,elapsedSeconds,const DeepCollectionEquality().hash(_triggeredReminderIds),activeBanner,controlsVisible,failure);
}

@override
String toString() {
    return 'ClockState(displayTime: $displayTime, selectedPreset: $selectedPreset, sessionStatus: $sessionStatus, elapsedSeconds: $elapsedSeconds, triggeredReminderIds: $triggeredReminderIds, activeBanner: $activeBanner, controlsVisible: $controlsVisible, failure: $failure)';
}


}

/// @nodoc
abstract mixin class _$ClockStateCopyWith<$Res> implements $ClockStateCopyWith<$Res> {
  factory _$ClockStateCopyWith(_ClockState value, $Res Function(_ClockState) _then) = __$ClockStateCopyWithImpl;
@override @useResult
$Res call({
 DateTime displayTime, ExamPreset? selectedPreset, ExamClockSessionStatus sessionStatus, int elapsedSeconds, Set<String> triggeredReminderIds, ClockBannerEvent? activeBanner, bool controlsVisible, Failure? failure
});


@override $ExamPresetCopyWith<$Res>? get selectedPreset;@override $ClockBannerEventCopyWith<$Res>? get activeBanner;

}
/// @nodoc
class __$ClockStateCopyWithImpl<$Res>
    implements _$ClockStateCopyWith<$Res> {
  __$ClockStateCopyWithImpl(this._self, this._then);

  final _ClockState _self;
  final $Res Function(_ClockState) _then;

/// Create a copy of ClockState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? displayTime = null,Object? selectedPreset = freezed,Object? sessionStatus = null,Object? elapsedSeconds = null,Object? triggeredReminderIds = null,Object? activeBanner = freezed,Object? controlsVisible = null,Object? failure = freezed,}) {
  return _then(_ClockState(
displayTime: null == displayTime ? _self.displayTime : displayTime // ignore: cast_nullable_to_non_nullable
as DateTime,selectedPreset: freezed == selectedPreset ? _self.selectedPreset : selectedPreset // ignore: cast_nullable_to_non_nullable
as ExamPreset?,sessionStatus: null == sessionStatus ? _self.sessionStatus : sessionStatus // ignore: cast_nullable_to_non_nullable
as ExamClockSessionStatus,elapsedSeconds: null == elapsedSeconds ? _self.elapsedSeconds : elapsedSeconds // ignore: cast_nullable_to_non_nullable
as int,triggeredReminderIds: null == triggeredReminderIds ? _self._triggeredReminderIds : triggeredReminderIds // ignore: cast_nullable_to_non_nullable
as Set<String>,activeBanner: freezed == activeBanner ? _self.activeBanner : activeBanner // ignore: cast_nullable_to_non_nullable
as ClockBannerEvent?,controlsVisible: null == controlsVisible ? _self.controlsVisible : controlsVisible // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}

/// Create a copy of ClockState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExamPresetCopyWith<$Res>? get selectedPreset {
    if (_self.selectedPreset == null) {
    return null;
  }

  return $ExamPresetCopyWith<$Res>(_self.selectedPreset!, (value) {
    return _then(_self.copyWith(selectedPreset: value));
  });
}/// Create a copy of ClockState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ClockBannerEventCopyWith<$Res>? get activeBanner {
    if (_self.activeBanner == null) {
    return null;
  }

  return $ClockBannerEventCopyWith<$Res>(_self.activeBanner!, (value) {
    return _then(_self.copyWith(activeBanner: value));
  });
}
}

// dart format on
