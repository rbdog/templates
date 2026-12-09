import 'package:package_info_plus/package_info_plus.dart';

import '../../domain/debug/index.dart';
import '../../ports/app_info.dart';

/// 端末のアプリ情報
class PlatformAppInfoAdapter implements AppInfoPort {
  const PlatformAppInfoAdapter();

  @override
  Future<Semver> getVer() async {
    final info = await PackageInfo.fromPlatform();
    final converter = SemverConverter();
    final version = converter.fromString(info.version);
    return version;
  }
}
