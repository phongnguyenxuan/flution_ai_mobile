/// Design token: mốc bề rộng cho máy gập và tablet (tính theo dp).
class AppBreakpoints {
  AppBreakpoints._();

  /// Từ bề rộng này dùng sidebar bên trái thay cho bottom navigation
  /// (breakpoint `md` của web).
  static const double sidebar = 768;

  /// Bề rộng tối đa của nội dung (`max-w-5xl` trên web).
  static const double contentMaxWidth = 1024;

  /// Bề rộng tối đa của bottom navigation, để thanh không bị kéo giãn trên
  /// máy gập đang mở hẹp hơn [sidebar].
  static const double bottomNavMaxWidth = 480;
}
