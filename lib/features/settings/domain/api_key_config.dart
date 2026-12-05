// lib/features/settings/domain/api_key_config.dart
enum AiProvider { deepseek, openai, anthropic, kimi, local }

class ApiKeyConfig {
  final AiProvider provider;
  final String apiKey;
  final String? baseUrl;
  final String? modelName;

  ApiKeyConfig({
    required this.provider,
    required this.apiKey,
    this.baseUrl,
    this.modelName,
  });
}