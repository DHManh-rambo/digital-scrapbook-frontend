import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

ThemeData build_app_theme() {
  final base_theme = ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: app_colors.primary,
      primary: app_colors.primary,
    ),
    scaffoldBackgroundColor: app_colors.background,
  );

  return base_theme.copyWith(
    textTheme: GoogleFonts.beVietnamProTextTheme(base_theme.textTheme),
  );
}
