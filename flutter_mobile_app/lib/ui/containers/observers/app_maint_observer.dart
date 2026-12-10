import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../domain/support/index.dart';
import '../../../usecases/support/provider.dart';
import '../../presentationals/views/error_unknown_view.dart';
import '../../presentationals/views/maint_view.dart';
import '../../presentationals/views/maint_soon_banner_view.dart';
import '../../presentationals/views/splash_view.dart';

/// メンテナンス状態を管理している Observer
class AppMaintObserver extends ConsumerWidget {
  const AppMaintObserver({super.key, required this.builder});

  final Widget Function() builder;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncAnnounce = ref.watch(appMaintAnnounceProvider);

    switch (asyncAnnounce) {
      case AsyncData(:final value):
        switch (value) {
          case AppMaintAnnounceNone():
            return builder();
          case AppMaintAnnounceSoon(:final startAt, :final endAt):
            return Scaffold(
              body: Column(
                children: [
                  MaintSoonBannerView(startAt: startAt, endAt: endAt),
                  Expanded(child: builder()),
                ],
              ),
            );
          case AppMaintAnnounceInProgress(:final endAt):
            return MaintView(endAt: endAt);
        }
      case AsyncError(:final error, :final stackTrace):
        return ErrorUnknownView(error: error, stackTrace: stackTrace);
      default:
        return const SplashView(isLoading: true);
    }
  }
}
