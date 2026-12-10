import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// ブラウザでもスマホのような画面比率で表示する
class MobileSimulatorLayout extends StatelessWidget {
  const MobileSimulatorLayout({
    super.key,
    required this.child,
    required this.onShortcut,
    this.aspectRatio = 9.0 / 16.0,
  });

  final Widget child;

  /// ⌘ + 数字キーが押されたとき (数字を渡す)
  final void Function(int number) onShortcut;

  final double aspectRatio;

  @override
  Widget build(BuildContext context) {
    if (kIsWeb) {
      return Scaffold(
        backgroundColor: Colors.grey,
        body: CallbackShortcuts(
          bindings: {
            for (var number = 0; number <= 9; number++)
              SingleActivator(_digitKeys[number], meta: true): () =>
                  onShortcut(number),
          },
          child: Focus(
            child: Center(
              child: AspectRatio(
                aspectRatio: aspectRatio,
                child: Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.black, width: 5),
                  ),
                  child: child,
                ),
              ),
            ),
          ),
        ),
      );
    }
    // Web以外のときは何もしない
    return child;
  }
}

const _digitKeys = [
  LogicalKeyboardKey.digit0,
  LogicalKeyboardKey.digit1,
  LogicalKeyboardKey.digit2,
  LogicalKeyboardKey.digit3,
  LogicalKeyboardKey.digit4,
  LogicalKeyboardKey.digit5,
  LogicalKeyboardKey.digit6,
  LogicalKeyboardKey.digit7,
  LogicalKeyboardKey.digit8,
  LogicalKeyboardKey.digit9,
];
