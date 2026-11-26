import 'package:exam_clock/ui/features/home/viewmodel/home_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_remote_logging/flutter_remote_logging.dart';
import 'package:injectable/injectable.dart';

/// State controller for the Home feature.
@injectable
class HomeCubit extends Cubit<HomeState> with LoggerMixin<HomeCubit> {
  new() : super(const HomeState.initial());

  /// Initializes the Home screen state.
  void initialize() {
    log.info('Initializing HomeCubit');
    emit(const HomeState.ready());
  }
}
