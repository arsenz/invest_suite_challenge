import 'dart:async';
import 'package:core/src/data/protos/portfolio.pbgrpc.dart';
import 'package:core/src/domain/use_cases/get_portfolio_use_case.dart';
import 'package:injectable/injectable.dart';
import 'package:core/src/domain/models/result.dart';

@LazySingleton(as: GetPortfolioUseCase)
class PortfolioService implements GetPortfolioUseCase {
  final PortfolioServiceClient client;
  PortfolioService(this.client);

  @override
  Future<Result<PortfolioOverview>> getPortfolio() async {
    try {
      final response = await client.getPortfolio(Empty());
      return SuccessResult(response);
    } catch (e) {
      if (e is Exception) {
        return ErrorResult(e);
      }
      return ErrorResult(Exception(e.toString()));
    }
  }
}
