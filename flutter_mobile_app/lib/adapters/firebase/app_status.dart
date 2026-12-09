import '../../domain/support/index.dart';
import '../../ports/app_status.dart';

/// Firebase Remote Config
class FirebaseAppStatusAdapter implements AppStatusPort {
  const FirebaseAppStatusAdapter();

  @override
  Future<AppVerConfig> getAppVerConfig() async {
    throw UnimplementedError();
  }

  @override
  Future<AppMaintConfig> getAppMaintConfig() {
    throw UnimplementedError();
  }
}
