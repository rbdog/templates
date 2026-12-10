import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/misc.dart';

import 'adapters/firebase/index.dart';
import 'adapters/platform/index.dart';
import 'adapters/server/index.dart';
import 'domain/debug/index.dart';
import 'fakes/index.dart';
import 'usecases/debug/provider.dart';
import 'usecases/ports.dart';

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

/// 起動時にポートへ実装を渡す
final List<Override> overrides = switch (flavor) {
  Flavor.dev => _devOverrides,
  Flavor.stg || Flavor.prd => _releaseOverrides,
};

/// dev: 外部につながない
final _devOverrides = [
  ..._platformOverrides,
  analyticsPortProvider.overrideWith(
    (ref) => FakeAnalytics(logger: ref.watch(loggerProvider(Layer.fakes))),
  ),
  appNotificationPortProvider.overrideWithValue(const FakeAppNotification()),
  appStatusPortProvider.overrideWith(
    (ref) => FakeAppStatus(logger: ref.watch(loggerProvider(Layer.fakes))),
  ),
  authPortProvider.overrideWith((ref) => FakeAuth()),
  databasePortProvider.overrideWith(
    (ref) => FakeDatabase(logger: ref.watch(loggerProvider(Layer.fakes))),
  ),
  examplePortProvider.overrideWithValue(const FakeExample()),
  startupPortProvider.overrideWith(
    (ref) => FakeStartup(logger: ref.watch(loggerProvider(Layer.fakes))),
  ),
  userPortProvider.overrideWithValue(const FakeUser()),
];

/// stg, prd: Firebase と自前のサーバーにつなぐ
final _releaseOverrides = [
  ..._platformOverrides,
  analyticsPortProvider.overrideWithValue(const FirebaseAnalyticsAdapter()),
  appNotificationPortProvider.overrideWithValue(
    const ServerAppNotificationAdapter(),
  ),
  appStatusPortProvider.overrideWithValue(const FirebaseAppStatusAdapter()),
  authPortProvider.overrideWithValue(const FirebaseAuthAdapter()),
  databasePortProvider.overrideWithValue(const FirebaseDatabaseAdapter()),
  examplePortProvider.overrideWithValue(const ServerExampleAdapter()),
  startupPortProvider.overrideWithValue(const FirebaseStartupAdapter()),
  userPortProvider.overrideWithValue(const ServerUserAdapter()),
];

/// どのフレーバーでも端末につなぐ
final _platformOverrides = [
  logFilterProvider.overrideWithValue(
    kReleaseMode ? _releaseLogFilter : _debugLogFilter,
  ),
  appInfoPortProvider.overrideWithValue(const PlatformAppInfoAdapter()),
  appStorePortProvider.overrideWithValue(const PlatformAppStoreAdapter()),
  consolePortProvider.overrideWithValue(
    kReleaseMode ? const FakeConsole() : const PlatformConsoleAdapter(),
  ),
  systemLocalePortProvider.overrideWith(
    (ref) => PlatformSystemLocaleAdapter(
      logger: ref.watch(loggerProvider(Layer.adapters)),
    ),
  ),
];

const _debugLogFilter = LogFilter(
  minLevel: LogLevel.info,
  layers: Layer.values,
);

const _releaseLogFilter = LogFilter(
  minLevel: LogLevel.error,
  layers: Layer.values,
);
