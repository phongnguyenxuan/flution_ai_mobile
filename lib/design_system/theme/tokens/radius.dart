/// Design token: Border radius values.
///
/// Size names follow the web app's Tailwind scale (`rounded-sm` ... `rounded-3xl`).
/// Named values follow the web components in `src/main/components/ui`.
class AppRadius {
  AppRadius._();

  static const double none = 0;

  static const double xs = 2.0; // rounded-xs
  static const double sm = 4.0; // rounded-sm
  static const double md = 6.0; // rounded-md
  static const double lg = 8.0; // rounded-lg
  static const double xl = 12.0; // rounded-xl
  static const double xxl = 16.0; // rounded-2xl
  static const double xxxl = 24.0; // rounded-3xl
  static const double full = 999.0; // rounded-full

  // `--radius-px*`
  static const double px8 = 8.0;
  static const double px12 = 12.0;
  static const double px20 = 20.0;
  static const double px24 = 24.0;
  static const double px36 = 36.0;
  static const double px48 = 48.0;
  static const double px60 = 60.0;
  static const double px72 = 72.0;
  static const double px96 = 96.0;

  // Components
  static const double button = full;
  static const double input = full;
  static const double textarea = card;
  static const double card = 16.0; // --radius-card
  static const double tile = 16.0; // --radius-tile
  static const double dialog = lg;
  static const double bottomSheet = lg;
  static const double chip = full;
  static const double badge = full;
  static const double checkbox = sm;
  static const double popover = md;
  static const double tooltip = md;
  static const double snackbar = lg;
  static const double skeleton = md;
  static const double container = xl;
}
