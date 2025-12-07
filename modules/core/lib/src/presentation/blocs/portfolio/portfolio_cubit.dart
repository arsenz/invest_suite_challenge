import 'dart:async';
import 'package:core/src/domain/models/result.dart';
import 'package:core/src/domain/use_cases/get_portfolio_use_case.dart';
import 'package:core/src/presentation/blocs/portfolio/portfolio_state.dart';
import 'package:injectable/injectable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
export 'portfolio_state.dart';

@injectable
class PortfolioCubit extends Cubit<PortfolioState> {
  final GetPortfolioUseCase _getPortfolioUseCase;
  PortfolioCubit(this._getPortfolioUseCase)
    : super(PortfolioState(portfolioStatus: PortfolioStatus.initial())) {
    loadPortfolio();
  }
  Future<void> loadPortfolio() async {
    final result = await _getPortfolioUseCase.getPortfolio();
    switch (result) {
      case SuccessResult():
        emit(
          state.copyWith(
            portfolioStatus: PortfolioStatus.success(result.value),
          ),
        );
        break;
      case ErrorResult():
        emit(
          state.copyWith(
            portfolioStatus: PortfolioStatus.failure(result.exception),
          ),
        );
    }
  }
}
