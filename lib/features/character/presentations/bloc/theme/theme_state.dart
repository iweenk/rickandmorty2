part of 'theme_bloc.dart';

@freezed
abstract class ThemeState with _$ThemeState {
  const factory ThemeState({
    @Default(AppTheme.light) AppTheme currentTheme,
  }) = _ThemeState;

  factory ThemeState.initial() => const ThemeState();
}

extension ThemeStateExtension on ThemeState {
  ThemeMode get themeMode {
    switch (currentTheme) {
      case AppTheme.light:
        return ThemeMode.light;
      case AppTheme.dark:
        return ThemeMode.dark;
    }
  }

  bool get isDarkMode => currentTheme == AppTheme.dark;
  bool get isLightMode => currentTheme == AppTheme.light;
}