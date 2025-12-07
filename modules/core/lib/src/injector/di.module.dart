//@GeneratedMicroModule;CorePackageModule;package:core/src/injector/di.module.dart
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _i687;

import 'package:core/src/data/protos/portfolio.pbgrpc.dart' as _i685;
import 'package:core/src/data/services/portfolio_service.dart' as _i632;
import 'package:core/src/domain/use_cases/get_portfolio_use_case.dart' as _i316;
import 'package:core/src/injector/core_di_module.dart' as _i232;
import 'package:core/src/presentation/blocs/portfolio/portfolio_cubit.dart' as _i1;
import 'package:grpc/grpc.dart' as _i1017;
import 'package:injectable/injectable.dart' as _i526;

class CorePackageModule extends _i526.MicroPackageModule {
// initializes the registration of main-scope dependencies inside of GetIt
  @override
  _i687.FutureOr<void> init(_i526.GetItHelper gh) {
    final registerModule = _$RegisterModule();
    gh.lazySingleton<_i1017.ClientChannel>(() => registerModule.clientChannel);
    gh.lazySingleton<_i685.PortfolioServiceClient>(
        () => registerModule.getClient(gh<_i1017.ClientChannel>()));
    gh.lazySingleton<_i316.GetPortfolioUseCase>(
        () => _i632.PortfolioService(gh<_i685.PortfolioServiceClient>()));
    gh.factory<_i1.PortfolioCubit>(
        () => _i1.PortfolioCubit(gh<_i316.GetPortfolioUseCase>()));
  }
}

class _$RegisterModule extends _i232.RegisterModule {}
