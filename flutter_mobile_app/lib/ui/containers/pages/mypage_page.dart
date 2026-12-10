import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../observers/user_name_observer.dart';
import '../../theme/colors.dart';

class MypagePage extends ConsumerWidget {
  const MypagePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: BrandColor.pageBackground,
      body: Center(child: UserNameObserver()),
    );
  }
}
