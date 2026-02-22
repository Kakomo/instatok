import 'package:flutter/material.dart';

/// Modos de layout disponíveis no app
enum AppMode { instagram, tiktok }

/// Controla o modo ativo do app (Instagram ou TikTok)
class LayoutModeProvider extends ChangeNotifier {
  AppMode _mode = AppMode.instagram;

  AppMode get mode => _mode;

  bool get isInstagram => _mode == AppMode.instagram;
  bool get isTikTok => _mode == AppMode.tiktok;

  void toggle() {
    _mode = isInstagram ? AppMode.tiktok : AppMode.instagram;
    notifyListeners();
  }

  void setMode(AppMode mode) {
    if (_mode == mode) return;
    _mode = mode;
    notifyListeners();
  }
}
