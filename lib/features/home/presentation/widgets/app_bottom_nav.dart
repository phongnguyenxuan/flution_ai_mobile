import 'package:flution_ai/design_system/icons/app_icon.dart';
import 'package:flution_ai/design_system/theme/theme_extensions/app_colors.dart';
import 'package:flution_ai/design_system/theme/tokens/breakpoints.dart';
import 'package:flution_ai/design_system/theme/tokens/radius.dart';
import 'package:flution_ai/design_system/theme/tokens/spacing..dart';
import 'package:flution_ai/design_system/theme/tokens/typography.dart';
import 'package:flution_ai/features/home/presentation/widgets/nav_tabs.dart';
import 'package:flutter/material.dart';

/// Bottom navigation dạng pill nổi theo component `BottomNav` trên Figma.
///
/// Khi đổi tab, màu chuyển dần (200ms như web) và icon vừa chọn nảy nhẹ. Cả
/// hai tắt khi hệ điều hành bật giảm chuyển động.
// `NavigationBar` của Material không chỉnh được khoảng cách icon và nhãn như
// mock, nên thanh này tự dựng.
class AppBottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onSelected;

  const AppBottomNav({
    super.key,
    required this.currentIndex,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorsExtension>()!;

    // `heightFactor` để Center không chiếm hết chiều cao màn hình
    return Center(
      heightFactor: 1,
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: AppBreakpoints.bottomNavMaxWidth,
        ),
        child: SafeArea(
          top: false,
          minimum: const EdgeInsets.only(bottom: AppSpacing.s4),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s4),
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: colors.surfaceLighter,
                borderRadius: BorderRadius.circular(AppRadius.full),
                border: Border.all(color: colors.borderDefault),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x14585C5F),
                    offset: Offset(0, 8),
                    blurRadius: 32,
                    spreadRadius: -8,
                  ),
                ],
              ),
              // Viền 1px nằm ngoài phần đệm, giống mock
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.s2 + 1,
                  vertical: 1,
                ),
                child: MediaQuery.withClampedTextScaling(
                  maxScaleFactor: 1.3,
                  child: Row(
                    children: [
                      for (final (index, tab) in navTabs.indexed)
                        Expanded(
                          child: _NavItem(
                            icon: tab.icon,
                            label: tab.label,
                            selected: index == currentIndex,
                            onTap: () => onSelected(index),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatefulWidget {
  final String icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  State<_NavItem> createState() => _NavItemState();
}

class _NavItemState extends State<_NavItem>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pop = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 280),
  );

  // Phóng lên rồi về đúng cỡ, nên lúc đứng yên icon vẫn khớp mock
  late final Animation<double> _scale = TweenSequence([
    TweenSequenceItem(
      tween: Tween(
        begin: 1.0,
        end: 1.18,
      ).chain(CurveTween(curve: Curves.easeOut)),
      weight: 40,
    ),
    TweenSequenceItem(
      tween: Tween(
        begin: 1.18,
        end: 1.0,
      ).chain(CurveTween(curve: Curves.easeInOut)),
      weight: 60,
    ),
  ]).animate(_pop);

  @override
  void didUpdateWidget(_NavItem oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.selected &&
        !oldWidget.selected &&
        !MediaQuery.disableAnimationsOf(context)) {
      _pop.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _pop.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorsExtension>()!;
    final color =
        widget.selected
            ? colors.iconDefault
            : colors.iconSubtle.withValues(alpha: 0.8);

    return Semantics(
      container: true,
      button: true,
      selected: widget.selected,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: widget.onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: TweenAnimationBuilder<Color?>(
            tween: ColorTween(end: color),
            duration:
                MediaQuery.disableAnimationsOf(context)
                    ? Duration.zero
                    : const Duration(milliseconds: 200),
            curve: Curves.easeInOut,
            builder:
                (context, animated, _) => Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ScaleTransition(
                      scale: _scale,
                      // Tô bằng filter để SVG không phải nạp lại ở mỗi khung
                      child: ColorFiltered(
                        colorFilter: ColorFilter.mode(
                          animated!,
                          BlendMode.srcIn,
                        ),
                        child: AppIcon(
                          widget.icon,
                          size: AppSizes.iconNav,
                          color: colors.iconDefault,
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.s1),
                    // Màn hẹp thì thu nhỏ nhãn thay vì cắt chữ
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        widget.label,
                        maxLines: 1,
                        style: AppTypography.labelSmall.copyWith(
                          color: animated,
                        ),
                      ),
                    ),
                  ],
                ),
          ),
        ),
      ),
    );
  }
}
