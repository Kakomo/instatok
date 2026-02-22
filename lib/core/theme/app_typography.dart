import 'package:flutter/material.dart';
import 'app_colors.dart';

/// Tipografia do modo Instagram
class InstagramTypography {
  InstagramTypography._();

  static const TextStyle username = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w600,
    color: InstagramColors.textPrimary,
  );

  static const TextStyle caption = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: InstagramColors.textPrimary,
  );

  static const TextStyle secondary = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: InstagramColors.textSecondary,
  );

  static const TextStyle likes = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w600,
    color: InstagramColors.textPrimary,
  );

  static const TextStyle navLabel = TextStyle(
    fontSize: 10,
    fontWeight: FontWeight.w400,
    color: InstagramColors.textPrimary,
  );
}

/// Tipografia do modo TikTok
class TikTokTypography {
  TikTokTypography._();

  static const TextStyle username = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w700,
    color: TikTokColors.textPrimary,
  );

  static const TextStyle caption = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: TikTokColors.textPrimary,
  );

  static const TextStyle secondary = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: TikTokColors.textSecondary,
  );

  static const TextStyle actionCount = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    color: TikTokColors.textPrimary,
  );

  static const TextStyle navLabel = TextStyle(
    fontSize: 10,
    fontWeight: FontWeight.w400,
    color: TikTokColors.textPrimary,
  );
}
