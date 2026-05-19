import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';

// Events
abstract class LocaleEvent {}

class SetLocaleEvent extends LocaleEvent {
  final Locale locale;
  SetLocaleEvent(this.locale);
}

// State
class LocaleState {
  final Locale locale;
  LocaleState(this.locale);
}

// Bloc
class LocaleBloc extends Bloc<LocaleEvent, LocaleState> {
  LocaleBloc() : super(LocaleState(const Locale('en'))) {
    on<SetLocaleEvent>((event, emit) {
      emit(LocaleState(event.locale));
    });
  }
}