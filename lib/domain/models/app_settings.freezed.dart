// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_settings.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AppSettings {

 AlertFeedbackMode get alertFeedbackMode; AppThemePreference get themePreference; AppLanguagePreference get languagePreference; bool get keepScreenOn; bool get doNotDisturbDuringSession; bool get allowRemoteLogging;
/// Create a copy of AppSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppSettingsCopyWith<AppSettings> get copyWith => _$AppSettingsCopyWithImpl<AppSettings>(this as AppSettings, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AppSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppSettings&&(identical(other.alertFeedbackMode, _this.alertFeedbackMode) || other.alertFeedbackMode == _this.alertFeedbackMode)&&(identical(other.themePreference, _this.themePreference) || other.themePreference == _this.themePreference)&&(identical(other.languagePreference, _this.languagePreference) || other.languagePreference == _this.languagePreference)&&(identical(other.keepScreenOn, _this.keepScreenOn) || other.keepScreenOn == _this.keepScreenOn)&&(identical(other.doNotDisturbDuringSession, _this.doNotDisturbDuringSession) || other.doNotDisturbDuringSession == _this.doNotDisturbDuringSession)&&(identical(other.allowRemoteLogging, _this.allowRemoteLogging) || other.allowRemoteLogging == _this.allowRemoteLogging));
}


@override
int get hashCode {
  final _this = this as AppSettings;
  return Object.hash(runtimeType,_this.alertFeedbackMode,_this.themePreference,_this.languagePreference,_this.keepScreenOn,_this.doNotDisturbDuringSession,_this.allowRemoteLogging);
}

@override
String toString() {
  final _this = this as AppSettings;
  return 'AppSettings(alertFeedbackMode: ${_this.alertFeedbackMode}, themePreference: ${_this.themePreference}, languagePreference: ${_this.languagePreference}, keepScreenOn: ${_this.keepScreenOn}, doNotDisturbDuringSession: ${_this.doNotDisturbDuringSession}, allowRemoteLogging: ${_this.allowRemoteLogging})';
}


}

/// @nodoc
abstract mixin class $AppSettingsCopyWith<$Res>  {
  factory $AppSettingsCopyWith(AppSettings value, $Res Function(AppSettings) _then) = _$AppSettingsCopyWithImpl;
@useResult
$Res call({
 AlertFeedbackMode alertFeedbackMode, AppThemePreference themePreference, AppLanguagePreference languagePreference, bool keepScreenOn, bool doNotDisturbDuringSession, bool allowRemoteLogging
});




}
/// @nodoc
class _$AppSettingsCopyWithImpl<$Res>
    implements $AppSettingsCopyWith<$Res> {
  _$AppSettingsCopyWithImpl(this._self, this._then);

  final AppSettings _self;
  final $Res Function(AppSettings) _then;

/// Create a copy of AppSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? alertFeedbackMode = null,Object? themePreference = null,Object? languagePreference = null,Object? keepScreenOn = null,Object? doNotDisturbDuringSession = null,Object? allowRemoteLogging = null,}) {
  return _then(AppSettings(
alertFeedbackMode: null == alertFeedbackMode ? _self.alertFeedbackMode : alertFeedbackMode // ignore: cast_nullable_to_non_nullable
as AlertFeedbackMode,themePreference: null == themePreference ? _self.themePreference : themePreference // ignore: cast_nullable_to_non_nullable
as AppThemePreference,languagePreference: null == languagePreference ? _self.languagePreference : languagePreference // ignore: cast_nullable_to_non_nullable
as AppLanguagePreference,keepScreenOn: null == keepScreenOn ? _self.keepScreenOn : keepScreenOn // ignore: cast_nullable_to_non_nullable
as bool,doNotDisturbDuringSession: null == doNotDisturbDuringSession ? _self.doNotDisturbDuringSession : doNotDisturbDuringSession // ignore: cast_nullable_to_non_nullable
as bool,allowRemoteLogging: null == allowRemoteLogging ? _self.allowRemoteLogging : allowRemoteLogging // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [AppSettings].
extension AppSettingsPatterns on AppSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppSettings value)  $default,){
final _that = this;
switch (_that) {
case _AppSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppSettings value)?  $default,){
final _that = this;
switch (_that) {
case _AppSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AlertFeedbackMode alertFeedbackMode,  AppThemePreference themePreference,  AppLanguagePreference languagePreference,  bool keepScreenOn,  bool doNotDisturbDuringSession,  bool allowRemoteLogging)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppSettings() when $default != null:
return $default(_that.alertFeedbackMode,_that.themePreference,_that.languagePreference,_that.keepScreenOn,_that.doNotDisturbDuringSession,_that.allowRemoteLogging);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AlertFeedbackMode alertFeedbackMode,  AppThemePreference themePreference,  AppLanguagePreference languagePreference,  bool keepScreenOn,  bool doNotDisturbDuringSession,  bool allowRemoteLogging)  $default,) {final _that = this;
switch (_that) {
case _AppSettings():
return $default(_that.alertFeedbackMode,_that.themePreference,_that.languagePreference,_that.keepScreenOn,_that.doNotDisturbDuringSession,_that.allowRemoteLogging);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AlertFeedbackMode alertFeedbackMode,  AppThemePreference themePreference,  AppLanguagePreference languagePreference,  bool keepScreenOn,  bool doNotDisturbDuringSession,  bool allowRemoteLogging)?  $default,) {final _that = this;
switch (_that) {
case _AppSettings() when $default != null:
return $default(_that.alertFeedbackMode,_that.themePreference,_that.languagePreference,_that.keepScreenOn,_that.doNotDisturbDuringSession,_that.allowRemoteLogging);case _:
  return null;

}
}

}

/// @nodoc


class _AppSettings implements AppSettings {
  const _AppSettings({this.alertFeedbackMode = AlertFeedbackMode.both, this.themePreference = AppThemePreference.system, this.languagePreference = AppLanguagePreference.system, this.keepScreenOn = true, this.doNotDisturbDuringSession = false, this.allowRemoteLogging = false});
  

@override@JsonKey() final  AlertFeedbackMode alertFeedbackMode;
@override@JsonKey() final  AppThemePreference themePreference;
@override@JsonKey() final  AppLanguagePreference languagePreference;
@override@JsonKey() final  bool keepScreenOn;
@override@JsonKey() final  bool doNotDisturbDuringSession;
@override@JsonKey() final  bool allowRemoteLogging;

/// Create a copy of AppSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppSettingsCopyWith<_AppSettings> get copyWith => __$AppSettingsCopyWithImpl<_AppSettings>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppSettings&&(identical(other.alertFeedbackMode, alertFeedbackMode) || other.alertFeedbackMode == alertFeedbackMode)&&(identical(other.themePreference, themePreference) || other.themePreference == themePreference)&&(identical(other.languagePreference, languagePreference) || other.languagePreference == languagePreference)&&(identical(other.keepScreenOn, keepScreenOn) || other.keepScreenOn == keepScreenOn)&&(identical(other.doNotDisturbDuringSession, doNotDisturbDuringSession) || other.doNotDisturbDuringSession == doNotDisturbDuringSession)&&(identical(other.allowRemoteLogging, allowRemoteLogging) || other.allowRemoteLogging == allowRemoteLogging));
}


@override
int get hashCode {
    return Object.hash(runtimeType,alertFeedbackMode,themePreference,languagePreference,keepScreenOn,doNotDisturbDuringSession,allowRemoteLogging);
}

@override
String toString() {
    return 'AppSettings(alertFeedbackMode: $alertFeedbackMode, themePreference: $themePreference, languagePreference: $languagePreference, keepScreenOn: $keepScreenOn, doNotDisturbDuringSession: $doNotDisturbDuringSession, allowRemoteLogging: $allowRemoteLogging)';
}


}

/// @nodoc
abstract mixin class _$AppSettingsCopyWith<$Res> implements $AppSettingsCopyWith<$Res> {
  factory _$AppSettingsCopyWith(_AppSettings value, $Res Function(_AppSettings) _then) = __$AppSettingsCopyWithImpl;
@override @useResult
$Res call({
 AlertFeedbackMode alertFeedbackMode, AppThemePreference themePreference, AppLanguagePreference languagePreference, bool keepScreenOn, bool doNotDisturbDuringSession, bool allowRemoteLogging
});




}
/// @nodoc
class __$AppSettingsCopyWithImpl<$Res>
    implements _$AppSettingsCopyWith<$Res> {
  __$AppSettingsCopyWithImpl(this._self, this._then);

  final _AppSettings _self;
  final $Res Function(_AppSettings) _then;

/// Create a copy of AppSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? alertFeedbackMode = null,Object? themePreference = null,Object? languagePreference = null,Object? keepScreenOn = null,Object? doNotDisturbDuringSession = null,Object? allowRemoteLogging = null,}) {
  return _then(_AppSettings(
alertFeedbackMode: null == alertFeedbackMode ? _self.alertFeedbackMode : alertFeedbackMode // ignore: cast_nullable_to_non_nullable
as AlertFeedbackMode,themePreference: null == themePreference ? _self.themePreference : themePreference // ignore: cast_nullable_to_non_nullable
as AppThemePreference,languagePreference: null == languagePreference ? _self.languagePreference : languagePreference // ignore: cast_nullable_to_non_nullable
as AppLanguagePreference,keepScreenOn: null == keepScreenOn ? _self.keepScreenOn : keepScreenOn // ignore: cast_nullable_to_non_nullable
as bool,doNotDisturbDuringSession: null == doNotDisturbDuringSession ? _self.doNotDisturbDuringSession : doNotDisturbDuringSession // ignore: cast_nullable_to_non_nullable
as bool,allowRemoteLogging: null == allowRemoteLogging ? _self.allowRemoteLogging : allowRemoteLogging // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
