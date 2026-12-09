import '../../domain/support/index.dart';
import '../../ports/app_status.dart';

class ImplStg implements AppStatusPort {
  @override
  Future<AppVerConfig> getAppVerConfig() async {
    throw UnimplementedError();
  }

  @override
  Future<AppMaintConfig> getAppMaintConfig() {
    throw UnimplementedError();
  }
}
