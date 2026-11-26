import 'package:exam_clock/core/error/failure.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'home_state.freezed.dart';

/// Immutable UI state for the Home feature.
@freezed
sealed class HomeState with _$HomeState {
  const factory initial() = HomeInitial;
  const factory ready() = HomeReady;
  const factory failure(Failure failure) = HomeFailure;
}
