import '../../domain/support/index.dart';
import '../../ports/app_status.dart';
import 'app_status_data.dart';

/// Firebase Remote Config
class FirebaseAppStatusAdapter implements AppStatusPort {
  const FirebaseAppStatusAdapter();

  @override
  Future<AppVerRequirement> getAppVerRequirement() async {
    final json = await _getJson('app_ver');
    return AppVerData.fromJson(json).toAppVerRequirement();
  }

  @override
  Future<AppMaintSchedule> getAppMaintSchedule() async {
    final json = await _getJson('app_maint');
    return AppMaintData.fromJson(json).toAppMaintSchedule();
  }

  /// Remote Config から JSON を読む
  Future<Map<String, dynamic>> _getJson(String key) async {
    throw UnimplementedError();
  }
}
