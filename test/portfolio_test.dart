import 'package:bloc_test/bloc_test.dart';
import 'package:core/core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:fixnum/fixnum.dart';

// Core imports
import 'package:core/src/data/protos/portfolio.pb.dart';
import 'package:core/src/domain/models/result.dart';
import 'package:core/src/domain/use_cases/get_portfolio_use_case.dart';
import 'package:core/src/presentation/blocs/portfolio/portfolio_state.dart';




class MockGetPortfolioUseCase extends Mock implements GetPortfolioUseCase {}

void main() {
  group('PortfolioCubit', () {
    late MockGetPortfolioUseCase mockUseCase;

    // Helper to generate a dummy proto object
    PortfolioOverview createMockOverview() {
      return PortfolioOverview()
        ..totalBalance = (Money()..amount = Int64(1000)..currency = Currency.USD)
        ..assets.add(Asset()..name = 'Test Stock');
    }

    setUp(() {
      mockUseCase = MockGetPortfolioUseCase();
    });

    blocTest<PortfolioCubit, PortfolioState>(
      'emits [success] when data is fetched successfully on init',
      setUp: () {
        // Arrange: UseCase returns SuccessResult
        when(() => mockUseCase.getPortfolio()).thenAnswer(
          (_) async => SuccessResult(createMockOverview()),
        );
      },
      // Build triggers the constructor, which calls loadPortfolio()
      build: () => PortfolioCubit(mockUseCase),
      expect: () => [
        // We check that the status inside the state is success
        isA<PortfolioState>().having(
          (s) => s.portfolioStatus.maybeWhen(success: (_) => true, orElse: () => false),
          'portfolioStatus is success',
          true,
        ),
      ],
    );

    blocTest<PortfolioCubit, PortfolioState>(
      'emits [failure] when useCase returns ErrorResult on init',
      setUp: () {
        // Arrange: UseCase returns ErrorResult
        when(() => mockUseCase.getPortfolio()).thenAnswer(
          (_) async => ErrorResult(Exception('RPC Error')),
        );
      },
      build: () => PortfolioCubit(mockUseCase),
      expect: () => [
        // We check that the status inside the state is failure
        isA<PortfolioState>().having(
          (s) => s.portfolioStatus.maybeWhen(failure: (_) => true, orElse: () => false),
          'portfolioStatus is failure',
          true,
        ),
      ],
    );
  });
}