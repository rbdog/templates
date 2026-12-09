sealed class AppMaintSchedule {}

class AppMaintScheduleNoPlan extends AppMaintSchedule {}

class AppMaintScheduleWithPlan extends AppMaintSchedule {
  AppMaintScheduleWithPlan({required this.plan});
  final AppMaintPlan plan;
}

class AppMaintPlan {
  AppMaintPlan({required this.startAt, required this.endAt});
  final DateTime startAt;
  final DateTime endAt;
}
