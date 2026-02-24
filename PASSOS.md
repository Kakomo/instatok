# Plano: v0.5 — MobX | Refatoração da camada state/
> Iniciado em: 2026-02-24
> Versão: v0.5 (MobX)

## ✅ Passos Concluídos
- [x] 0 — Criar branch `mobx` a partir de `getx`
- [x] 1 — Atualizar pubspec.yaml (remover get, adicionar mobx/flutter_mobx/codegen)
- [x] 2 — Criar stores em state/ (layout_mode, feed, profile, search, comments)
- [x] 3 — Deletar controllers de state/
- [x] 4 — Rodar build_runner para gerar arquivos *.g.dart
- [x] 5 — Atualizar main.dart (Observer + MaterialApp)
- [x] 6 — Atualizar app_shell.dart (StatefulWidget + Observer)
- [x] 7 — Atualizar instagram_feed_screen.dart
- [x] 8 — Atualizar instagram_post_card.dart
- [x] 9 — Atualizar tiktok_feed_screen.dart
- [x] 10 — Atualizar tiktok_post_item.dart
- [x] 11 — Atualizar instagram_profile_screen.dart
- [x] 12 — Atualizar tiktok_profile_screen.dart
- [x] 13 — Atualizar instagram_search_screen.dart
- [x] 14 — Atualizar tiktok_search_screen.dart
- [x] 15 — Atualizar GERENCIAMENTO.md
- [x] 16 — Commit

## 📝 Contexto
Refatoração MobX concluída. Todos os controllers GetX substituídos por Stores MobX
com @observable, @action e @computed. Código gerado com build_runner. Stores
acessados diretamente por import (instâncias top-level). UI usa Observer(builder:).
