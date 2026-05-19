import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';

// Events
abstract class ThemeEvent {}
class ToggleThemeEvent extends ThemeEvent {}
class SetThemeEvent extends ThemeEvent {
  final ThemeMode mode;
  SetThemeEvent(this.mode);
}

// State
class ThemeState {
  final ThemeMode mode;
  ThemeState(this.mode);
}

// Bloc
class ThemeBloc extends Bloc<ThemeEvent, ThemeState> {
  ThemeBloc() : super(ThemeState(ThemeMode.dark)) {
    on<SetThemeEvent>((event, emit) {
      emit(ThemeState(event.mode));
    });
    on<ToggleThemeEvent>((event, emit) {
      final newMode = state.mode == ThemeMode.dark
          ? ThemeMode.light
          : ThemeMode.dark;
      emit(ThemeState(newMode));
    });
  }
}