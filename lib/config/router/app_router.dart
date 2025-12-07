import 'package:auto_route/auto_route.dart';
import 'package:chart/chart.dart';

part 'app_router.gr.dart';

@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
    ... ChartRouteModule().routes
  ];
}
