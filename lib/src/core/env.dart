// lib/env.dart
import 'dart:io';
import 'package:dotenv/dotenv.dart';

class Env {
  // 1. A private static variable to hold the loaded state
  static final _env = DotEnv(includePlatformEnvironment: true)..load();

  // 2. A getter to access variables
  static String get(String key) {
    // Check if the key exists in the OS environment (Production)
    // If not, check the .env file (Local Dev)
    return Platform.environment[key] ?? _env[key] ?? '';
  }
}
