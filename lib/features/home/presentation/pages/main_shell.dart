import 'package:flution_ai/design_system/theme/tokens/breakpoints.dart';
import 'package:flution_ai/features/home/presentation/widgets/app_bottom_nav.dart';
import 'package:flution_ai/features/home/presentation/widgets/app_sidebar.dart';
import 'package:flution_ai/features/home/presentation/widgets/tab_transition.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// Khung chứa các tab chính. Màn hẹp dùng [AppBottomNav] ở dưới; từ
/// [AppBreakpoints.sidebar] trở lên (tablet, máy gập mở rộng) dùng
/// [AppSidebar] bên trái. Gập/mở máy hay xoay màn hình không mất state của tab.
class MainShell extends StatefulWidget {
  final StatefulNavigationShell navigationShell;

  const MainShell({super.key, required this.navigationShell});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  var _sidebarCollapsed = false;

  void _select(int index) => widget.navigationShell.goBranch(
    index,
    // Bấm lại tab đang mở thì về màn gốc của tab
    initialLocation: index == widget.navigationShell.currentIndex,
  );

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= AppBreakpoints.sidebar;
    final navigationShell = widget.navigationShell;
    final index = navigationShell.currentIndex;

    return Scaffold(
      body: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (wide)
            AppSidebar(
              currentIndex: index,
              onSelected: _select,
              collapsed: _sidebarCollapsed,
              onToggleCollapsed:
                  () => setState(() => _sidebarCollapsed = !_sidebarCollapsed),
            ),
          Expanded(
            child: Builder(
              // Sidebar đã chừa vùng an toàn bên trái
              builder:
                  (context) => MediaQuery.removePadding(
                    context: context,
                    removeLeft: wide,
                    child: TabTransition(
                      index: index,
                      child: Center(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(
                            maxWidth: AppBreakpoints.contentMaxWidth,
                          ),
                          child: SizedBox.expand(child: navigationShell),
                        ),
                      ),
                    ),
                  ),
            ),
          ),
        ],
      ),
      bottomNavigationBar:
          wide ? null : AppBottomNav(currentIndex: index, onSelected: _select),
    );
  }
}
