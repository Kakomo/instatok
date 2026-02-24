# Plano: v0.3 — Riverpod | Refatoração da camada state/
> Iniciado em: 2026-02-24
> Versão: v0.3 (Riverpod)

## ✅ Passos Concluídos
- [x] 0 — Criar branch `riverpod` a partir de `bloc`
- [x] 1 — Atualizar pubspec.yaml (remover flutter_bloc/equatable, adicionar flutter_riverpod ^2.6.1)
- [x] 2 — Criar notifiers em state/ (layout_mode, feed, profile, search, comments)
- [x] 3 — Deletar cubits e providers v0.1 de state/
- [x] 4 — Atualizar main.dart (MultiBlocProvider → ProviderScope)
- [x] 5 — Atualizar app_shell.dart (ConsumerStatefulWidget)
- [x] 6 — Atualizar instagram_feed_screen.dart
- [x] 7 — Atualizar instagram_post_card.dart (actions + comments sheet)
- [x] 8 — Atualizar tiktok_feed_screen.dart
- [x] 9 — Atualizar tiktok_post_item.dart (side actions + comments sheet)
- [x] 10 — Atualizar instagram_profile_screen.dart
- [x] 11 — Atualizar tiktok_profile_screen.dart
- [x] 12 — Atualizar instagram_search_screen.dart
- [x] 13 — Atualizar tiktok_search_screen.dart
- [x] 14 — Atualizar GERENCIAMENTO.md

## 🔲 Passos Pendentes
- [ ] 15 — Commit

## 📝 Contexto
Refatoração completa. Todos os Cubits viram StateNotifiers. Todo BlocBuilder/
context.watch virou ref.watch em ConsumerWidget/ConsumerStatefulWidget.
BlocProvider.value nos modais foi removido (providers são globais no Riverpod).
Falta apenas o commit final.
