import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'adapters/firebase/index.dart';
import 'adapters/platform/index.dart';
import 'adapters/server/index.dart';
import 'domain/debug/index.dart';
import 'fakes/index.dart';
import 'ports/analytics.dart';
import 'ports/app_info.dart';
import 'ports/app_notification.dart';
import 'ports/app_status.dart';
import 'ports/app_store.dart';
import 'ports/auth.dart';
import 'ports/console.dart';
import 'ports/database.dart';
import 'ports/example.dart';
import 'ports/startup.dart';
import 'ports/system_locale.dart';
import 'ports/user.dart';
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
    Flavor.dev => const FakeExample(),
    Flavor.stg || Flavor.prd => const ServerExampleAdapter(),
  };
});

/// アプリ情報
final appInfoPortProvider = Provider<AppInfoPort>((ref) {
  return const PlatformAppInfoAdapter();
});

/// アプリストア
final appStorePortProvider = Provider<AppStorePort>((ref) {
  return const PlatformAppStoreAdapter();
});

/// コンソール
final consolePortProvider = Provider.autoDispose<ConsolePort>((ref) {
  return kReleaseMode ? const FakeConsole() : const PlatformConsoleAdapter();
});

/// アナリティクス
final analyticsPortProvider = Provider<AnalyticsPort>((ref) {
  return switch (flavor) {
    Flavor.dev => FakeAnalytics(logger: ref.watch(loggerProvider(Layer.fakes))),
    Flavor.stg || Flavor.prd => const FirebaseAnalyticsAdapter(),
  };
});

/// 認証
final authPortProvider = Provider<AuthPort>((ref) {
  return switch (flavor) {
    Flavor.dev => FakeAuth(),
    Flavor.stg || Flavor.prd => const FirebaseAuthAdapter(),
  };
});

/// 起動の準備
final startupPortProvider = Provider<StartupPort>((ref) {
  return switch (flavor) {
    Flavor.dev => FakeStartup(logger: ref.watch(loggerProvider(Layer.fakes))),
    Flavor.stg || Flavor.prd => const FirebaseStartupAdapter(),
  };
});

/// データベース
final databasePortProvider = Provider<DatabasePort>((ref) {
  return switch (flavor) {
    Flavor.dev => FakeDatabase(logger: ref.watch(loggerProvider(Layer.fakes))),
    Flavor.stg || Flavor.prd => const FirebaseDatabaseAdapter(),
  };
});

/// アプリの提供状況
final appStatusPortProvider = Provider<AppStatusPort>((ref) {
  return switch (flavor) {
    Flavor.dev => FakeAppStatus(logger: ref.watch(loggerProvider(Layer.fakes))),
    Flavor.stg || Flavor.prd => const FirebaseAppStatusAdapter(),
  };
});

/// アプリからのお知らせ
final appNotificationPortProvider = Provider<AppNotificationPort>((ref) {
  return switch (flavor) {
    Flavor.dev => const FakeAppNotification(),
    Flavor.stg || Flavor.prd => const ServerAppNotificationAdapter(),
  };
});

/// 端末のロケール
final systemLocalePortProvider = Provider<SystemLocalePort>((ref) {
  final logger = ref.watch(loggerProvider(Layer.adapters));
  return PlatformSystemLocaleAdapter(logger: logger);
});

/// ユーザー
final userPortProvider = Provider<UserPort>((ref) {
  return switch (flavor) {
    Flavor.dev => const FakeUser(),
    Flavor.stg || Flavor.prd => const ServerUserAdapter(),
  };
});
