# Plano: v0.2 — BLoC | Refatoração da camada state/
> Iniciado em: Fevereiro 2026
> Versão: v0.2 (BLoC)

---

## ✅ Passos Concluídos

- [x] 0 — Criar branch `bloc` a partir de `provider`
- [x] 1 — Atualizar `pubspec.yaml`: remover `provider`, adicionar `flutter_bloc` + `equatable`; rodar `flutter pub get`
- [x] 2 — Refatorar `core/state/`: `LayoutModeProvider` → `LayoutModeCubit`
- [x] 3 — Refatorar `features/feed/state/`: `FeedProvider` → `FeedCubit` + `FeedState`
- [x] 4 — Refatorar `features/profile/state/`: `ProfileProvider` → `ProfileCubit` + `ProfileState`
- [x] 5 — Refatorar `features/search/state/`: `SearchProvider` → `SearchCubit` + `SearchState`
- [x] 6 — Refatorar `features/comments/state/`: `CommentsProvider` → `CommentsCubit` + `CommentsState`
- [x] 7 — Atualizar `main.dart`: `MultiProvider` → `MultiBlocProvider`
- [x] 8 — Atualizar referências na UI (`context.watch<XProvider>()` → `BlocBuilder` / `context.watch<XCubit>().state`)
- [x] 9 — Atualizar `GERENCIAMENTO.md` para o BLoC

## 🔲 Passos Pendentes

- [ ] 10 — Commit e push do branch `bloc`

---

## 📝 Contexto (para retomar se sessão cair)
**v0.2 quase concluída.** Refatoração de state/ completa.
Cubits criados, main.dart e toda a UI atualizados. Provider removido.
Falta apenas o commit final.
