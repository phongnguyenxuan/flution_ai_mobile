import 'package:flutter/material.dart';

/// Hộp thoại hỏi lại, trả `true` khi người dùng đồng ý
class SessionConfirmDialog extends StatelessWidget {
  final String title;
  final String message;
  final String confirm;
  final String cancel;

  const SessionConfirmDialog({
    super.key,
    required this.title,
    required this.message,
    required this.confirm,
    required this.cancel,
  });

  Future<bool> show(BuildContext context) async =>
      await showDialog<bool>(context: context, builder: (_) => this) ?? false;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(title),
      content: Text(message),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: Text(cancel),
        ),
        FilledButton(
          key: const Key('voice_session_confirm'),
          onPressed: () => Navigator.pop(context, true),
          child: Text(confirm),
        ),
      ],
    );
  }
}
