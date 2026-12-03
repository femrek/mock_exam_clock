// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:audioplayers/audioplayers.dart' as _i656;
import 'package:exam_clock/config/env/app_env.dart' as _i937;
import 'package:exam_clock/config/env/dev_env.dart' as _i432;
import 'package:exam_clock/config/env/prod_env.dart' as _i700;
import 'package:exam_clock/data/datasources/objectbox_store.dart' as _i261;
import 'package:exam_clock/data/network/invoker/logger_network_invoker.dart'
    as _i458;
import 'package:exam_clock/data/repositories/active_session_repository_impl.dart'
    as _i326;
import 'package:exam_clock/data/repositories/device_control_repository_impl.dart'
    as _i256;
import 'package:exam_clock/data/repositories/exam_preset_repository_impl.dart'
    as _i584;
import 'package:exam_clock/data/repositories/logging_repository_impl.dart'
    as _i803;
import 'package:exam_clock/data/repositories/session_history_repository_impl.dart'
    as _i222;
import 'package:exam_clock/data/repositories/settings_repository_impl.dart'
    as _i644;
import 'package:exam_clock/di/modules/storage_module.dart' as _i156;
import 'package:exam_clock/domain/repositories/active_session_repository.dart'
    as _i975;
import 'package:exam_clock/domain/repositories/device_control_repository.dart'
    as _i883;
import 'package:exam_clock/domain/repositories/exam_preset_repository.dart'
    as _i141;
import 'package:exam_clock/domain/repositories/logging_repository.dart'
    as _i110;
import 'package:exam_clock/domain/repositories/session_history_repository.dart'
    as _i732;
import 'package:exam_clock/domain/repositories/settings_repository.dart'
    as _i183;
import 'package:exam_clock/domain/use_cases/history/clear_session_history_use_case.dart'
    as _i253;
import 'package:exam_clock/domain/use_cases/history/delete_session_history_use_case.dart'
    as _i876;
import 'package:exam_clock/domain/use_cases/history/get_session_history_use_case.dart'
    as _i257;
import 'package:exam_clock/domain/use_cases/history/record_exam_session_use_case.dart'
    as _i996;
import 'package:exam_clock/domain/use_cases/presets/delete_exam_preset_use_case.dart'
    as _i823;
import 'package:exam_clock/domain/use_cases/presets/get_exam_presets_use_case.dart'
    as _i221;
import 'package:exam_clock/domain/use_cases/presets/get_selected_preset_id_use_case.dart'
    as _i795;
import 'package:exam_clock/domain/use_cases/presets/save_exam_preset_use_case.dart'
    as _i1030;
import 'package:exam_clock/domain/use_cases/presets/save_selected_preset_id_use_case.dart'
    as _i42;
import 'package:exam_clock/domain/use_cases/session/clear_active_session_use_case.dart'
    as _i647;
import 'package:exam_clock/domain/use_cases/session/get_active_session_use_case.dart'
    as _i356;
import 'package:exam_clock/domain/use_cases/session/get_dnd_status_use_case.dart'
    as _i415;
import 'package:exam_clock/domain/use_cases/session/request_dnd_permission_use_case.dart'
    as _i380;
import 'package:exam_clock/domain/use_cases/session/save_active_session_use_case.dart'
    as _i192;
import 'package:exam_clock/domain/use_cases/session/start_exam_session_use_case.dart'
    as _i300;
import 'package:exam_clock/domain/use_cases/session/stop_exam_session_use_case.dart'
    as _i1049;
import 'package:exam_clock/domain/use_cases/session/trigger_exam_alert_use_case.dart'
    as _i506;
import 'package:exam_clock/domain/use_cases/settings/get_settings_use_case.dart'
    as _i140;
import 'package:exam_clock/domain/use_cases/settings/update_settings_use_case.dart'
    as _i796;
import 'package:exam_clock/routing/app_router.dart' as _i395;
import 'package:exam_clock/ui/core/bloc/settings/settings_cubit.dart' as _i114;
import 'package:exam_clock/ui/features/clock/viewmodel/clock_cubit.dart'
    as _i447;
import 'package:exam_clock/ui/features/history/viewmodel/history_cubit.dart'
    as _i168;
import 'package:exam_clock/ui/features/presets/viewmodel/preset_editor_cubit.dart'
    as _i1052;
import 'package:exam_clock/ui/features/presets/viewmodel/presets_cubit.dart'
    as _i965;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;
import 'package:uuid/uuid.dart' as _i706;

const String _dev = 'dev';
const String _prod = 'prod';

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final storageModule = _$StorageModule();
    await gh.singletonAsync<_i460.SharedPreferences>(
      () => storageModule.sharedPreferences,
      preResolve: true,
    );
    await gh.singletonAsync<_i261.ObjectBoxStore>(
      () => storageModule.objectBoxStore,
      preResolve: true,
    );
    gh.singleton<_i395.AppRouter>(() => _i395.AppRouter());
    gh.lazySingleton<_i656.AudioPlayer>(() => storageModule.audioPlayer);
    gh.lazySingleton<_i706.Uuid>(() => storageModule.uuid);
    gh.lazySingleton<_i975.ActiveSessionRepository>(
      () => _i326.ActiveSessionRepositoryImpl(gh<_i460.SharedPreferences>()),
    );
    gh.lazySingleton<_i183.SettingsRepository>(
      () => _i644.SettingsRepositoryImpl(gh<_i460.SharedPreferences>()),
    );
    gh.singleton<_i937.AppEnv>(() => _i432.DevEnv(), registerFor: {_dev});
    gh.lazySingleton<_i732.SessionHistoryRepository>(
      () => _i222.SessionHistoryRepositoryImpl(gh<_i261.ObjectBoxStore>()),
    );
    gh.factory<_i253.ClearSessionHistoryUseCase>(
      () => _i253.ClearSessionHistoryUseCase(
        gh<_i732.SessionHistoryRepository>(),
      ),
    );
    gh.factory<_i876.DeleteSessionHistoryUseCase>(
      () => _i876.DeleteSessionHistoryUseCase(
        gh<_i732.SessionHistoryRepository>(),
      ),
    );
    gh.factory<_i257.GetSessionHistoryUseCase>(
      () =>
          _i257.GetSessionHistoryUseCase(gh<_i732.SessionHistoryRepository>()),
    );
    gh.factory<_i996.RecordExamSessionUseCase>(
      () =>
          _i996.RecordExamSessionUseCase(gh<_i732.SessionHistoryRepository>()),
    );
    gh.lazySingleton<_i141.ExamPresetRepository>(
      () => _i584.ExamPresetRepositoryImpl(
        gh<_i261.ObjectBoxStore>(),
        gh<_i460.SharedPreferences>(),
      ),
    );
    gh.singleton<_i937.AppEnv>(() => _i700.ProdEnv(), registerFor: {_prod});
    gh.factory<_i647.ClearActiveSessionUseCase>(
      () =>
          _i647.ClearActiveSessionUseCase(gh<_i975.ActiveSessionRepository>()),
    );
    gh.factory<_i356.GetActiveSessionUseCase>(
      () => _i356.GetActiveSessionUseCase(gh<_i975.ActiveSessionRepository>()),
    );
    gh.factory<_i192.SaveActiveSessionUseCase>(
      () => _i192.SaveActiveSessionUseCase(gh<_i975.ActiveSessionRepository>()),
    );
    gh.lazySingleton<_i883.DeviceControlRepository>(
      () => _i256.DeviceControlRepositoryImpl(gh<_i656.AudioPlayer>()),
    );
    gh.singleton<_i458.LoggerNetworkInvoker>(
      () => _i458.LoggerNetworkInvoker(gh<_i937.AppEnv>()),
    );
    gh.factory<_i415.GetDndStatusUseCase>(
      () => _i415.GetDndStatusUseCase(gh<_i883.DeviceControlRepository>()),
    );
    gh.factory<_i380.RequestDndPermissionUseCase>(
      () => _i380.RequestDndPermissionUseCase(
        gh<_i883.DeviceControlRepository>(),
      ),
    );
    gh.factory<_i168.HistoryCubit>(
      () => _i168.HistoryCubit(
        gh<_i257.GetSessionHistoryUseCase>(),
        gh<_i876.DeleteSessionHistoryUseCase>(),
        gh<_i253.ClearSessionHistoryUseCase>(),
      ),
    );
    gh.factory<_i823.DeleteExamPresetUseCase>(
      () => _i823.DeleteExamPresetUseCase(gh<_i141.ExamPresetRepository>()),
    );
    gh.factory<_i221.GetExamPresetsUseCase>(
      () => _i221.GetExamPresetsUseCase(gh<_i141.ExamPresetRepository>()),
    );
    gh.factory<_i795.GetSelectedPresetIdUseCase>(
      () => _i795.GetSelectedPresetIdUseCase(gh<_i141.ExamPresetRepository>()),
    );
    gh.factory<_i1030.SaveExamPresetUseCase>(
      () => _i1030.SaveExamPresetUseCase(gh<_i141.ExamPresetRepository>()),
    );
    gh.factory<_i42.SaveSelectedPresetIdUseCase>(
      () => _i42.SaveSelectedPresetIdUseCase(gh<_i141.ExamPresetRepository>()),
    );
    gh.factory<_i300.StartExamSessionUseCase>(
      () => _i300.StartExamSessionUseCase(
        gh<_i183.SettingsRepository>(),
        gh<_i883.DeviceControlRepository>(),
      ),
    );
    gh.factory<_i1049.StopExamSessionUseCase>(
      () => _i1049.StopExamSessionUseCase(
        gh<_i183.SettingsRepository>(),
        gh<_i883.DeviceControlRepository>(),
      ),
    );
    gh.factory<_i506.TriggerExamAlertUseCase>(
      () => _i506.TriggerExamAlertUseCase(
        gh<_i183.SettingsRepository>(),
        gh<_i883.DeviceControlRepository>(),
      ),
    );
    gh.factory<_i140.GetSettingsUseCase>(
      () => _i140.GetSettingsUseCase(
        gh<_i183.SettingsRepository>(),
        gh<_i883.DeviceControlRepository>(),
      ),
    );
    await gh.singletonAsync<_i110.LoggingRepository>(
      () => _i803.LoggingRepositoryImpl.create(
        gh<_i458.LoggerNetworkInvoker>(),
        gh<_i937.AppEnv>(),
        gh<_i183.SettingsRepository>(),
      ),
      preResolve: true,
    );
    gh.factory<_i447.ClockCubit>(
      () => _i447.ClockCubit(
        gh<_i221.GetExamPresetsUseCase>(),
        gh<_i795.GetSelectedPresetIdUseCase>(),
        gh<_i42.SaveSelectedPresetIdUseCase>(),
        gh<_i356.GetActiveSessionUseCase>(),
        gh<_i192.SaveActiveSessionUseCase>(),
        gh<_i647.ClearActiveSessionUseCase>(),
        gh<_i300.StartExamSessionUseCase>(),
        gh<_i1049.StopExamSessionUseCase>(),
        gh<_i506.TriggerExamAlertUseCase>(),
        gh<_i996.RecordExamSessionUseCase>(),
      ),
    );
    gh.factory<_i1052.PresetEditorCubit>(
      () => _i1052.PresetEditorCubit(
        gh<_i1030.SaveExamPresetUseCase>(),
        gh<_i706.Uuid>(),
      ),
    );
    gh.factory<_i965.PresetsCubit>(
      () => _i965.PresetsCubit(
        gh<_i221.GetExamPresetsUseCase>(),
        gh<_i823.DeleteExamPresetUseCase>(),
      ),
    );
    gh.factory<_i796.UpdateSettingsUseCase>(
      () => _i796.UpdateSettingsUseCase(
        gh<_i183.SettingsRepository>(),
        gh<_i883.DeviceControlRepository>(),
        gh<_i110.LoggingRepository>(),
      ),
    );
    gh.lazySingleton<_i114.SettingsCubit>(
      () => _i114.SettingsCubit(
        gh<_i140.GetSettingsUseCase>(),
        gh<_i796.UpdateSettingsUseCase>(),
        gh<_i415.GetDndStatusUseCase>(),
        gh<_i380.RequestDndPermissionUseCase>(),
        gh<_i506.TriggerExamAlertUseCase>(),
      ),
    );
    return this;
  }
}

class _$StorageModule extends _i156.StorageModule {}
