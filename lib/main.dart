
import 'package:core/core.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:invest_suite_challenge/config/injector/di.dart';
import 'package:invest_suite_challenge/config/router/app_router.dart';

void main() async {
  await configureDependencies();
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    final appRouter = AppRouter();
    return BlocProvider(
      create: (context) => ThemeCubit(),
      child: BlocBuilder<ThemeCubit, bool>(
        builder: (context,isNeobank) {
          return MaterialApp.router(
            darkTheme: AppThemes.neobankTheme,
            theme: AppThemes.retailTheme,
themeMode: isNeobank ? ThemeMode.dark : ThemeMode.light,
            routerConfig: appRouter.config());
        }
      ));
  }
}
