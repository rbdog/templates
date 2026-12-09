import '../../domain/marketing/index.dart';
import '../../ports/analytics.dart';

/// stgフレーバー用の Firebase Analytics
class ImplStg implements AnalyticsPort {
  @override
  Future<void> sendEvent(AnalyticsEvent event) async {
    // DO NOTHING
  }
}
