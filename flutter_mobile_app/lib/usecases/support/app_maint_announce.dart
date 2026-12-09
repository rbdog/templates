import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/support/index.dart';
import '../ports.dart';

class AppMaintAnnounceNotifier extends AsyncNotifier<AppMaintAnnounce> {
  @override
  Future<AppMaintAnnounce> build() async {
    final appStatus = ref.read(appStatusPortProvider);
    final schedule = await appStatus.getAppMaintSchedule();

    const creator = AppMaintAnnounceCreator();
    final now = DateTime.now();
    final announce = creator.create(schedule: schedule, now: now);

    return announce;
  }
}
