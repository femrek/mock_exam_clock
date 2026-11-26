// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'exam_reminder.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ExamReminder {

 String get id; int get minutesBeforeEnd; String? get customLabel;
/// Create a copy of ExamReminder
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExamReminderCopyWith<ExamReminder> get copyWith => _$ExamReminderCopyWithImpl<ExamReminder>(this as ExamReminder, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ExamReminder;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExamReminder&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.minutesBeforeEnd, _this.minutesBeforeEnd) || other.minutesBeforeEnd == _this.minutesBeforeEnd)&&(identical(other.customLabel, _this.customLabel) || other.customLabel == _this.customLabel));
}


@override
int get hashCode {
  final _this = this as ExamReminder;
  return Object.hash(runtimeType,_this.id,_this.minutesBeforeEnd,_this.customLabel);
}

@override
String toString() {
  final _this = this as ExamReminder;
  return 'ExamReminder(id: ${_this.id}, minutesBeforeEnd: ${_this.minutesBeforeEnd}, customLabel: ${_this.customLabel})';
}


}

/// @nodoc
abstract mixin class $ExamReminderCopyWith<$Res>  {
  factory $ExamReminderCopyWith(ExamReminder value, $Res Function(ExamReminder) _then) = _$ExamReminderCopyWithImpl;
@useResult
$Res call({
 String id, int minutesBeforeEnd, String? customLabel
});




}
/// @nodoc
class _$ExamReminderCopyWithImpl<$Res>
    implements $ExamReminderCopyWith<$Res> {
  _$ExamReminderCopyWithImpl(this._self, this._then);

  final ExamReminder _self;
  final $Res Function(ExamReminder) _then;

/// Create a copy of ExamReminder
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? minutesBeforeEnd = null,Object? customLabel = freezed,}) {
  return _then(ExamReminder(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,minutesBeforeEnd: null == minutesBeforeEnd ? _self.minutesBeforeEnd : minutesBeforeEnd // ignore: cast_nullable_to_non_nullable
as int,customLabel: freezed == customLabel ? _self.customLabel : customLabel // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ExamReminder].
extension ExamReminderPatterns on ExamReminder {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExamReminder value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExamReminder() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExamReminder value)  $default,){
final _that = this;
switch (_that) {
case _ExamReminder():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExamReminder value)?  $default,){
final _that = this;
switch (_that) {
case _ExamReminder() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  int minutesBeforeEnd,  String? customLabel)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExamReminder() when $default != null:
return $default(_that.id,_that.minutesBeforeEnd,_that.customLabel);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  int minutesBeforeEnd,  String? customLabel)  $default,) {final _that = this;
switch (_that) {
case _ExamReminder():
return $default(_that.id,_that.minutesBeforeEnd,_that.customLabel);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  int minutesBeforeEnd,  String? customLabel)?  $default,) {final _that = this;
switch (_that) {
case _ExamReminder() when $default != null:
return $default(_that.id,_that.minutesBeforeEnd,_that.customLabel);case _:
  return null;

}
}

}

/// @nodoc


class _ExamReminder implements ExamReminder {
  const _ExamReminder({required this.id, required this.minutesBeforeEnd, this.customLabel});
  

@override final  String id;
@override final  int minutesBeforeEnd;
@override final  String? customLabel;

/// Create a copy of ExamReminder
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExamReminderCopyWith<_ExamReminder> get copyWith => __$ExamReminderCopyWithImpl<_ExamReminder>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExamReminder&&(identical(other.id, id) || other.id == id)&&(identical(other.minutesBeforeEnd, minutesBeforeEnd) || other.minutesBeforeEnd == minutesBeforeEnd)&&(identical(other.customLabel, customLabel) || other.customLabel == customLabel));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,minutesBeforeEnd,customLabel);
}

@override
String toString() {
    return 'ExamReminder(id: $id, minutesBeforeEnd: $minutesBeforeEnd, customLabel: $customLabel)';
}


}

/// @nodoc
abstract mixin class _$ExamReminderCopyWith<$Res> implements $ExamReminderCopyWith<$Res> {
  factory _$ExamReminderCopyWith(_ExamReminder value, $Res Function(_ExamReminder) _then) = __$ExamReminderCopyWithImpl;
@override @useResult
$Res call({
 String id, int minutesBeforeEnd, String? customLabel
});




}
/// @nodoc
class __$ExamReminderCopyWithImpl<$Res>
    implements _$ExamReminderCopyWith<$Res> {
  __$ExamReminderCopyWithImpl(this._self, this._then);

  final _ExamReminder _self;
  final $Res Function(_ExamReminder) _then;

/// Create a copy of ExamReminder
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? minutesBeforeEnd = null,Object? customLabel = freezed,}) {
  return _then(_ExamReminder(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,minutesBeforeEnd: null == minutesBeforeEnd ? _self.minutesBeforeEnd : minutesBeforeEnd // ignore: cast_nullable_to_non_nullable
as int,customLabel: freezed == customLabel ? _self.customLabel : customLabel // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
