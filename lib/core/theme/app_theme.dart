import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'app_colors.dart';

class AppTheme {
  AppTheme._();

  /// ThemeData do modo Instagram (claro)
  static ThemeData get instagram {
    return ThemeData(
      brightness: Brightness.light,
      scaffoldBackgroundColor: InstagramColors.background,
      primaryColor: InstagramColors.primary,
      colorScheme: const ColorScheme.light(
        primary: InstagramColors.primary,
        surface: InstagramColors.surface,
        onSurface: InstagramColors.textPrimary,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: InstagramColors.background,
        foregroundColor: InstagramColors.textPrimary,
        elevation: 0,
        systemOverlayStyle: SystemUiOverlayStyle.dark,
        titleTextStyle: TextStyle(
          color: InstagramColors.textPrimary,
          fontSize: 18,
          fontWeight: FontWeight.w700,
          fontFamily: 'Billabong', // fallback para sans-serif padrão
        ),
        iconTheme: IconThemeData(color: InstagramColors.iconDefault),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: InstagramColors.navBackground,
        selectedItemColor: InstagramColors.textPrimary,
        unselectedItemColor: InstagramColors.textSecondary,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
      ),
      dividerColor: InstagramColors.border,
      iconTheme: const IconThemeData(color: InstagramColors.iconDefault),
    );
  }

  /// ThemeData do modo TikTok (escuro)
  static ThemeData get tiktok {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: TikTokColors.background,
      primaryColor: TikTokColors.primary,
      colorScheme: const ColorScheme.dark(
        primary: TikTokColors.primary,
        secondary: TikTokColors.secondary,
        surface: TikTokColors.surface,
        onSurface: TikTokColors.textPrimary,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: TikTokColors.background,
        foregroundColor: TikTokColors.textPrimary,
        elevation: 0,
        systemOverlayStyle: SystemUiOverlayStyle.light,
        titleTextStyle: TextStyle(
          color: TikTokColors.textPrimary,
          fontSize: 17,
          fontWeight: FontWeight.w700,
        ),
        iconTheme: IconThemeData(color: TikTokColors.iconDefault),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: TikTokColors.navBackground,
        selectedItemColor: TikTokColors.textPrimary,
        unselectedItemColor: TikTokColors.textSecondary,
        showSelectedLabels: true,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
      ),
      dividerColor: TikTokColors.border,
      iconTheme: const IconThemeData(color: TikTokColors.iconDefault),
    );
  }
}
