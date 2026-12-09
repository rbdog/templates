import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../ports/analytics.dart';
import '../ports/app_info.dart';
import '../ports/app_notification.dart';
import '../ports/app_status.dart';
import '../ports/app_store.dart';
import '../ports/auth.dart';
import '../ports/console.dart';
import '../ports/database.dart';
import '../ports/example.dart';
import '../ports/startup.dart';
import '../ports/system_locale.dart';
import '../ports/user.dart';

// usecases が使うポート。実装は起動時に di.dart が渡す

final analyticsPortProvider = Provider<AnalyticsPort>(
  (ref) => throw UnimplementedError(),
);

final appInfoPortProvider = Provider<AppInfoPort>(
  (ref) => throw UnimplementedError(),
);

final appNotificationPortProvider = Provider<AppNotificationPort>(
  (ref) => throw UnimplementedError(),
);

final appStatusPortProvider = Provider<AppStatusPort>(
  (ref) => throw UnimplementedError(),
);

final appStorePortProvider = Provider<AppStorePort>(
  (ref) => throw UnimplementedError(),
);

final authPortProvider = Provider<AuthPort>(
  (ref) => throw UnimplementedError(),
);

final consolePortProvider = Provider<ConsolePort>(
  (ref) => throw UnimplementedError(),
);

final databasePortProvider = Provider<DatabasePort>(
  (ref) => throw UnimplementedError(),
);

final examplePortProvider = Provider<ExamplePort>(
  (ref) => throw UnimplementedError(),
);

final startupPortProvider = Provider<StartupPort>(
  (ref) => throw UnimplementedError(),
);

final systemLocalePortProvider = Provider<SystemLocalePort>(
  (ref) => throw UnimplementedError(),
);

final userPortProvider = Provider<UserPort>(
  (ref) => throw UnimplementedError(),
);
