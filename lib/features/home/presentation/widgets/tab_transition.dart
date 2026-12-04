import 'package:flutter/material.dart';

/// Làm nội dung hiện dần và trượt nhẹ lên mỗi khi [index] đổi.
///
/// [child] luôn nằm nguyên trong cây widget nên state của các tab được giữ
/// (khác với `AnimatedSwitcher`).
class TabTransition extends StatefulWidget {
  final int index;
  final Widget child;

  const TabTransition({super.key, required this.index, required this.child});

  @override
  State<TabTransition> createState() => _TabTransitionState();
}

class _TabTransitionState extends State<TabTransition>
    with SingleTickerProviderStateMixin {
  // Bắt đầu ở 1: tab đầu tiên hiện ngay, không chạy hiệu ứng
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 220),
    value: 1,
  );

  late final Animation<double> _opacity = CurvedAnimation(
    parent: _controller,
    curve: Curves.easeOut,
  );

  late final Animation<Offset> _offset = Tween(
    begin: const Offset(0, 0.015),
    end: Offset.zero,
  ).animate(_opacity);

  @override
  void didUpdateWidget(TabTransition oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.index != oldWidget.index &&
        !MediaQuery.disableAnimationsOf(context)) {
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _opacity,
      child: SlideTransition(position: _offset, child: widget.child),
    );
  }
}
