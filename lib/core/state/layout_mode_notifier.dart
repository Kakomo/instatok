import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Modos de layout disponíveis no app
enum AppMode { instagram, tiktok }

/// Provider global do modo de layout
final layoutModeProvider = StateNotifierProvider<LayoutModeNotifier, AppMode>(
  (_) => LayoutModeNotifier(),
);

/// Controla o modo ativo do app (Instagram ou TikTok)
class LayoutModeNotifier extends StateNotifier<AppMode> {
  LayoutModeNotifier() : super(AppMode.instagram);

  bool get isInstagram => state == AppMode.instagram;
  bool get isTikTok => state == AppMode.tiktok;

  void toggle() {
    state = isInstagram ? AppMode.tiktok : AppMode.instagram;
  }

  void setMode(AppMode mode) {
    if (state == mode) return;
    state = mode;
  }
}
