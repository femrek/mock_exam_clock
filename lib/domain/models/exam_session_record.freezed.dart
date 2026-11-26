// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'exam_session_record.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ExamSessionRecord {

 String get presetId; String get presetName; ExamTime get plannedStartTime; ExamTime get plannedEndTime; DateTime get startedAt; DateTime get endedAt; Duration get actualElapsed; ExamSessionStatus get status; int get id;
/// Create a copy of ExamSessionRecord
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExamSessionRecordCopyWith<ExamSessionRecord> get copyWith => _$ExamSessionRecordCopyWithImpl<ExamSessionRecord>(this as ExamSessionRecord, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ExamSessionRecord;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExamSessionRecord&&(identical(other.presetId, _this.presetId) || other.presetId == _this.presetId)&&(identical(other.presetName, _this.presetName) || other.presetName == _this.presetName)&&(identical(other.plannedStartTime, _this.plannedStartTime) || other.plannedStartTime == _this.plannedStartTime)&&(identical(other.plannedEndTime, _this.plannedEndTime) || other.plannedEndTime == _this.plannedEndTime)&&(identical(other.startedAt, _this.startedAt) || other.startedAt == _this.startedAt)&&(identical(other.endedAt, _this.endedAt) || other.endedAt == _this.endedAt)&&(identical(other.actualElapsed, _this.actualElapsed) || other.actualElapsed == _this.actualElapsed)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.id, _this.id) || other.id == _this.id));
}


@override
int get hashCode {
  final _this = this as ExamSessionRecord;
  return Object.hash(runtimeType,_this.presetId,_this.presetName,_this.plannedStartTime,_this.plannedEndTime,_this.startedAt,_this.endedAt,_this.actualElapsed,_this.status,_this.id);
}

@override
String toString() {
  final _this = this as ExamSessionRecord;
  return 'ExamSessionRecord(presetId: ${_this.presetId}, presetName: ${_this.presetName}, plannedStartTime: ${_this.plannedStartTime}, plannedEndTime: ${_this.plannedEndTime}, startedAt: ${_this.startedAt}, endedAt: ${_this.endedAt}, actualElapsed: ${_this.actualElapsed}, status: ${_this.status}, id: ${_this.id})';
}


}

/// @nodoc
abstract mixin class $ExamSessionRecordCopyWith<$Res>  {
  factory $ExamSessionRecordCopyWith(ExamSessionRecord value, $Res Function(ExamSessionRecord) _then) = _$ExamSessionRecordCopyWithImpl;
@useResult
$Res call({
 String presetId, String presetName, ExamTime plannedStartTime, ExamTime plannedEndTime, DateTime startedAt, DateTime endedAt, Duration actualElapsed, ExamSessionStatus status, int id
});


$ExamTimeCopyWith<$Res> get plannedStartTime;$ExamTimeCopyWith<$Res> get plannedEndTime;

}
/// @nodoc
class _$ExamSessionRecordCopyWithImpl<$Res>
    implements $ExamSessionRecordCopyWith<$Res> {
  _$ExamSessionRecordCopyWithImpl(this._self, this._then);

  final ExamSessionRecord _self;
  final $Res Function(ExamSessionRecord) _then;

/// Create a copy of ExamSessionRecord
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? presetId = null,Object? presetName = null,Object? plannedStartTime = null,Object? plannedEndTime = null,Object? startedAt = null,Object? endedAt = null,Object? actualElapsed = null,Object? status = null,Object? id = null,}) {
  return _then(ExamSessionRecord(
presetId: null == presetId ? _self.presetId : presetId // ignore: cast_nullable_to_non_nullable
as String,presetName: null == presetName ? _self.presetName : presetName // ignore: cast_nullable_to_non_nullable
as String,plannedStartTime: null == plannedStartTime ? _self.plannedStartTime : plannedStartTime // ignore: cast_nullable_to_non_nullable
as ExamTime,plannedEndTime: null == plannedEndTime ? _self.plannedEndTime : plannedEndTime // ignore: cast_nullable_to_non_nullable
as ExamTime,startedAt: null == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime,endedAt: null == endedAt ? _self.endedAt : endedAt // ignore: cast_nullable_to_non_nullable
as DateTime,actualElapsed: null == actualElapsed ? _self.actualElapsed : actualElapsed // ignore: cast_nullable_to_non_nullable
as Duration,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ExamSessionStatus,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of ExamSessionRecord
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExamTimeCopyWith<$Res> get plannedStartTime {
  
  return $ExamTimeCopyWith<$Res>(_self.plannedStartTime, (value) {
    return _then(_self.copyWith(plannedStartTime: value));
  });
}/// Create a copy of ExamSessionRecord
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExamTimeCopyWith<$Res> get plannedEndTime {
  
  return $ExamTimeCopyWith<$Res>(_self.plannedEndTime, (value) {
    return _then(_self.copyWith(plannedEndTime: value));
  });
}
}


/// Adds pattern-matching-related methods to [ExamSessionRecord].
extension ExamSessionRecordPatterns on ExamSessionRecord {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExamSessionRecord value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExamSessionRecord() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExamSessionRecord value)  $default,){
final _that = this;
switch (_that) {
case _ExamSessionRecord():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExamSessionRecord value)?  $default,){
final _that = this;
switch (_that) {
case _ExamSessionRecord() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String presetId,  String presetName,  ExamTime plannedStartTime,  ExamTime plannedEndTime,  DateTime startedAt,  DateTime endedAt,  Duration actualElapsed,  ExamSessionStatus status,  int id)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExamSessionRecord() when $default != null:
return $default(_that.presetId,_that.presetName,_that.plannedStartTime,_that.plannedEndTime,_that.startedAt,_that.endedAt,_that.actualElapsed,_that.status,_that.id);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String presetId,  String presetName,  ExamTime plannedStartTime,  ExamTime plannedEndTime,  DateTime startedAt,  DateTime endedAt,  Duration actualElapsed,  ExamSessionStatus status,  int id)  $default,) {final _that = this;
switch (_that) {
case _ExamSessionRecord():
return $default(_that.presetId,_that.presetName,_that.plannedStartTime,_that.plannedEndTime,_that.startedAt,_that.endedAt,_that.actualElapsed,_that.status,_that.id);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String presetId,  String presetName,  ExamTime plannedStartTime,  ExamTime plannedEndTime,  DateTime startedAt,  DateTime endedAt,  Duration actualElapsed,  ExamSessionStatus status,  int id)?  $default,) {final _that = this;
switch (_that) {
case _ExamSessionRecord() when $default != null:
return $default(_that.presetId,_that.presetName,_that.plannedStartTime,_that.plannedEndTime,_that.startedAt,_that.endedAt,_that.actualElapsed,_that.status,_that.id);case _:
  return null;

}
}

}

/// @nodoc


class _ExamSessionRecord extends ExamSessionRecord {
  const _ExamSessionRecord({required this.presetId, required this.presetName, required this.plannedStartTime, required this.plannedEndTime, required this.startedAt, required this.endedAt, required this.actualElapsed, required this.status, this.id = 0}): super._();
  

@override final  String presetId;
@override final  String presetName;
@override final  ExamTime plannedStartTime;
@override final  ExamTime plannedEndTime;
@override final  DateTime startedAt;
@override final  DateTime endedAt;
@override final  Duration actualElapsed;
@override final  ExamSessionStatus status;
@override@JsonKey() final  int id;

/// Create a copy of ExamSessionRecord
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExamSessionRecordCopyWith<_ExamSessionRecord> get copyWith => __$ExamSessionRecordCopyWithImpl<_ExamSessionRecord>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExamSessionRecord&&(identical(other.presetId, presetId) || other.presetId == presetId)&&(identical(other.presetName, presetName) || other.presetName == presetName)&&(identical(other.plannedStartTime, plannedStartTime) || other.plannedStartTime == plannedStartTime)&&(identical(other.plannedEndTime, plannedEndTime) || other.plannedEndTime == plannedEndTime)&&(identical(other.startedAt, startedAt) || other.startedAt == startedAt)&&(identical(other.endedAt, endedAt) || other.endedAt == endedAt)&&(identical(other.actualElapsed, actualElapsed) || other.actualElapsed == actualElapsed)&&(identical(other.status, status) || other.status == status)&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,presetId,presetName,plannedStartTime,plannedEndTime,startedAt,endedAt,actualElapsed,status,id);
}

@override
String toString() {
    return 'ExamSessionRecord(presetId: $presetId, presetName: $presetName, plannedStartTime: $plannedStartTime, plannedEndTime: $plannedEndTime, startedAt: $startedAt, endedAt: $endedAt, actualElapsed: $actualElapsed, status: $status, id: $id)';
}


}

/// @nodoc
abstract mixin class _$ExamSessionRecordCopyWith<$Res> implements $ExamSessionRecordCopyWith<$Res> {
  factory _$ExamSessionRecordCopyWith(_ExamSessionRecord value, $Res Function(_ExamSessionRecord) _then) = __$ExamSessionRecordCopyWithImpl;
@override @useResult
$Res call({
 String presetId, String presetName, ExamTime plannedStartTime, ExamTime plannedEndTime, DateTime startedAt, DateTime endedAt, Duration actualElapsed, ExamSessionStatus status, int id
});


@override $ExamTimeCopyWith<$Res> get plannedStartTime;@override $ExamTimeCopyWith<$Res> get plannedEndTime;

}
/// @nodoc
class __$ExamSessionRecordCopyWithImpl<$Res>
    implements _$ExamSessionRecordCopyWith<$Res> {
  __$ExamSessionRecordCopyWithImpl(this._self, this._then);

  final _ExamSessionRecord _self;
  final $Res Function(_ExamSessionRecord) _then;

/// Create a copy of ExamSessionRecord
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? presetId = null,Object? presetName = null,Object? plannedStartTime = null,Object? plannedEndTime = null,Object? startedAt = null,Object? endedAt = null,Object? actualElapsed = null,Object? status = null,Object? id = null,}) {
  return _then(_ExamSessionRecord(
presetId: null == presetId ? _self.presetId : presetId // ignore: cast_nullable_to_non_nullable
as String,presetName: null == presetName ? _self.presetName : presetName // ignore: cast_nullable_to_non_nullable
as String,plannedStartTime: null == plannedStartTime ? _self.plannedStartTime : plannedStartTime // ignore: cast_nullable_to_non_nullable
as ExamTime,plannedEndTime: null == plannedEndTime ? _self.plannedEndTime : plannedEndTime // ignore: cast_nullable_to_non_nullable
as ExamTime,startedAt: null == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime,endedAt: null == endedAt ? _self.endedAt : endedAt // ignore: cast_nullable_to_non_nullable
as DateTime,actualElapsed: null == actualElapsed ? _self.actualElapsed : actualElapsed // ignore: cast_nullable_to_non_nullable
as Duration,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ExamSessionStatus,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of ExamSessionRecord
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExamTimeCopyWith<$Res> get plannedStartTime {
  
  return $ExamTimeCopyWith<$Res>(_self.plannedStartTime, (value) {
    return _then(_self.copyWith(plannedStartTime: value));
  });
}/// Create a copy of ExamSessionRecord
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExamTimeCopyWith<$Res> get plannedEndTime {
  
  return $ExamTimeCopyWith<$Res>(_self.plannedEndTime, (value) {
    return _then(_self.copyWith(plannedEndTime: value));
  });
}
}

// dart format on
