import 'package:flutter/material.dart';

import '../../theme/colors.dart';

/// 品質の悪いプログラムによってエラーが起こったときの画面
/// このエラーは修正できる可能性が高いです
class ErrorBadProgramView extends StatelessWidget {
  const ErrorBadProgramView({super.key, required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: BrandColor.pageBackground,
      body: Center(child: Text(message)),
    );
  }
}
