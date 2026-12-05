import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../domain/entities/api_key_config.dart';

class SecureStorageDatasource {
  final FlutterSecureStorage _storage;
  static const String _keysKey = 'gitseek_api_keys';

  SecureStorageDatasource(this._storage);

  Future<List<ApiKeyConfig>> loadAll() async {
    final data = await _storage.read(key: _keysKey);
    if (data == null || data.isEmpty) return [];
    
    final List<dynamic> decoded = jsonDecode(data);
    return decoded.map((e) => ApiKeyConfig.fromJson(e)).toList();
  }

  Future<void> save(ApiKeyConfig config) async {
    final current = await loadAll();
    final updated = current.where((c) => c.provider != config.provider).toList()
      ..add(config);
      
    final encoded = jsonEncode(updated.map((e) => e.toJson()).toList());
    await _storage.write(key: _keysKey, value: encoded);
  }

  Future<void> delete(AiProvider provider) async {
    final current = await loadAll();
    final updated = current.where((c) => c.provider != provider).toList();
    
    final encoded = jsonEncode(updated.map((e) => e.toJson()).toList());
    await _storage.write(key: _keysKey, value: encoded);
  }
}