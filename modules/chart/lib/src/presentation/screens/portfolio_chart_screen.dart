import 'package:auto_route/auto_route.dart';
import 'package:chart/src/presentation/widgets/chart_widget.dart';
import 'package:core/core.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:grpc/grpc.dart';
import 'package:intl/intl.dart';

@RoutePage()
class PortfolioChartScreen extends StatelessWidget {
  const PortfolioChartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
        return Scaffold(
          appBar: AppBar(
            scrolledUnderElevation: 0.0,
            actions: [
              Icon(isDark ? Icons.nightlife : Icons.sunny),
              Switch(
                value: isDark,
                onChanged: (_) {
                  context.read<ThemeCubit>().toggleTheme();
                },
              ),
            ],
          ),
          body: SafeArea(
            child: BlocProvider<PortfolioCubit>(
              create: (BuildContext context) =>
                  GetIt.instance.get<PortfolioCubit>(),
              child: BlocBuilder<PortfolioCubit, PortfolioState>(
                builder: (context, state) {
                  return state.portfolioStatus.when(
                    success: (portfolio) {
                      final moneyFormatter = NumberFormat.currency(
                        symbol: portfolio.totalBalance.currencySymbol,
                        decimalDigits: 2,
                      );
                      return Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text('Total Balance'),
                          Text(
                            moneyFormatter.format(
                              portfolio.totalBalance.asDouble,
                            ),
                            style: headline,
                          ),
                          InteractivePortfolioChart(portfolio: portfolio),
                          // Assets
                          Expanded(
                            child: AssetList(
                              portfolio: portfolio,
                              moneyFormatter: moneyFormatter,
                            ),
                          ),
                        ],
                      );
                    },
                    initial: () {
                      return SizedBox();
                    },
                    loading: () {
                      return CircularProgressIndicator();
                    },
                    failure: (failure) {
                      if (failure is GrpcError) {
                        return Center(
                          child: Text(
                            '''The app relies on a localhost gRPC server, so please 
                      \n 1. Use a simulator
                        \n 2. Run the local gRPC server first with "dart bin/server.dart" OR by running the
                        "InvestSuite: Full Stack" 
                        debug configuration in VSCode''',
                            textAlign: TextAlign.center,
                          ),
                        );
                      }
                      return Text(failure.toString());
                    },
                  );
                },
              ),
            ),
          ),
        );
      }
}

class AssetList extends StatelessWidget {
  final PortfolioOverview portfolio;
  const AssetList({
    super.key,
    required this.moneyFormatter,
    required this.portfolio,
  });

  final NumberFormat moneyFormatter;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: portfolio.assets.length,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            padding: EdgeInsets.all(20.0),
            decoration: BoxDecoration(
              border: Border.all(color: Theme.of(context).dividerColor,),
              color: Theme.of(context).cardColor,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(Icons.currency_bitcoin),
                    Text(portfolio.assets[index].name),
                  ],
                ),
                Text(
                  moneyFormatter.format(
                    portfolio.assets[index].currentPrice.asDouble,
                  ),
                  style: title,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
