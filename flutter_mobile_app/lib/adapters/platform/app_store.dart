import '../../ports/app_store.dart';

/// 端末のアプリストア
class PlatformAppStoreAdapter implements AppStorePort {
  const PlatformAppStoreAdapter();

  @override
  Future<void> open() async {
    return;
  }
}
