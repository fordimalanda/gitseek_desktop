import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/api_key_config.dart';
import '../../domain/repositories/settings_repository.dart';
import '../datasources/secure_storage_datasource.dart';

class SettingsRepositoryImpl implements SettingsRepository {
  final SecureStorageDatasource datasource;
  SettingsRepositoryImpl(this.datasource);

  @override
  Future<Either<Failure, List<ApiKeyConfig>>> getApiKeys() async {
    try {
      final keys = await datasource.loadAll();
      return Right(keys);
    } catch (e) {
      return Left(StorageFailure('Failed to load keys: $e'));
    }
  }

  @override
  Future<Either<Failure, void>> saveApiKey(ApiKeyConfig config) async {
    try {
      await datasource.save(config);
      return const Right(null);
    } catch (e) {
      return Left(StorageFailure('Failed to save key: $e'));
    }
  }

  @override
  Future<Either<Failure, void>> deleteApiKey(AiProvider provider) async {
    try {
      await datasource.delete(provider);
      return const Right(null);
    } catch (e) {
      return Left(StorageFailure('Failed to delete key: $e'));
    }
  }
}