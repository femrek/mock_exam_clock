// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'presets_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PresetsState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PresetsState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PresetsState()';
}


}

/// @nodoc
class $PresetsStateCopyWith<$Res>  {
$PresetsStateCopyWith(PresetsState _, $Res Function(PresetsState) __);
}


/// Adds pattern-matching-related methods to [PresetsState].
extension PresetsStatePatterns on PresetsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( PresetsLoading value)?  loading,TResult Function( PresetsLoaded value)?  loaded,TResult Function( PresetsFailure value)?  failure,required TResult orElse(),}){
final _that = this;
switch (_that) {
case PresetsLoading() when loading != null:
return loading(_that);case PresetsLoaded() when loaded != null:
return loaded(_that);case PresetsFailure() when failure != null:
return failure(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( PresetsLoading value)  loading,required TResult Function( PresetsLoaded value)  loaded,required TResult Function( PresetsFailure value)  failure,}){
final _that = this;
switch (_that) {
case PresetsLoading():
return loading(_that);case PresetsLoaded():
return loaded(_that);case PresetsFailure():
return failure(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( PresetsLoading value)?  loading,TResult? Function( PresetsLoaded value)?  loaded,TResult? Function( PresetsFailure value)?  failure,}){
final _that = this;
switch (_that) {
case PresetsLoading() when loading != null:
return loading(_that);case PresetsLoaded() when loaded != null:
return loaded(_that);case PresetsFailure() when failure != null:
return failure(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( List<ExamPreset> officialPresets,  List<ExamPreset> customPresets,  Failure? actionFailure)?  loaded,TResult Function( Failure failure)?  failure,required TResult orElse(),}) {final _that = this;
switch (_that) {
case PresetsLoading() when loading != null:
return loading();case PresetsLoaded() when loaded != null:
return loaded(_that.officialPresets,_that.customPresets,_that.actionFailure);case PresetsFailure() when failure != null:
return failure(_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( List<ExamPreset> officialPresets,  List<ExamPreset> customPresets,  Failure? actionFailure)  loaded,required TResult Function( Failure failure)  failure,}) {final _that = this;
switch (_that) {
case PresetsLoading():
return loading();case PresetsLoaded():
return loaded(_that.officialPresets,_that.customPresets,_that.actionFailure);case PresetsFailure():
return failure(_that.failure);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( List<ExamPreset> officialPresets,  List<ExamPreset> customPresets,  Failure? actionFailure)?  loaded,TResult? Function( Failure failure)?  failure,}) {final _that = this;
switch (_that) {
case PresetsLoading() when loading != null:
return loading();case PresetsLoaded() when loaded != null:
return loaded(_that.officialPresets,_that.customPresets,_that.actionFailure);case PresetsFailure() when failure != null:
return failure(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class PresetsLoading implements PresetsState {
  const PresetsLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PresetsLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PresetsState.loading()';
}


}




/// @nodoc


class PresetsLoaded implements PresetsState {
  const PresetsLoaded({required  List<ExamPreset> officialPresets, required  List<ExamPreset> customPresets, this.actionFailure}): _officialPresets = officialPresets,_customPresets = customPresets;
  

 final  List<ExamPreset> _officialPresets;
 List<ExamPreset> get officialPresets {
  if (_officialPresets is EqualUnmodifiableListView) return _officialPresets;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_officialPresets);
}

 final  List<ExamPreset> _customPresets;
 List<ExamPreset> get customPresets {
  if (_customPresets is EqualUnmodifiableListView) return _customPresets;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_customPresets);
}

 final  Failure? actionFailure;

/// Create a copy of PresetsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PresetsLoadedCopyWith<PresetsLoaded> get copyWith => _$PresetsLoadedCopyWithImpl<PresetsLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PresetsLoaded&&const DeepCollectionEquality().equals(other.officialPresets, _officialPresets)&&const DeepCollectionEquality().equals(other.customPresets, _customPresets)&&(identical(other.actionFailure, actionFailure) || other.actionFailure == actionFailure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_officialPresets),const DeepCollectionEquality().hash(_customPresets),actionFailure);
}

@override
String toString() {
    return 'PresetsState.loaded(officialPresets: $officialPresets, customPresets: $customPresets, actionFailure: $actionFailure)';
}


}

/// @nodoc
abstract mixin class $PresetsLoadedCopyWith<$Res> implements $PresetsStateCopyWith<$Res> {
  factory $PresetsLoadedCopyWith(PresetsLoaded value, $Res Function(PresetsLoaded) _then) = _$PresetsLoadedCopyWithImpl;
@useResult
$Res call({
 List<ExamPreset> officialPresets, List<ExamPreset> customPresets, Failure? actionFailure
});




}
/// @nodoc
class _$PresetsLoadedCopyWithImpl<$Res>
    implements $PresetsLoadedCopyWith<$Res> {
  _$PresetsLoadedCopyWithImpl(this._self, this._then);

  final PresetsLoaded _self;
  final $Res Function(PresetsLoaded) _then;

/// Create a copy of PresetsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? officialPresets = null,Object? customPresets = null,Object? actionFailure = freezed,}) {
  return _then(PresetsLoaded(
officialPresets: null == officialPresets ? _self._officialPresets : officialPresets // ignore: cast_nullable_to_non_nullable
as List<ExamPreset>,customPresets: null == customPresets ? _self._customPresets : customPresets // ignore: cast_nullable_to_non_nullable
as List<ExamPreset>,actionFailure: freezed == actionFailure ? _self.actionFailure : actionFailure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}


}

/// @nodoc


class PresetsFailure implements PresetsState {
  const PresetsFailure(this.failure);
  

 final  Failure failure;

/// Create a copy of PresetsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PresetsFailureCopyWith<PresetsFailure> get copyWith => _$PresetsFailureCopyWithImpl<PresetsFailure>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PresetsFailure&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'PresetsState.failure(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $PresetsFailureCopyWith<$Res> implements $PresetsStateCopyWith<$Res> {
  factory $PresetsFailureCopyWith(PresetsFailure value, $Res Function(PresetsFailure) _then) = _$PresetsFailureCopyWithImpl;
@useResult
$Res call({
 Failure failure
});




}
/// @nodoc
class _$PresetsFailureCopyWithImpl<$Res>
    implements $PresetsFailureCopyWith<$Res> {
  _$PresetsFailureCopyWithImpl(this._self, this._then);

  final PresetsFailure _self;
  final $Res Function(PresetsFailure) _then;

/// Create a copy of PresetsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(PresetsFailure(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}


}

// dart format on
