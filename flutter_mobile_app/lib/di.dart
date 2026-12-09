import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'ports/app_info.dart';
import 'ports/app_store.dart';
import 'ports/console.dart';
import 'ports/example.dart';
import 'ports/analytics.dart';
import 'ports/auth.dart';
import 'ports/startup.dart';
import 'ports/database.dart';
import 'ports/app_status.dart';
import 'ports/app_notification.dart';
import 'ports/system_locale.dart';
import 'ports/user.dart';
import 'adapters/app_info/index.dart' as app_info;
import 'adapters/app_store/index.dart' as app_store;
import 'adapters/console/index.dart' as console;
import 'adapters/example_service/index.dart' as example_service;
import 'adapters/firebase_analytics/index.dart' as firebase_analytics;
import 'adapters/firebase_auth/index.dart' as firebase_auth;
import 'adapters/firebase_core/index.dart' as firebase_core;
import 'adapters/firebase_firestore/index.dart' as firebase_firestore;
import 'adapters/firebase_remote_config/index.dart' as firebase_remote_config;
import 'adapters/notification_api/index.dart' as notification_api;
import 'adapters/system_locale/index.dart' as system_locale;
import 'adapters/user_api/index.dart' as user_api;
import 'domain/debug/index.dart';
import 'usecases/debug/provider.dart';

/// 起動中のフレーバー
final flavor = _flavorOf(appFlavor);

Flavor _flavorOf(String? name) {
  switch (name) {
    case 'dev':
      return Flavor.dev;
    case 'stg':
      return Flavor.stg;
    case 'prd':
      return Flavor.prd;
    default:
      debugPrint('flavor が指定されていません. dev を使用します.');
      return Flavor.dev;
  }
}

/// Example
final examplePortProvider = Provider<ExamplePort>((ref) {
  return switch (flavor) {
    Flavor.dev => example_service.ImplDev(),
    Flavor.stg => example_service.ImplStg(),
    Flavor.prd => example_service.ImplPrd(),
  };
});

/// アプリ情報
final appInfoPortProvider = Provider<AppInfoPort>((ref) {
  final logger = ref.watch(loggerProvider(Layer.adapters));

  return app_info.ImplDefault(logger: logger);
});

/// アプリストア
final appStorePortProvider = Provider<AppStorePort>((ref) {
  return app_store.ImplDefault();
});

/// コンソール
final consolePortProvider = Provider.autoDispose<ConsolePort>((ref) {
  const debugConsole = console.ImplDefault();
  const releaseConsole = console.ImplDisabled();
  return kReleaseMode ? releaseConsole : debugConsole;
});

/// Firebase Analytics
final analyticsPortProvider = Provider<AnalyticsPort>((ref) {
  final logger = ref.watch(loggerProvider(Layer.adapters));

  return switch (flavor) {
    Flavor.dev => firebase_analytics.ImplDev(logger: logger),
    Flavor.stg => firebase_analytics.ImplStg(),
    Flavor.prd => firebase_analytics.ImplPrd(),
  };
});

/// Firebase Auth
final authPortProvider = Provider<AuthPort>((ref) {
  return switch (flavor) {
    Flavor.dev => firebase_auth.ImplDev(),
    Flavor.stg => firebase_auth.ImplStg(),
    Flavor.prd => firebase_auth.ImplPrd(),
  };
});

/// Firebase Core
final startupPortProvider = Provider<StartupPort>((ref) {
  final logger = ref.watch(loggerProvider(Layer.adapters));

  return switch (flavor) {
    Flavor.dev => firebase_core.ImplDev(logger: logger),
    Flavor.stg => firebase_core.ImplStg(),
    Flavor.prd => firebase_core.ImplPrd(),
  };
});

/// Firebase Firestore
final databasePortProvider = Provider<DatabasePort>((ref) {
  final logger = ref.watch(loggerProvider(Layer.adapters));

  return switch (flavor) {
    Flavor.dev => firebase_firestore.ImplDev(logger: logger),
    Flavor.stg => firebase_firestore.ImplStg(),
    Flavor.prd => firebase_firestore.ImplPrd(),
  };
});

/// Firebase Remote Config
final appStatusPortProvider = Provider<AppStatusPort>((ref) {
  final logger = ref.watch(loggerProvider(Layer.adapters));

  return switch (flavor) {
    Flavor.dev => firebase_remote_config.ImplDev(logger: logger),
    Flavor.stg => firebase_remote_config.ImplStg(),
    Flavor.prd => firebase_remote_config.ImplPrd(),
  };
});

/// 通知用のAPI
final appNotificationPortProvider = Provider<AppNotificationPort>((ref) {
  return switch (flavor) {
    Flavor.dev => notification_api.ImplDev(),
    Flavor.stg => notification_api.ImplStg(),
    Flavor.prd => notification_api.ImplPrd(),
  };
});

/// System Locale
final systemLocalePortProvider = Provider<SystemLocalePort>((ref) {
  final logger = ref.watch(loggerProvider(Layer.adapters));

  return system_locale.ImplDefault(logger: logger);
});

/// ユーザー API
final userPortProvider = Provider<UserPort>((ref) {
  return switch (flavor) {
    Flavor.dev => user_api.ImplDev(),
    Flavor.stg => user_api.ImplStg(),
    Flavor.prd => user_api.ImplPrd(),
  };
});
