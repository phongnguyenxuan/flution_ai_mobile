import 'package:flution_ai/design_system/theme/theme_extensions/app_colors.dart';
import 'package:flution_ai/design_system/theme/tokens/spacing..dart';
import 'package:flution_ai/design_system/theme/tokens/typography.dart';
import 'package:flutter/material.dart';

/// Nội dung bảng gợi ý ở một thời điểm
class AnswerIdeaContent extends StatelessWidget {
  final String? text;
  final bool failed;
  final bool done;

  /// `null` thì ẩn nút xin gợi ý khác
  final VoidCallback? onAgain;

  const AnswerIdeaContent({
    super.key,
    required this.text,
    required this.failed,
    required this.done,
    this.onAgain,
  });

  /// Chưa có trình hiển thị Markdown nên bỏ ký hiệu định dạng
  String _plain(String markdown) =>
      markdown.replaceAll(RegExp(r'\*\*|__|`|^#+\s*', multiLine: true), '');

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorsExtension>()!;
    final body = AppTypography.textMd.copyWith(color: colors.textSubtle);

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.s3,
      children: [
        Text(
          'Answer idea',
          style: AppTypography.h3.copyWith(color: colors.textDefault),
        ),
        if (failed)
          Text("Couldn't get an idea. Please try again.", style: body)
        else if (text case final String value)
          Flexible(
            child: SingleChildScrollView(
              child: Text(_plain(value), style: body),
            ),
          )
        else if (!done)
          const Center(child: CircularProgressIndicator()),
        if (onAgain != null)
          Align(
            alignment: Alignment.centerLeft,
            child: OutlinedButton(
              onPressed: onAgain,
              child: const Text('Another idea'),
            ),
          ),
      ],
    );
  }
}
