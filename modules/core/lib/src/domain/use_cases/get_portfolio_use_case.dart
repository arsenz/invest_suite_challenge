import 'package:core/src/data/protos/portfolio.pb.dart';
import 'package:core/src/domain/models/result.dart';



abstract class GetPortfolioUseCase {
  Future<Result<PortfolioOverview>> getPortfolio();
}
