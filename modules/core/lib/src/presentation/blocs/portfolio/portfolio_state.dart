import 'package:core/src/data/protos/portfolio.pb.dart';
import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'portfolio_state.freezed.dart';

@freezed
sealed class PortfolioState with _$PortfolioState {
  const PortfolioState._();

  const factory PortfolioState({required PortfolioStatus portfolioStatus,}) =
      _PortfolioState;
}

@freezed
sealed class PortfolioStatus with _$PortfolioStatus {
  const factory PortfolioStatus.initial() = PortfolioInitial;

  const factory PortfolioStatus.loading() = PortfolioLoading;

  const factory PortfolioStatus.success(PortfolioOverview portfolio) = PortfolioSuccess;

  const factory PortfolioStatus.failure(Exception exception) =
      PortfolioFailure;
}

