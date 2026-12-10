import 'package:flutter/material.dart';

import '../../../domain/todo/index.dart';
import '../../theme/colors.dart';
import '../../theme/fonts.dart';
import '../../theme/sizes.dart';
import '../buttons/delete_button.dart';
import 'status_image_view.dart';

class TodoTileView extends StatelessWidget {
  const TodoTileView({
    super.key,
    required this.todo,
    required this.onPressed,
    required this.onPressedDelete,
  });

  /// 表示するTodo
  final Todo todo;

  /// コールバック カード全体
  final VoidCallback onPressed;

  /// コールバック 削除
  final VoidCallback onPressedDelete;

  @override
  Widget build(BuildContext context) {
    /// ステータス表示エリア
    final statusLabel = Container(
      width: RawSize.p60,
      alignment: Alignment.center,
      padding: const EdgeInsets.all(RawSize.p8),
      color: BrandColor.bananaYellow,
      child: StatusImageView(status: todo.status),
    );

    /// Todoの文字を表示するエリア
    final textArea = Container(
      alignment: Alignment.centerLeft,
      child: Text(
        todo.text,
        textAlign: TextAlign.left,
        style: BrandTextStyle.bodyS,
        maxLines: 1,
      ),
    );

    /// ボタンを並べるエリア
    final actionsRow = Row(
      children: [
        const Spacer(),
        DeleteButton(onPressed: onPressedDelete),
      ],
    );

    /// レイアウト
    final layouts = SizedBox(
      height: RawSize.p90,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          statusLabel,
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(RawSize.p4),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Expanded(child: textArea),
                  actionsRow,
                ],
              ),
            ),
          ),
        ],
      ),
    );

    /// タップを検知
    return Card(
      clipBehavior: Clip.hardEdge,
      color: BrandColor.tileForeground,
      child: InkWell(onTap: onPressed, child: layouts),
    );
  }
}
