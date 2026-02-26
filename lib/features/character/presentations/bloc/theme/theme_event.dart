part of 'theme_bloc.dart';

@freezed
class ThemeEvent with _$ThemeEvent {
  const factory ThemeEvent.started() = _Started;
  const factory ThemeEvent.themeChanged({
    required AppTheme theme,
  }) = _ThemeChanged;
  const factory ThemeEvent.toggleTheme() = _ToggleTheme;
}