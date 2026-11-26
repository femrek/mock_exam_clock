// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:exam_clock/config/env/app_env.dart' as _i937;
import 'package:exam_clock/config/env/dev_env.dart' as _i432;
import 'package:exam_clock/config/env/prod_env.dart' as _i700;
import 'package:exam_clock/data/network/invoker/logger_network_invoker.dart'
    as _i458;
import 'package:exam_clock/di/modules/logger_module.dart' as _i266;
import 'package:exam_clock/routing/app_router.dart' as _i395;
import 'package:exam_clock/ui/features/home/viewmodel/home_cubit.dart' as _i472;
import 'package:flutter_remote_logging/flutter_remote_logging.dart' as _i291;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

const String _dev = 'dev';
const String _prod = 'prod';

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final loggerModule = _$LoggerModule();
    gh.factory<_i472.HomeCubit>(() => _i472.HomeCubit());
    gh.singleton<_i395.AppRouter>(() => _i395.AppRouter());
    gh.singleton<_i937.AppEnv>(() => _i432.DevEnv(), registerFor: {_dev});
    gh.singleton<_i937.AppEnv>(() => _i700.ProdEnv(), registerFor: {_prod});
    gh.singleton<_i458.LoggerNetworkInvoker>(
      () => _i458.LoggerNetworkInvoker(gh<_i937.AppEnv>()),
    );
    await gh.singletonAsync<_i291.RemoteLogging>(
      () => loggerModule.initRemoteLogging(
        gh<_i458.LoggerNetworkInvoker>(),
        gh<_i937.AppEnv>(),
      ),
      preResolve: true,
    );
    return this;
  }
}

class _$LoggerModule extends _i266.LoggerModule {}
