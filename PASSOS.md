# Plano: v0.4 — GetX | Refatoração da camada state/
> Iniciado em: 2026-02-24
> Versão: v0.4 (GetX)

## ✅ Passos Concluídos
- [x] 0 — Criar branch `getx` a partir de `riverpod`
- [x] 1 — Atualizar pubspec.yaml (remover flutter_riverpod, adicionar get ^4.6.6)
- [x] 2 — Criar controllers em state/ (layout_mode, feed, profile, search, comments)
- [x] 3 — Deletar notifiers e state classes de state/
- [x] 4 — Atualizar main.dart (Get.put + GetMaterialApp)
- [x] 5 — Atualizar app_shell.dart (StatefulWidget + Obx)
- [x] 6 — Atualizar instagram_feed_screen.dart
- [x] 7 — Atualizar instagram_post_card.dart (actions + comments sheet)
- [x] 8 — Atualizar tiktok_feed_screen.dart
- [x] 9 — Atualizar tiktok_post_item.dart (side actions + comments sheet)
- [x] 10 — Atualizar instagram_profile_screen.dart
- [x] 11 — Atualizar tiktok_profile_screen.dart
- [x] 12 — Atualizar instagram_search_screen.dart
- [x] 13 — Atualizar tiktok_search_screen.dart
- [x] 14 — Atualizar GERENCIAMENTO.md
- [x] 15 — Commit

## 📝 Contexto
v0.4 completa. GetxControllers com variáveis .obs substituem StateNotifiers.
Sem classes de State separadas. UI usa StatelessWidget/StatefulWidget normais
com Obx(() => ...) para reatividade. Get.find<C>() substitui ref.read/watch.
