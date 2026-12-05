import 'package:equatable/equatable.dart';
import '../../domain/entities/api_key_config.dart';

abstract class SettingsState extends Equatable {
  const SettingsState();
  @override
  List<Object?> get props => [];
}

class SettingsInitial extends SettingsState {}
class SettingsLoading extends SettingsState {}

class SettingsLoaded extends SettingsState {
  final List<ApiKeyConfig> configs;
  const SettingsLoaded(this.configs);
  @override
  List<Object?> get props => [configs];
}

class SettingsError extends SettingsState {
  final String message;
  const SettingsError(this.message);
  @override
  List<Object?> get props => [message];
}