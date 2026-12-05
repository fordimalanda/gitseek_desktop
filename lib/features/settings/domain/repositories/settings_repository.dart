import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/api_key_config.dart';

abstract class SettingsRepository {
  Future<Either<Failure, List<ApiKeyConfig>>> getApiKeys();
  Future<Either<Failure, void>> saveApiKey(ApiKeyConfig config);
  Future<Either<Failure, void>> deleteApiKey(AiProvider provider);
}