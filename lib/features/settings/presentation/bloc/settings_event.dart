import 'package:equatable/equatable.dart';
import '../../domain/entities/api_key_config.dart';

abstract class SettingsEvent extends Equatable {
  const SettingsEvent();
  @override
  List<Object?> get props => [];
}

class LoadSettingsEvent extends SettingsEvent {}

class SaveApiKeyEvent extends SettingsEvent {
  final ApiKeyConfig config;
  const SaveApiKeyEvent(this.config);
  @override
  List<Object?> get props => [config];
}