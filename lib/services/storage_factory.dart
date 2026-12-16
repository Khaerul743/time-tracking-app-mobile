import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import 'local_storage_service.dart';
import 'sqflite_storage_service.dart';
import 'storage_service.dart';

StorageService createStorageService() {
  final rawType =
      dotenv.isInitialized ? dotenv.env['STORAGE_TYPE'] : null;
  final storageType =
      (rawType == null || rawType.trim().isEmpty)
          ? 'sqflite'
          : rawType.toLowerCase().trim();

  if (storageType == 'localstorage' || kIsWeb) {
    return LocalStorageService();
  }
  return SqfliteStorageService();
}

