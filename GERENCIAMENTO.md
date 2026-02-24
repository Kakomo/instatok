# Gerenciamento de Estado — instaTok
> Branch atual: `mobx` | Versão: v0.5
> Atualizar este arquivo ao iniciar cada novo branch de SM.

---

## 📦 Pacotes utilizados

```yaml
# dependências
mobx: ^2.4.2
flutter_mobx: ^2.2.1

# dev_dependencies
build_runner: ^2.4.14
mobx_codegen: ^2.7.1
```

---

## 🧩 Como funciona o MobX

O **MobX** usa um sistema reativo baseado em observables e reactions.
Variáveis `@observable` notificam automaticamente os `Observer(builder:)` que as leram.
O código dos stores é parcialmente gerado via codegen (`build_runner`).

### Peças fundamentais

| Peça | Papel |
|------|-------|
| `@observable` | Declara uma variável reativa — qualquer leitura dentro de `Observer` cria um tracking |
| `@action` | Marca um método que modifica observables — agrupa mudanças em uma transação |
| `@computed` | Getter derivado de observables — recalculado automaticamente quando dependências mudam |
| `ObservableList<T>` | Lista reativa — operações de mutação notificam observers |
| `Observer(builder: (_) => ...)` | Widget que observa e reconstrói quando qualquer observable lido muda |
| `part '*.g.dart'` | Inclui o código gerado pelo `mobx_codegen` |
| Instâncias top-level | Stores declarados como `final feedStore = FeedStore(...)` — acessados por import direto |

### Diferença entre GetX e MobX

| GetX | MobX |
|---|---|
| `GetxController` com `.obs` | Classe abstrata `_Store` com `@observable` |
| `Obx(() => widget)` | `Observer(builder: (_) => widget)` |
| `Get.find<C>().variavel.value` | `store.variavel` (sem `.value`) |
| `Get.find<C>().method()` | `store.method()` (import direto) |
| `Get.put()` antes de `runApp()` | Instâncias top-level, sem registro |
| Sem codegen | Requer `dart run build_runner build` |
| `GetMaterialApp` | `MaterialApp` normal |

---

## 🗂️ Stores do app

### `LayoutModeStore` — `lib/core/state/layout_mode_store.dart`

```dart
// Instância global
final layoutModeStore = LayoutModeStore();

// Observables
@observable AppMode mode = AppMode.instagram

// Computed
@computed bool get isInstagram
@computed bool get isTikTok

// Actions
@action void toggle()
@action void setMode(AppMode m)
```

**Usado em:** `InstatokApp` (tema), `AppShell` (nav bar), botão de alternância no AppBar.

---

### `FeedStore` — `lib/features/feed/state/feed_store.dart`

```dart
// Instância global
final feedStore = FeedStore(FeedRepository());

// Observables
@observable ObservableList<PostModel> posts
@observable bool isLoading

// Actions
@action void toggleLike(String postId)
@action void updatePost(PostModel updated)
```

**Usado em:** `InstagramFeedScreen`, `TikTokFeedScreen`, `_SideActions`, sheets de comentários.

---

### `ProfileStore` — `lib/features/profile/state/profile_store.dart`

```dart
// Instância global
final profileStore = ProfileStore(ProfileRepository());

// Observables
@observable UserModel? currentUser
@observable UserModel? viewedUser
@observable ObservableList<PostModel> posts
@observable bool isLoading

// Actions
@action void loadUser(String userId)
@action void toggleFollow()
```

**Usado em:** `InstagramProfileScreen`, `TikTokProfileScreen`.

---

### `SearchStore` — `lib/features/search/state/search_store.dart`

```dart
// Instância global
final searchStore = SearchStore(SearchRepository());

// Observables
@observable String query
@observable ObservableList<PostModel> explore
@observable ObservableList<PostModel> postResults
@observable ObservableList<UserModel> userResults

// Computed
@computed bool get hasQuery

// Actions
@action void search(String q)
@action void clear()
```

**Usado em:** `InstagramSearchScreen`, `TikTokSearchScreen`.

---

### `CommentsStore` — `lib/features/comments/state/comments_store.dart`

```dart
// Instância global
final commentsStore = CommentsStore();

// Observables
@observable PostModel? post
@observable ObservableList<CommentModel> comments

// Actions
@action void loadPost(PostModel p)
@action PostModel? addComment({String userId, String username, String text})
```

**Usado em:** bottom sheet de comentários (Instagram e TikTok).

---

## 🔧 Geração de código

Após criar ou modificar um store, rode:

```bash
dart run build_runner build --delete-conflicting-outputs
```

Isso gera os arquivos `*.g.dart` com os mixins `_$Store` que implementam o sistema reativo.

---

## 🔌 Inicialização em `main.dart`

```dart
// Sem registro — stores são instâncias top-level criadas no import
void main() {
  runApp(const InstatokApp());
}

// InstatokApp usa Observer para reagir ao modo
class InstatokApp extends StatelessWidget {
  Widget build(BuildContext context) {
    return Observer(builder: (_) {
      final isInstagram = layoutModeStore.isInstagram;
      return MaterialApp(
        theme: isInstagram ? AppTheme.instagram : AppTheme.tiktok,
        home: const AppShell(),
      );
    });
  }
}
```

---

## 🔁 Padrão de uso na UI

```dart
// Widget normal — sem ConsumerWidget nem Get.find
class MeuWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Parte reativa — rebuilda quando posts muda
    return Observer(builder: (_) {
      return ListView.builder(
        itemCount: feedStore.posts.length,
        itemBuilder: (_, i) => PostCard(post: feedStore.posts[i]),
      );
    });
  }
}

// Ação (fora de Observer — não precisa ser reativo)
feedStore.toggleLike(post.id);

// Widget com estado local — StatefulWidget normal
class SearchScreen extends StatefulWidget { ... }
class _SearchScreenState extends State<SearchScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Observer(
        builder: (_) => searchStore.hasQuery
            ? _Results(...)
            : _Explore(...),
      ),
    );
  }
}

// Modal bottom sheet — stores globais, sem wrapper necessário
showModalBottomSheet(
  context: context,
  builder: (_) => const _CommentsSheet(), // import direto funciona aqui
);
```

---

## 🔄 Fluxo de dados

```
MockData (core/mock/)
    ↓
Repository (data/) — Dart puro, sem SM
    ↓
Store (state/) — @observable + @action + @computed
    ↓
Widget (instagram/ ou tiktok/) — Observer(builder:) observa @observables
```

---

## ⚠️ Lembrete para próximos branches

Ao iniciar um novo branch de SM:

1. **Copiar este arquivo** como base
2. **Atualizar o cabeçalho** (branch, versão, pacote)
3. **Reescrever cada seção** refletindo o novo SM
4. **Manter a seção "Fluxo de dados"** — ela não muda entre versões

O que NÃO muda entre versões e não precisa estar neste arquivo:
- Repositórios (`data/`)
- Modelos (`domain/`)
- Widgets de UI (`instagram/`, `tiktok/`)
- Dados mock (`core/mock/`)
