import 'package:flution_ai/design_system/icons/app_icon.dart';
import 'package:flution_ai/design_system/icons/app_icons.dart';
import 'package:flution_ai/design_system/theme/theme_extensions/app_colors.dart';
import 'package:flution_ai/design_system/theme/tokens/colors.dart';
import 'package:flution_ai/design_system/theme/tokens/radius.dart';
import 'package:flution_ai/design_system/theme/tokens/spacing..dart';
import 'package:flution_ai/design_system/theme/tokens/typography.dart';
import 'package:flution_ai/features/home/presentation/widgets/nav_tabs.dart';
import 'package:flutter/material.dart';

const _expandedWidth = 224.0;
const _collapsedWidth = 64.0;
const _duration = Duration(milliseconds: 300);
const _curve = Cubic(0.32, 0.72, 0, 1);

/// Thanh điều hướng dọc cho tablet và máy gập mở rộng, theo `UserSidebar` của
/// web: thu gọn được, các tab ở trên và Profile ở đáy.
///
/// Web còn có hỗ trợ, thông báo và hạn mức; sẽ thêm khi app có các chức năng
/// đó.
class AppSidebar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onSelected;

  /// Do widget cha giữ, để gập máy (sidebar bị gỡ khỏi cây) rồi mở lại vẫn
  /// đúng trạng thái.
  final bool collapsed;
  final VoidCallback onToggleCollapsed;

  const AppSidebar({
    super.key,
    required this.currentIndex,
    required this.onSelected,
    required this.collapsed,
    required this.onToggleCollapsed,
  });

  Widget _item(int index) {
    final tab = navTabs[index];
    return _SidebarItem(
      icon: tab.icon,
      label: tab.label,
      selected: index == currentIndex,
      collapsed: collapsed,
      onTap: () => onSelected(index),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorsExtension>()!;
    final side = BorderSide(color: colors.border);
    final profile = navTabs.length - 1;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.surfaceSunken,
        border: Border(right: side),
      ),
      // Điện thoại xoay ngang: chừa phần tai thỏ bên trái
      child: SafeArea(
        right: false,
        child: MediaQuery.withClampedTextScaling(
          maxScaleFactor: 1.3,
          child: AnimatedContainer(
            duration:
                MediaQuery.disableAnimationsOf(context)
                    ? Duration.zero
                    : _duration,
            curve: _curve,
            width: collapsed ? _collapsedWidth : _expandedWidth,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _Header(collapsed: collapsed, onToggle: onToggleCollapsed),
                // Cuộn được để không tràn trên màn thấp
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(AppSpacing.s2),
                    child: Column(
                      children: [
                        for (var i = 0; i < profile; i++) ...[
                          if (i > 0) const SizedBox(height: AppSpacing.s1),
                          _item(i),
                        ],
                      ],
                    ),
                  ),
                ),
                DecoratedBox(
                  decoration: BoxDecoration(border: Border(top: side)),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.s2,
                      vertical: AppSpacing.s3,
                    ),
                    child: _item(profile),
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

class _Header extends StatelessWidget {
  final bool collapsed;
  final VoidCallback onToggle;

  const _Header({required this.collapsed, required this.onToggle});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorsExtension>()!;
    final toggle = IconButton(
      tooltip: collapsed ? 'Expand sidebar' : 'Collapse sidebar',
      onPressed: onToggle,
      icon: AppIcon(
        collapsed ? LucideIcons.panelLeftOpen : LucideIcons.panelLeftClose,
        size: 16,
        color: colors.textSubtlest,
      ),
    );

    return SizedBox(
      height: 64,
      child:
          collapsed
              ? Center(child: toggle)
              // Luôn dàn ở bề rộng đầy đủ rồi cắt, để không tràn trong lúc
              // sidebar đang mở rộng dần
              : ClipRect(
                child: OverflowBox(
                  alignment: Alignment.centerLeft,
                  minWidth: _expandedWidth,
                  maxWidth: _expandedWidth,
                  child: Padding(
                    padding: const EdgeInsets.only(
                      left: AppSpacing.s4,
                      right: AppSpacing.s2,
                    ),
                    child: Row(
                      children: [
                        AppIcon(
                          AppIcons.logoIcon,
                          size: 28,
                          color: colors.textDefault,
                        ),
                        const SizedBox(width: AppSpacing.s2),
                        Expanded(
                          child: Text(
                            'Flution',
                            maxLines: 1,
                            style: AppTypography.textBase.copyWith(
                              fontWeight: FontWeight.w700,
                              color: colors.textDefault,
                            ),
                          ),
                        ),
                        toggle,
                      ],
                    ),
                  ),
                ),
              ),
    );
  }
}

class _SidebarItem extends StatelessWidget {
  final String icon;
  final String label;
  final bool selected;
  final bool collapsed;
  final VoidCallback onTap;

  const _SidebarItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.collapsed,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorsExtension>()!;
    final color = selected ? colors.brand : colors.textDefault;
    final duration =
        MediaQuery.disableAnimationsOf(context) ? Duration.zero : _duration;

    final item = Semantics(
      container: true,
      button: true,
      selected: selected,
      label: label,
      onTap: onTap,
      child: ExcludeSemantics(
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTap,
          child: AnimatedContainer(
            duration: duration,
            curve: _curve,
            height: 44,
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              color:
                  selected
                      ? colors.surfaceLighter
                      : colors.surfaceLighter.withValues(alpha: 0),
              borderRadius: BorderRadius.circular(AppRadius.xl),
              // Mục không chọn vẫn giữ hai bóng nhưng trong suốt: nội suy về
              // danh sách rỗng chỉ co bóng lại mà giữ nguyên màu, để lại một
              // khối xám sau nền đang mờ dần
              boxShadow: [
                BoxShadow(
                  color: Color(selected ? 0x0F283214 : 0x00283214),
                  offset: const Offset(0, 1),
                  blurRadius: 2,
                ),
                BoxShadow(
                  color: Color(selected ? 0x40283214 : 0x00283214),
                  offset: const Offset(0, 8),
                  blurRadius: 18,
                  spreadRadius: -14,
                ),
              ],
            ),
            child: Stack(
              children: [
                if (selected)
                  const Positioned(
                    left: 0,
                    top: 0,
                    bottom: 0,
                    width: 2,
                    child: ColoredBox(color: AppColors.primary600),
                  ),
                Positioned.fill(
                  child: Padding(
                    padding: const EdgeInsets.only(left: AppSpacing.s3),
                    child: Row(
                      children: [
                        AppIcon(icon, size: 20, color: color),
                        Flexible(
                          child: Padding(
                            padding: const EdgeInsets.only(left: AppSpacing.s3),
                            child: AnimatedOpacity(
                              duration: duration,
                              curve: _curve,
                              opacity: collapsed ? 0 : 1,
                              child: Text(
                                label,
                                maxLines: 1,
                                softWrap: false,
                                overflow: TextOverflow.clip,
                                style: AppTypography.labelMedium.copyWith(
                                  color: color,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );

    // Thu gọn chỉ còn icon nên hiện tên khi giữ lâu hoặc rê chuột
    return collapsed ? Tooltip(message: label, child: item) : item;
  }
}
