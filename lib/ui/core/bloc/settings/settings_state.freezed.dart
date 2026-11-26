// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'settings_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SettingsState {

 AppSettings get settings; bool get isLoading; bool get isDndSupported; bool get hasDndPermission; bool get showDndPermissionPrompt; Failure? get failure;
/// Create a copy of SettingsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SettingsStateCopyWith<SettingsState> get copyWith => _$SettingsStateCopyWithImpl<SettingsState>(this as SettingsState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SettingsState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SettingsState&&(identical(other.settings, _this.settings) || other.settings == _this.settings)&&(identical(other.isLoading, _this.isLoading) || other.isLoading == _this.isLoading)&&(identical(other.isDndSupported, _this.isDndSupported) || other.isDndSupported == _this.isDndSupported)&&(identical(other.hasDndPermission, _this.hasDndPermission) || other.hasDndPermission == _this.hasDndPermission)&&(identical(other.showDndPermissionPrompt, _this.showDndPermissionPrompt) || other.showDndPermissionPrompt == _this.showDndPermissionPrompt)&&(identical(other.failure, _this.failure) || other.failure == _this.failure));
}


@override
int get hashCode {
  final _this = this as SettingsState;
  return Object.hash(runtimeType,_this.settings,_this.isLoading,_this.isDndSupported,_this.hasDndPermission,_this.showDndPermissionPrompt,_this.failure);
}

@override
String toString() {
  final _this = this as SettingsState;
  return 'SettingsState(settings: ${_this.settings}, isLoading: ${_this.isLoading}, isDndSupported: ${_this.isDndSupported}, hasDndPermission: ${_this.hasDndPermission}, showDndPermissionPrompt: ${_this.showDndPermissionPrompt}, failure: ${_this.failure})';
}


}

/// @nodoc
abstract mixin class $SettingsStateCopyWith<$Res>  {
  factory $SettingsStateCopyWith(SettingsState value, $Res Function(SettingsState) _then) = _$SettingsStateCopyWithImpl;
@useResult
$Res call({
 AppSettings settings, bool isLoading, bool isDndSupported, bool hasDndPermission, bool showDndPermissionPrompt, Failure? failure
});


$AppSettingsCopyWith<$Res> get settings;

}
/// @nodoc
class _$SettingsStateCopyWithImpl<$Res>
    implements $SettingsStateCopyWith<$Res> {
  _$SettingsStateCopyWithImpl(this._self, this._then);

  final SettingsState _self;
  final $Res Function(SettingsState) _then;

/// Create a copy of SettingsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? settings = null,Object? isLoading = null,Object? isDndSupported = null,Object? hasDndPermission = null,Object? showDndPermissionPrompt = null,Object? failure = freezed,}) {
  return _then(SettingsState(
settings: null == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
as AppSettings,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isDndSupported: null == isDndSupported ? _self.isDndSupported : isDndSupported // ignore: cast_nullable_to_non_nullable
as bool,hasDndPermission: null == hasDndPermission ? _self.hasDndPermission : hasDndPermission // ignore: cast_nullable_to_non_nullable
as bool,showDndPermissionPrompt: null == showDndPermissionPrompt ? _self.showDndPermissionPrompt : showDndPermissionPrompt // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}
/// Create a copy of SettingsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppSettingsCopyWith<$Res> get settings {
  
  return $AppSettingsCopyWith<$Res>(_self.settings, (value) {
    return _then(_self.copyWith(settings: value));
  });
}
}


/// Adds pattern-matching-related methods to [SettingsState].
extension SettingsStatePatterns on SettingsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SettingsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SettingsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SettingsState value)  $default,){
final _that = this;
switch (_that) {
case _SettingsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SettingsState value)?  $default,){
final _that = this;
switch (_that) {
case _SettingsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AppSettings settings,  bool isLoading,  bool isDndSupported,  bool hasDndPermission,  bool showDndPermissionPrompt,  Failure? failure)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SettingsState() when $default != null:
return $default(_that.settings,_that.isLoading,_that.isDndSupported,_that.hasDndPermission,_that.showDndPermissionPrompt,_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AppSettings settings,  bool isLoading,  bool isDndSupported,  bool hasDndPermission,  bool showDndPermissionPrompt,  Failure? failure)  $default,) {final _that = this;
switch (_that) {
case _SettingsState():
return $default(_that.settings,_that.isLoading,_that.isDndSupported,_that.hasDndPermission,_that.showDndPermissionPrompt,_that.failure);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AppSettings settings,  bool isLoading,  bool isDndSupported,  bool hasDndPermission,  bool showDndPermissionPrompt,  Failure? failure)?  $default,) {final _that = this;
switch (_that) {
case _SettingsState() when $default != null:
return $default(_that.settings,_that.isLoading,_that.isDndSupported,_that.hasDndPermission,_that.showDndPermissionPrompt,_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class _SettingsState implements SettingsState {
  const _SettingsState({this.settings = const AppSettings(), this.isLoading = true, this.isDndSupported = false, this.hasDndPermission = false, this.showDndPermissionPrompt = false, this.failure});
  

@override@JsonKey() final  AppSettings settings;
@override@JsonKey() final  bool isLoading;
@override@JsonKey() final  bool isDndSupported;
@override@JsonKey() final  bool hasDndPermission;
@override@JsonKey() final  bool showDndPermissionPrompt;
@override final  Failure? failure;

/// Create a copy of SettingsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SettingsStateCopyWith<_SettingsState> get copyWith => __$SettingsStateCopyWithImpl<_SettingsState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SettingsState&&(identical(other.settings, settings) || other.settings == settings)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isDndSupported, isDndSupported) || other.isDndSupported == isDndSupported)&&(identical(other.hasDndPermission, hasDndPermission) || other.hasDndPermission == hasDndPermission)&&(identical(other.showDndPermissionPrompt, showDndPermissionPrompt) || other.showDndPermissionPrompt == showDndPermissionPrompt)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,settings,isLoading,isDndSupported,hasDndPermission,showDndPermissionPrompt,failure);
}

@override
String toString() {
    return 'SettingsState(settings: $settings, isLoading: $isLoading, isDndSupported: $isDndSupported, hasDndPermission: $hasDndPermission, showDndPermissionPrompt: $showDndPermissionPrompt, failure: $failure)';
}


}

/// @nodoc
abstract mixin class _$SettingsStateCopyWith<$Res> implements $SettingsStateCopyWith<$Res> {
  factory _$SettingsStateCopyWith(_SettingsState value, $Res Function(_SettingsState) _then) = __$SettingsStateCopyWithImpl;
@override @useResult
$Res call({
 AppSettings settings, bool isLoading, bool isDndSupported, bool hasDndPermission, bool showDndPermissionPrompt, Failure? failure
});


@override $AppSettingsCopyWith<$Res> get settings;

}
/// @nodoc
class __$SettingsStateCopyWithImpl<$Res>
    implements _$SettingsStateCopyWith<$Res> {
  __$SettingsStateCopyWithImpl(this._self, this._then);

  final _SettingsState _self;
  final $Res Function(_SettingsState) _then;

/// Create a copy of SettingsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? settings = null,Object? isLoading = null,Object? isDndSupported = null,Object? hasDndPermission = null,Object? showDndPermissionPrompt = null,Object? failure = freezed,}) {
  return _then(_SettingsState(
settings: null == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
as AppSettings,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isDndSupported: null == isDndSupported ? _self.isDndSupported : isDndSupported // ignore: cast_nullable_to_non_nullable
as bool,hasDndPermission: null == hasDndPermission ? _self.hasDndPermission : hasDndPermission // ignore: cast_nullable_to_non_nullable
as bool,showDndPermissionPrompt: null == showDndPermissionPrompt ? _self.showDndPermissionPrompt : showDndPermissionPrompt // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}

/// Create a copy of SettingsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppSettingsCopyWith<$Res> get settings {
  
  return $AppSettingsCopyWith<$Res>(_self.settings, (value) {
    return _then(_self.copyWith(settings: value));
  });
}
}

// dart format on
