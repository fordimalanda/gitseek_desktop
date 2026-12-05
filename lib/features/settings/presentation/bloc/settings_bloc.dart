import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/repositories/settings_repository.dart';
import 'settings_event.dart';
import 'settings_state.dart';

class SettingsBloc extends Bloc<SettingsEvent, SettingsState> {
  final SettingsRepository repository;

  SettingsBloc(this.repository) : super(SettingsInitial()) {
    on<LoadSettingsEvent>((event, emit) async {
      emit(SettingsLoading());
      final result = await repository.getApiKeys();
      result.fold(
        (failure) => emit(SettingsError(failure.message)),
        (configs) => emit(SettingsLoaded(configs)),
      );
    });

    on<SaveApiKeyEvent>((event, emit) async {
      final currentState = state;
      if (currentState is SettingsLoaded) {
        emit(SettingsLoading());
        final result = await repository.saveApiKey(event.config);
        result.fold(
          (failure) => emit(SettingsError(failure.message)),
          (_) => add(LoadSettingsEvent()), // Reload after save
        );
      }
    });
  }
}