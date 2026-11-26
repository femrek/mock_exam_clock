// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'preset_editor_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PresetEditorState {

 String get presetId; bool get isEditing; String get name; ExamTime get startTime; ExamTime get endTime; List<ExamReminder> get reminders; bool get isSaving; bool get isSaved; Failure? get failure;
/// Create a copy of PresetEditorState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PresetEditorStateCopyWith<PresetEditorState> get copyWith => _$PresetEditorStateCopyWithImpl<PresetEditorState>(this as PresetEditorState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PresetEditorState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PresetEditorState&&(identical(other.presetId, _this.presetId) || other.presetId == _this.presetId)&&(identical(other.isEditing, _this.isEditing) || other.isEditing == _this.isEditing)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.startTime, _this.startTime) || other.startTime == _this.startTime)&&(identical(other.endTime, _this.endTime) || other.endTime == _this.endTime)&&const DeepCollectionEquality().equals(other.reminders, _this.reminders)&&(identical(other.isSaving, _this.isSaving) || other.isSaving == _this.isSaving)&&(identical(other.isSaved, _this.isSaved) || other.isSaved == _this.isSaved)&&(identical(other.failure, _this.failure) || other.failure == _this.failure));
}


@override
int get hashCode {
  final _this = this as PresetEditorState;
  return Object.hash(runtimeType,_this.presetId,_this.isEditing,_this.name,_this.startTime,_this.endTime,const DeepCollectionEquality().hash(_this.reminders),_this.isSaving,_this.isSaved,_this.failure);
}

@override
String toString() {
  final _this = this as PresetEditorState;
  return 'PresetEditorState(presetId: ${_this.presetId}, isEditing: ${_this.isEditing}, name: ${_this.name}, startTime: ${_this.startTime}, endTime: ${_this.endTime}, reminders: ${_this.reminders}, isSaving: ${_this.isSaving}, isSaved: ${_this.isSaved}, failure: ${_this.failure})';
}


}

/// @nodoc
abstract mixin class $PresetEditorStateCopyWith<$Res>  {
  factory $PresetEditorStateCopyWith(PresetEditorState value, $Res Function(PresetEditorState) _then) = _$PresetEditorStateCopyWithImpl;
@useResult
$Res call({
 String presetId, bool isEditing, String name, ExamTime startTime, ExamTime endTime, List<ExamReminder> reminders, bool isSaving, bool isSaved, Failure? failure
});


$ExamTimeCopyWith<$Res> get startTime;$ExamTimeCopyWith<$Res> get endTime;

}
/// @nodoc
class _$PresetEditorStateCopyWithImpl<$Res>
    implements $PresetEditorStateCopyWith<$Res> {
  _$PresetEditorStateCopyWithImpl(this._self, this._then);

  final PresetEditorState _self;
  final $Res Function(PresetEditorState) _then;

/// Create a copy of PresetEditorState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? presetId = null,Object? isEditing = null,Object? name = null,Object? startTime = null,Object? endTime = null,Object? reminders = null,Object? isSaving = null,Object? isSaved = null,Object? failure = freezed,}) {
  return _then(PresetEditorState(
presetId: null == presetId ? _self.presetId : presetId // ignore: cast_nullable_to_non_nullable
as String,isEditing: null == isEditing ? _self.isEditing : isEditing // ignore: cast_nullable_to_non_nullable
as bool,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,startTime: null == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as ExamTime,endTime: null == endTime ? _self.endTime : endTime // ignore: cast_nullable_to_non_nullable
as ExamTime,reminders: null == reminders ? _self.reminders : reminders // ignore: cast_nullable_to_non_nullable
as List<ExamReminder>,isSaving: null == isSaving ? _self.isSaving : isSaving // ignore: cast_nullable_to_non_nullable
as bool,isSaved: null == isSaved ? _self.isSaved : isSaved // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}
/// Create a copy of PresetEditorState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExamTimeCopyWith<$Res> get startTime {
  
  return $ExamTimeCopyWith<$Res>(_self.startTime, (value) {
    return _then(_self.copyWith(startTime: value));
  });
}/// Create a copy of PresetEditorState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExamTimeCopyWith<$Res> get endTime {
  
  return $ExamTimeCopyWith<$Res>(_self.endTime, (value) {
    return _then(_self.copyWith(endTime: value));
  });
}
}


/// Adds pattern-matching-related methods to [PresetEditorState].
extension PresetEditorStatePatterns on PresetEditorState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PresetEditorState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PresetEditorState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PresetEditorState value)  $default,){
final _that = this;
switch (_that) {
case _PresetEditorState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PresetEditorState value)?  $default,){
final _that = this;
switch (_that) {
case _PresetEditorState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String presetId,  bool isEditing,  String name,  ExamTime startTime,  ExamTime endTime,  List<ExamReminder> reminders,  bool isSaving,  bool isSaved,  Failure? failure)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PresetEditorState() when $default != null:
return $default(_that.presetId,_that.isEditing,_that.name,_that.startTime,_that.endTime,_that.reminders,_that.isSaving,_that.isSaved,_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String presetId,  bool isEditing,  String name,  ExamTime startTime,  ExamTime endTime,  List<ExamReminder> reminders,  bool isSaving,  bool isSaved,  Failure? failure)  $default,) {final _that = this;
switch (_that) {
case _PresetEditorState():
return $default(_that.presetId,_that.isEditing,_that.name,_that.startTime,_that.endTime,_that.reminders,_that.isSaving,_that.isSaved,_that.failure);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String presetId,  bool isEditing,  String name,  ExamTime startTime,  ExamTime endTime,  List<ExamReminder> reminders,  bool isSaving,  bool isSaved,  Failure? failure)?  $default,) {final _that = this;
switch (_that) {
case _PresetEditorState() when $default != null:
return $default(_that.presetId,_that.isEditing,_that.name,_that.startTime,_that.endTime,_that.reminders,_that.isSaving,_that.isSaved,_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class _PresetEditorState implements PresetEditorState {
  const _PresetEditorState({required this.presetId, required this.isEditing, this.name = '', this.startTime = const ExamTime(hour: 10, minute: 15), this.endTime = const ExamTime(hour: 12, minute: 15),  List<ExamReminder> reminders = const <ExamReminder>[], this.isSaving = false, this.isSaved = false, this.failure}): _reminders = reminders;
  

@override final  String presetId;
@override final  bool isEditing;
@override@JsonKey() final  String name;
@override@JsonKey() final  ExamTime startTime;
@override@JsonKey() final  ExamTime endTime;
 final  List<ExamReminder> _reminders;
@override@JsonKey() List<ExamReminder> get reminders {
  if (_reminders is EqualUnmodifiableListView) return _reminders;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_reminders);
}

@override@JsonKey() final  bool isSaving;
@override@JsonKey() final  bool isSaved;
@override final  Failure? failure;

/// Create a copy of PresetEditorState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PresetEditorStateCopyWith<_PresetEditorState> get copyWith => __$PresetEditorStateCopyWithImpl<_PresetEditorState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PresetEditorState&&(identical(other.presetId, presetId) || other.presetId == presetId)&&(identical(other.isEditing, isEditing) || other.isEditing == isEditing)&&(identical(other.name, name) || other.name == name)&&(identical(other.startTime, startTime) || other.startTime == startTime)&&(identical(other.endTime, endTime) || other.endTime == endTime)&&const DeepCollectionEquality().equals(other.reminders, _reminders)&&(identical(other.isSaving, isSaving) || other.isSaving == isSaving)&&(identical(other.isSaved, isSaved) || other.isSaved == isSaved)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,presetId,isEditing,name,startTime,endTime,const DeepCollectionEquality().hash(_reminders),isSaving,isSaved,failure);
}

@override
String toString() {
    return 'PresetEditorState(presetId: $presetId, isEditing: $isEditing, name: $name, startTime: $startTime, endTime: $endTime, reminders: $reminders, isSaving: $isSaving, isSaved: $isSaved, failure: $failure)';
}


}

/// @nodoc
abstract mixin class _$PresetEditorStateCopyWith<$Res> implements $PresetEditorStateCopyWith<$Res> {
  factory _$PresetEditorStateCopyWith(_PresetEditorState value, $Res Function(_PresetEditorState) _then) = __$PresetEditorStateCopyWithImpl;
@override @useResult
$Res call({
 String presetId, bool isEditing, String name, ExamTime startTime, ExamTime endTime, List<ExamReminder> reminders, bool isSaving, bool isSaved, Failure? failure
});


@override $ExamTimeCopyWith<$Res> get startTime;@override $ExamTimeCopyWith<$Res> get endTime;

}
/// @nodoc
class __$PresetEditorStateCopyWithImpl<$Res>
    implements _$PresetEditorStateCopyWith<$Res> {
  __$PresetEditorStateCopyWithImpl(this._self, this._then);

  final _PresetEditorState _self;
  final $Res Function(_PresetEditorState) _then;

/// Create a copy of PresetEditorState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? presetId = null,Object? isEditing = null,Object? name = null,Object? startTime = null,Object? endTime = null,Object? reminders = null,Object? isSaving = null,Object? isSaved = null,Object? failure = freezed,}) {
  return _then(_PresetEditorState(
presetId: null == presetId ? _self.presetId : presetId // ignore: cast_nullable_to_non_nullable
as String,isEditing: null == isEditing ? _self.isEditing : isEditing // ignore: cast_nullable_to_non_nullable
as bool,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,startTime: null == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as ExamTime,endTime: null == endTime ? _self.endTime : endTime // ignore: cast_nullable_to_non_nullable
as ExamTime,reminders: null == reminders ? _self._reminders : reminders // ignore: cast_nullable_to_non_nullable
as List<ExamReminder>,isSaving: null == isSaving ? _self.isSaving : isSaving // ignore: cast_nullable_to_non_nullable
as bool,isSaved: null == isSaved ? _self.isSaved : isSaved // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}

/// Create a copy of PresetEditorState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExamTimeCopyWith<$Res> get startTime {
  
  return $ExamTimeCopyWith<$Res>(_self.startTime, (value) {
    return _then(_self.copyWith(startTime: value));
  });
}/// Create a copy of PresetEditorState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExamTimeCopyWith<$Res> get endTime {
  
  return $ExamTimeCopyWith<$Res>(_self.endTime, (value) {
    return _then(_self.copyWith(endTime: value));
  });
}
}

// dart format on
