import 'package:auto_route/auto_route.dart';
import 'package:exam_clock/routing/app_router.gr.dart';
import 'package:injectable/injectable.dart';

/// Main application router built with `auto_route`.
@singleton
@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: HomeRoute.page, initial: true),
  ];
}
