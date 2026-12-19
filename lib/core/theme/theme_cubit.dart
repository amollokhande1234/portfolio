// Flutter's bundled Material library is used to avoid an extra dependency.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  final SharedPreferences? preferences;
  ThemeCubit({this.preferences})
    : super(_read(preferences?.getString('theme_mode')));

  static ThemeMode _read(String? value) => ThemeMode.values.firstWhere(
    (mode) => mode.name == value,
    orElse: () => ThemeMode.system,
  );

  Future<void> change(ThemeMode mode) async {
    emit(mode);
    await preferences?.setString('theme_mode', mode.name);
  }
}
