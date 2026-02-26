import 'dart:async';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../common/enum/filter_theme_enum.dart';

part 'theme_event.dart';
part 'theme_state.dart';
part 'theme_bloc.freezed.dart';

class ThemeBloc extends Bloc<ThemeEvent, ThemeState> {
  ThemeBloc() : super(ThemeState.initial()) {
    on<ThemeEvent>(
          (event, emit) => event.when(
        started: () => _onStarted(emit),
        themeChanged: (theme) => _onThemeChanged(emit, theme),
        toggleTheme: () => _onToggleTheme(emit),
      ),
      transformer: sequential(),
    );
    add(const ThemeEvent.started());
  }

  static const String _themePrefsKey = 'app_theme';

  Future<void> _onStarted(emit) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final savedIndex = prefs.getInt(_themePrefsKey);

      if (savedIndex != null && savedIndex >= 0 && savedIndex < AppTheme.values.length) {
        final savedTheme = AppTheme.values[savedIndex];
        emit(ThemeState(currentTheme: savedTheme));
      }
    } catch (e) {
      emit(state);
    }
  }

  Future<void> _onThemeChanged(emit, AppTheme theme) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt(_themePrefsKey, theme.index);
      emit(ThemeState(currentTheme: theme));
    } catch (e) {
      emit(ThemeState(currentTheme: theme));
    }
  }

  Future<void> _onToggleTheme(emit) async {
    final newTheme = state.currentTheme == AppTheme.light
        ? AppTheme.dark
        : AppTheme.light;
    await _onThemeChanged(emit, newTheme);
  }
}