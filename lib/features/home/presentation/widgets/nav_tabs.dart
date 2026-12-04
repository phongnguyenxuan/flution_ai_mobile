import 'package:flution_ai/design_system/icons/app_icons.dart';

/// Các tab chính, dùng chung cho `AppBottomNav` và `AppSidebar`; cùng bộ icon
/// với navbar web. Thứ tự phải khớp thứ tự branch trong `AppRouter`, và
/// Profile đứng cuối.
const navTabs = [
  (icon: AppIcons.home06, label: 'Home'),
  (icon: AppIcons.bookOpen01, label: 'IELTS'),
  (icon: AppIcons.mic02, label: 'Voice chat'),
  (icon: AppIcons.startUp02, label: 'Your coach'),
  (icon: AppIcons.user, label: 'Profile'),
];
