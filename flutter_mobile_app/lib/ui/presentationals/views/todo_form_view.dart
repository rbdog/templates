import 'package:flutter/material.dart';

import '../../../domain/todo/index.dart';
import 'text_field_view.dart';
import '../../theme/sizes.dart';
import '../../theme/gap.dart';
import '../buttons/status_button.dart';
import 'status_text_view.dart';

class TodoFormView extends StatelessWidget {
  const TodoFormView({
    super.key,
    required this.todo,
    required this.onEditStatus,
    required this.onEditText,
  });

  final Todo todo;
  final void Function() onEditStatus;
  final void Function(String newValue) onEditText;

  @override
  Widget build(BuildContext context) {
    /// ステータスボタン
    final statusButton = SizedBox(
      width: RawSize.p60,
      height: RawSize.p60,
      child: StatusButton(status: todo.status, onPressed: onEditStatus),
    );

    /// ステータス文字
    final statusText = StatusTextView(status: todo.status);

    /// テキスト編集フォーム
    final field = TextFieldView(value: todo.text, onChanged: onEditText);

    return Container(
      padding: const EdgeInsets.all(RawSize.p8),
      alignment: Alignment.center,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Spacer(flex: 1),
          Row(children: [statusButton, Gap.w(RawSize.p8), statusText]),
          Gap.h(RawSize.p20),
          field,
          const Spacer(flex: 2),
        ],
      ),
    );
  }
}
