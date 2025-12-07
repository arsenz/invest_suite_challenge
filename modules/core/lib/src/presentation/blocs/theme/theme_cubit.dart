import 'package:flutter_bloc/flutter_bloc.dart';

/// Manages the theme state of the application.
/// State is [bool]: 
/// - true = Neobank Theme (Dark/Neon)
/// - false = Retail Theme (Light/Blue)
class ThemeCubit extends Cubit<bool> {
  ThemeCubit() : super(false); // Default to Retail (Light)

  void toggleTheme() {
    emit(!state);
  }
}


