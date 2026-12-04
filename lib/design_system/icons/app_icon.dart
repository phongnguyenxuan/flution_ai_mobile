import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// Vẽ một icon SVG trong `AppIcons` / `LucideIcons`, dùng giống [Icon].
///
/// [color] (mặc định theo [IconTheme]) chỉ đổi phần `currentColor` của file
/// SVG, nên icon nhiều màu hoặc gradient giữ nguyên màu gốc như trên web.
class AppIcon extends StatelessWidget {
  final String asset;
  final double? size;
  final Color? color;
  final String? semanticLabel;

  const AppIcon(
    this.asset, {
    super.key,
    this.size,
    this.color,
    this.semanticLabel,
  });

  @override
  Widget build(BuildContext context) {
    final iconTheme = IconTheme.of(context);
    final dimension = size ?? iconTheme.size ?? 24;
    return SvgPicture.asset(
      asset,
      width: dimension,
      height: dimension,
      theme: SvgTheme(
        currentColor:
            color ?? iconTheme.color ?? Theme.of(context).colorScheme.onSurface,
      ),
      semanticsLabel: semanticLabel,
      excludeFromSemantics: semanticLabel == null,
    );
  }
}
