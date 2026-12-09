import 'package:flutter/foundation.dart';
import 'package:intl/intl_browser.dart' as browser;
import 'package:intl/intl_standalone.dart' as standalone;

import '../../ports/logger.dart';
import '../../ports/system_locale.dart';

/// 端末のロケール
class PlatformSystemLocaleAdapter implements SystemLocalePort {
  const PlatformSystemLocaleAdapter({required this.logger});

  final Logger logger;

  @override
  Future<void> init() async {
    logger.info('システムロケールの初期化を開始します');
    if (kIsWeb) {
      await browser.findSystemLocale();
    } else {
      await standalone.findSystemLocale();
    }
    logger.info('システムロケールの初期化を完了しました');
  }
}
