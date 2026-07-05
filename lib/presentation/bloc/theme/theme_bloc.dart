import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../data/repositories/settings_repository_impl.dart';

// Events
abstract class ThemeEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadTheme extends ThemeEvent {}
class ToggleTheme extends ThemeEvent {}

// State
class ThemeState extends Equatable {
  final ThemeMode themeMode;
  const ThemeState(this.themeMode);
  @override
  List<Object?> get props => [themeMode];
}

// Bloc
class ThemeBloc extends Bloc<ThemeEvent, ThemeState> {
  final SettingsRepository repository;

  ThemeBloc(this.repository) : super(const ThemeState(ThemeMode.light)) {
    on<LoadTheme>((event, emit) {
      final mode = repository.getThemeMode();
      emit(ThemeState(mode));
    });

    on<ToggleTheme>((event, emit) async {
      final newMode = state.themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
      await repository.setThemeMode(newMode);
      emit(ThemeState(newMode));
    });
  }
}
