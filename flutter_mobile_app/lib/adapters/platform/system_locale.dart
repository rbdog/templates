import 'package:intl/intl_standalone.dart'
    if (dart.library.js_interop) 'package:intl/intl_browser.dart';

import '../../ports/logger.dart';
import '../../ports/system_locale.dart';

/// 端末のロケール
class PlatformSystemLocaleAdapter implements SystemLocalePort {
  const PlatformSystemLocaleAdapter({required this.logger});

  final Logger logger;

  @override
  Future<void> init() async {
    logger.info('システムロケールの初期化を開始します');
    await findSystemLocale();
    logger.info('システムロケールの初期化を完了しました');
  }
}
