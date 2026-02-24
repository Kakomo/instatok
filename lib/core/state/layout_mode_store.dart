import 'package:mobx/mobx.dart';

part 'layout_mode_store.g.dart';

/// Modos de layout disponíveis no app
enum AppMode { instagram, tiktok }

/// Instância global do store — acessada diretamente pelos widgets
final layoutModeStore = LayoutModeStore();

class LayoutModeStore = _LayoutModeStore with _$LayoutModeStore;

abstract class _LayoutModeStore with Store {
  @observable
  AppMode mode = AppMode.instagram;

  @computed
  bool get isInstagram => mode == AppMode.instagram;

  @computed
  bool get isTikTok => mode == AppMode.tiktok;

  @action
  void toggle() => mode = isInstagram ? AppMode.tiktok : AppMode.instagram;

  @action
  void setMode(AppMode m) => mode = m;
}
