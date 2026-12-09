import '../../domain/marketing/index.dart';
import '../../ports/analytics.dart';

/// prdフレーバー用の Firebase Analytics
class ImplPrd implements AnalyticsPort {
  @override
  Future<void> sendEvent(AnalyticsEvent event) async {
    // DO NOTHING
  }
}
