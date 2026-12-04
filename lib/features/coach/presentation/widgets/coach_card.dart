import 'package:flution_ai/design_system/theme/theme_extensions/app_colors.dart';
import 'package:flution_ai/design_system/theme/tokens/colors.dart';
import 'package:flution_ai/design_system/theme/tokens/radius.dart';
import 'package:flution_ai/design_system/theme/tokens/spacing..dart';
import 'package:flution_ai/design_system/theme/tokens/typography.dart';
import 'package:flution_ai/features/coach/domain/entities/coach_entities.dart';
import 'package:flutter/material.dart';

/// Khung thẻ của Your coach (`rounded-card p-5` bên web)
class CoachCard extends StatelessWidget {
  final Color? color;
  final Color? borderColor;
  final VoidCallback? onTap;
  final Widget child;

  const CoachCard({
    super.key,
    this.color,
    this.borderColor,
    this.onTap,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorsExtension>()!;

    return Material(
      color: color ?? colors.surfaceLighter,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.card),
        side: BorderSide(color: borderColor ?? colors.borderDefault),
      ),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.s5),
          child: SizedBox(width: double.infinity, child: child),
        ),
      ),
    );
  }
}

/// Câu "huấn luyện viên đang nói", có vạch màu bên trái
class CoachLine extends StatelessWidget {
  final String text;

  const CoachLine(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorsExtension>()!;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            width: 3,
            decoration: BoxDecoration(
              color: AppColors.primary500,
              borderRadius: BorderRadius.circular(AppRadius.full),
            ),
          ),
          const SizedBox(width: AppSpacing.s3),
          Expanded(
            child: Text(
              text,
              style: AppTypography.textSm.copyWith(color: colors.textDefault),
            ),
          ),
        ],
      ),
    );
  }
}

/// Ô vuông bo góc chứa icon
class CoachIconTile extends StatelessWidget {
  final Color color;
  final Color? borderColor;
  final double size;
  final Widget child;

  const CoachIconTile({
    super.key,
    required this.color,
    this.borderColor,
    this.size = 44,
    required this.child,
  });

  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    alignment: Alignment.center,
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(AppRadius.xl),
      border: borderColor == null ? null : Border.all(color: borderColor!),
    ),
    child: child,
  );
}

const _criterionNames = {
  'fluency': 'Fluency',
  'pronunciation': 'Pronunciation',
  'grammar': 'Grammar',
  'vocabulary': 'Vocabulary',
  'task_response': 'Task response',
  'coherence_cohesion': 'Coherence',
};

String criterionName(String key) => _criterionNames[key] ?? key;

String skillName(CoachSkill skill) => switch (skill) {
  CoachSkill.speaking => 'Speaking',
  CoachSkill.writing => 'Writing',
};

String formatBand(double? band) => band?.toStringAsFixed(1) ?? '–';
