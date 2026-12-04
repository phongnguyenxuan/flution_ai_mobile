import 'package:flution_ai/design_system/theme/component_styles.dart';
import 'package:flution_ai/design_system/theme/tokens/spacing..dart';
import 'package:flutter/material.dart';

/// Khung tạm cho các tab chưa làm giao diện.
class PlaceholderPage extends StatelessWidget {
  final String title;

  /// Chỉ tab Profile truyền vào
  final VoidCallback? onLogout;

  const PlaceholderPage({super.key, required this.title, this.onLogout});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(title, style: Theme.of(context).textTheme.displaySmall),
              if (onLogout != null) ...[
                const SizedBox(height: AppSpacing.s6),
                FilledButton.icon(
                  key: const Key('profile_logout'),
                  style: AppButtonStyles.destructive(
                    context,
                  ).merge(AppButtonStyles.medium),
                  onPressed: onLogout,
                  icon: const Icon(Icons.logout),
                  label: const Text('Log out'),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
