import 'package:equatable/equatable.dart';

enum AiProvider { deepseek, openai, anthropic, kimi, local }

class ApiKeyConfig extends Equatable {
  final AiProvider provider;
  final String apiKey;
  final String? baseUrl;
  final String? modelName;

  const ApiKeyConfig({
    required this.provider,
    required this.apiKey,
    this.baseUrl,
    this.modelName,
  });

  // Pour sauvegarder/charger en JSON
  Map<String, dynamic> toJson() => {
        'provider': provider.name,
        'apiKey': apiKey,
        'baseUrl': baseUrl,
        'modelName': modelName,
      };

  factory ApiKeyConfig.fromJson(Map<String, dynamic> json) => ApiKeyConfig(
        provider: AiProvider.values.firstWhere((e) => e.name == json['provider']),
        apiKey: json['apiKey'] ?? '',
        baseUrl: json['baseUrl'],
        modelName: json['modelName'],
      );

  @override
  List<Object?> get props => [provider, apiKey, baseUrl, modelName];
}