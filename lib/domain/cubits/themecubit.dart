import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_storage/get_storage.dart';
import 'themestates.dart';

class ThemeCubit extends Cubit<ThemeStates> {
  ThemeCubit() : super(LightThemeStates()); // Default

  void setDarkTheme() {
    emit(DarkThemeStates());
  }

  void setLightTheme() {
    emit(LightThemeStates()); // Used for both Light and System
  }
}
