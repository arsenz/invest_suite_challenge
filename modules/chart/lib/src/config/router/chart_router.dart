import 'package:auto_route/auto_route.dart';
import 'package:chart/src/presentation/screens/portfolio_chart_screen.dart';




part 'chart_router.gr.dart';

@AutoRouterConfig()
class ChartRouteModule extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: PortfolioChartRoute.page, initial: true),
  ];
}
