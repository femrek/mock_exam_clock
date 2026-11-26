// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'exam_preset.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ExamPreset {

 String get id; String get name; ExamTime get startTime; ExamTime get endTime; List<ExamReminder> get reminders; bool get isOfficial;
/// Create a copy of ExamPreset
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExamPresetCopyWith<ExamPreset> get copyWith => _$ExamPresetCopyWithImpl<ExamPreset>(this as ExamPreset, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ExamPreset;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExamPreset&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.startTime, _this.startTime) || other.startTime == _this.startTime)&&(identical(other.endTime, _this.endTime) || other.endTime == _this.endTime)&&const DeepCollectionEquality().equals(other.reminders, _this.reminders)&&(identical(other.isOfficial, _this.isOfficial) || other.isOfficial == _this.isOfficial));
}


@override
int get hashCode {
  final _this = this as ExamPreset;
  return Object.hash(runtimeType,_this.id,_this.name,_this.startTime,_this.endTime,const DeepCollectionEquality().hash(_this.reminders),_this.isOfficial);
}

@override
String toString() {
  final _this = this as ExamPreset;
  return 'ExamPreset(id: ${_this.id}, name: ${_this.name}, startTime: ${_this.startTime}, endTime: ${_this.endTime}, reminders: ${_this.reminders}, isOfficial: ${_this.isOfficial})';
}


}

/// @nodoc
abstract mixin class $ExamPresetCopyWith<$Res>  {
  factory $ExamPresetCopyWith(ExamPreset value, $Res Function(ExamPreset) _then) = _$ExamPresetCopyWithImpl;
@useResult
$Res call({
 String id, String name, ExamTime startTime, ExamTime endTime, List<ExamReminder> reminders, bool isOfficial
});


$ExamTimeCopyWith<$Res> get startTime;$ExamTimeCopyWith<$Res> get endTime;

}
/// @nodoc
class _$ExamPresetCopyWithImpl<$Res>
    implements $ExamPresetCopyWith<$Res> {
  _$ExamPresetCopyWithImpl(this._self, this._then);

  final ExamPreset _self;
  final $Res Function(ExamPreset) _then;

/// Create a copy of ExamPreset
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? startTime = null,Object? endTime = null,Object? reminders = null,Object? isOfficial = null,}) {
  return _then(ExamPreset(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,startTime: null == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as ExamTime,endTime: null == endTime ? _self.endTime : endTime // ignore: cast_nullable_to_non_nullable
as ExamTime,reminders: null == reminders ? _self.reminders : reminders // ignore: cast_nullable_to_non_nullable
as List<ExamReminder>,isOfficial: null == isOfficial ? _self.isOfficial : isOfficial // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of ExamPreset
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExamTimeCopyWith<$Res> get startTime {
  
  return $ExamTimeCopyWith<$Res>(_self.startTime, (value) {
    return _then(_self.copyWith(startTime: value));
  });
}/// Create a copy of ExamPreset
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExamTimeCopyWith<$Res> get endTime {
  
  return $ExamTimeCopyWith<$Res>(_self.endTime, (value) {
    return _then(_self.copyWith(endTime: value));
  });
}
}


/// Adds pattern-matching-related methods to [ExamPreset].
extension ExamPresetPatterns on ExamPreset {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExamPreset value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExamPreset() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExamPreset value)  $default,){
final _that = this;
switch (_that) {
case _ExamPreset():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExamPreset value)?  $default,){
final _that = this;
switch (_that) {
case _ExamPreset() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  ExamTime startTime,  ExamTime endTime,  List<ExamReminder> reminders,  bool isOfficial)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExamPreset() when $default != null:
return $default(_that.id,_that.name,_that.startTime,_that.endTime,_that.reminders,_that.isOfficial);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  ExamTime startTime,  ExamTime endTime,  List<ExamReminder> reminders,  bool isOfficial)  $default,) {final _that = this;
switch (_that) {
case _ExamPreset():
return $default(_that.id,_that.name,_that.startTime,_that.endTime,_that.reminders,_that.isOfficial);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  ExamTime startTime,  ExamTime endTime,  List<ExamReminder> reminders,  bool isOfficial)?  $default,) {final _that = this;
switch (_that) {
case _ExamPreset() when $default != null:
return $default(_that.id,_that.name,_that.startTime,_that.endTime,_that.reminders,_that.isOfficial);case _:
  return null;

}
}

}

/// @nodoc


class _ExamPreset extends ExamPreset {
  const _ExamPreset({required this.id, required this.name, required this.startTime, required this.endTime, required  List<ExamReminder> reminders, this.isOfficial = false}): _reminders = reminders,super._();
  

@override final  String id;
@override final  String name;
@override final  ExamTime startTime;
@override final  ExamTime endTime;
 final  List<ExamReminder> _reminders;
@override List<ExamReminder> get reminders {
  if (_reminders is EqualUnmodifiableListView) return _reminders;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_reminders);
}

@override@JsonKey() final  bool isOfficial;

/// Create a copy of ExamPreset
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExamPresetCopyWith<_ExamPreset> get copyWith => __$ExamPresetCopyWithImpl<_ExamPreset>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExamPreset&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.startTime, startTime) || other.startTime == startTime)&&(identical(other.endTime, endTime) || other.endTime == endTime)&&const DeepCollectionEquality().equals(other.reminders, _reminders)&&(identical(other.isOfficial, isOfficial) || other.isOfficial == isOfficial));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,startTime,endTime,const DeepCollectionEquality().hash(_reminders),isOfficial);
}

@override
String toString() {
    return 'ExamPreset(id: $id, name: $name, startTime: $startTime, endTime: $endTime, reminders: $reminders, isOfficial: $isOfficial)';
}


}

/// @nodoc
abstract mixin class _$ExamPresetCopyWith<$Res> implements $ExamPresetCopyWith<$Res> {
  factory _$ExamPresetCopyWith(_ExamPreset value, $Res Function(_ExamPreset) _then) = __$ExamPresetCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, ExamTime startTime, ExamTime endTime, List<ExamReminder> reminders, bool isOfficial
});


@override $ExamTimeCopyWith<$Res> get startTime;@override $ExamTimeCopyWith<$Res> get endTime;

}
/// @nodoc
class __$ExamPresetCopyWithImpl<$Res>
    implements _$ExamPresetCopyWith<$Res> {
  __$ExamPresetCopyWithImpl(this._self, this._then);

  final _ExamPreset _self;
  final $Res Function(_ExamPreset) _then;

/// Create a copy of ExamPreset
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? startTime = null,Object? endTime = null,Object? reminders = null,Object? isOfficial = null,}) {
  return _then(_ExamPreset(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,startTime: null == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as ExamTime,endTime: null == endTime ? _self.endTime : endTime // ignore: cast_nullable_to_non_nullable
as ExamTime,reminders: null == reminders ? _self._reminders : reminders // ignore: cast_nullable_to_non_nullable
as List<ExamReminder>,isOfficial: null == isOfficial ? _self.isOfficial : isOfficial // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of ExamPreset
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExamTimeCopyWith<$Res> get startTime {
  
  return $ExamTimeCopyWith<$Res>(_self.startTime, (value) {
    return _then(_self.copyWith(startTime: value));
  });
}/// Create a copy of ExamPreset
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
