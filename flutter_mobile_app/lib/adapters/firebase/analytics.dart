import '../../domain/marketing/index.dart';
import '../../ports/analytics.dart';

/// Firebase Analytics
class FirebaseAnalyticsAdapter implements AnalyticsPort {
  const FirebaseAnalyticsAdapter();

  @override
  Future<void> sendEvent(AnalyticsEvent event) async {
    // DO NOTHING
  }
}
