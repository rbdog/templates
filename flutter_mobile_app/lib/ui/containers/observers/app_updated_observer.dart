import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../domain/debug/index.dart';
import '../../../domain/support/index.dart';
import '../../../usecases/debug/provider.dart';
import '../../../usecases/support/index.dart';
import '../../presentationals/views/force_update_dialog_view.dart';
import '../../presentationals/views/error_unknown_view.dart';
import '../../presentationals/views/splash_view.dart';

/// 新しいアプリを使うことを保証する Observer
class AppUpdatedObserver extends ConsumerWidget {
  const AppUpdatedObserver({super.key, required this.builder});

  final Widget Function(bool recommendUpdate) builder;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncRule = ref.watch(appUpdateRuleProvider);

    switch (asyncRule) {
      case AsyncData(:final value):
        switch (value) {
          case AppUpdateRule.none:
            return builder(false);

          case AppUpdateRule.recommend:
            return builder(true);

          case AppUpdateRule.force:
            return Stack(
              alignment: Alignment.center,
              children: [
                const SplashView(isLoading: true),
                ForceUpdateDialogView(
                  onPressedOk: () async {
                    final logger = ref.read(loggerProvider(Layer.ui));
                    logger.info('強制アップデート案内');
                    await ref.read(openAppStoreProvider)();
                  },
                ),
              ],
            );
        }
      case AsyncError(:final error, :final stackTrace):
        return ErrorUnknownView(error: error, stackTrace: stackTrace);
      default:
        return const SplashView(isLoading: true);
    }
  }
}
