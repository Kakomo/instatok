import 'package:get/get.dart';

/// Modos de layout disponíveis no app
enum AppMode { instagram, tiktok }

/// Controla o modo ativo do app (Instagram ou TikTok)
class LayoutModeController extends GetxController {
  final _mode = AppMode.instagram.obs;

  AppMode get mode => _mode.value;
  bool get isInstagram => _mode.value == AppMode.instagram;
  bool get isTikTok => _mode.value == AppMode.tiktok;

  void toggle() =>
      _mode.value = isInstagram ? AppMode.tiktok : AppMode.instagram;

  void setMode(AppMode m) => _mode.value = m;
}
