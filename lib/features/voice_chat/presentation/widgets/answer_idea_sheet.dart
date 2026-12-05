import 'package:flution_ai/design_system/theme/tokens/spacing..dart';
import 'package:flution_ai/features/voice_chat/presentation/widgets/answer_idea_content.dart';
import 'package:flutter/material.dart';

/// Gợi ý cách trả lời, chữ hiện dần theo server
class AnswerIdeaSheet extends StatefulWidget {
  final Stream<String> Function() generate;

  const AnswerIdeaSheet({super.key, required this.generate});

  @override
  State<AnswerIdeaSheet> createState() => _AnswerIdeaSheetState();
}

class _AnswerIdeaSheetState extends State<AnswerIdeaSheet> {
  /// Số lần xin gợi ý tối đa cho một câu hỏi, giống web
  static const _maxAttempts = 4;

  late Stream<String> _idea = widget.generate();
  int _attempts = 1;

  void _again() => setState(() {
    _attempts++;
    _idea = widget.generate();
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.s5,
        0,
        AppSpacing.s5,
        AppSpacing.s8,
      ),
      child: StreamBuilder<String>(
        stream: _idea,
        builder: (context, snapshot) {
          final done = snapshot.connectionState == ConnectionState.done;
          return AnswerIdeaContent(
            text: snapshot.data,
            failed: snapshot.hasError,
            done: done,
            onAgain: done && _attempts < _maxAttempts ? _again : null,
          );
        },
      ),
    );
  }
}
