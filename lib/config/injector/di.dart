import 'dart:async';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:invest_suite_challenge/config/injector/di.config.dart';

@InjectableInit(
  externalPackageModulesBefore: [
  ],
)
Future<GetIt> configureDependencies() async {
  return GetIt.instance.init();
}
