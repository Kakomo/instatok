import 'package:flutter_bloc/flutter_bloc.dart';

/// Modos de layout disponíveis no app
enum AppMode { instagram, tiktok }

/// Controla o modo ativo do app (Instagram ou TikTok)
class LayoutModeCubit extends Cubit<AppMode> {
  LayoutModeCubit() : super(AppMode.instagram);

  bool get isInstagram => state == AppMode.instagram;
  bool get isTikTok => state == AppMode.tiktok;

  void toggle() {
    emit(isInstagram ? AppMode.tiktok : AppMode.instagram);
  }

  void setMode(AppMode mode) {
    if (state == mode) return;
    emit(mode);
  }
}
