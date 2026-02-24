# Gerenciamento de Estado — instaTok
> Branch atual: `riverpod` | Versão: v0.3
> Atualizar este arquivo ao iniciar cada novo branch de SM.

---

## 📦 Pacotes utilizados

```yaml
flutter_riverpod: ^2.6.1
```

---

## 🧩 Como funciona o Riverpod

O **flutter_riverpod** é um gerenciamento de estado baseado em **providers reativos globais**.
Não depende de `BuildContext` para acessar estado — usa `WidgetRef ref` nos widgets.

### Peças fundamentais

| Peça | Papel |
|------|-------|
| `StateNotifier<S>` | Classe base — guarda o estado e o altera via `state = novoState` |
| `StateNotifierProvider<N, S>` | Expõe o notifier e seu estado como provider global |
| `Provider<T>` | Provider simples para dependências (ex: repositórios) |
| `ProviderScope` | Wrapper obrigatório na raiz do app — substitui `MultiBlocProvider` |
| `ConsumerWidget` | Widget que recebe `WidgetRef ref` no `build` — substitui `StatelessWidget` |
| `ConsumerStatefulWidget` | Equivalente de `StatefulWidget` com acesso ao `ref` |
| `ConsumerState<T>` | State de `ConsumerStatefulWidget` — possui `ref` como campo |
| `ref.watch(provider)` | Leitura reativa — reconstrói o widget quando o estado muda |
| `ref.read(provider.notifier)` | Acesso ao notifier **sem** assinar — usado em callbacks/ações |

### Diferença entre Riverpod e BLoC

| BLoC (Cubit) | Riverpod (StateNotifier) |
|---|---|
| `context.watch<XCubit>().state` | `ref.watch(xProvider)` |
| `context.read<XCubit>().method()` | `ref.read(xProvider.notifier).method()` |
| `BlocBuilder<C, S>(builder: ...)` | `ref.watch(provider)` no build do `ConsumerWidget` |
| `BlocProvider.value` no modal | Desnecessário — providers são globais |
| `MultiBlocProvider` em main.dart | `ProviderScope` em main.dart |
| `Cubit<S>` com `emit()` | `StateNotifier<S>` com `state =` |

---

## 🗂️ Notifiers do app

### `LayoutModeNotifier` — `lib/core/state/layout_mode_notifier.dart`
Estado: `AppMode` (enum direto como state — sem classe wrapper)

```dart
// Provider global
final layoutModeProvider = StateNotifierProvider<LayoutModeNotifier, AppMode>(
  (_) => LayoutModeNotifier(),
);

// Estado
AppMode (state) = instagram | tiktok

// Ações
void toggle()              // alterna entre os dois modos
void setMode(AppMode mode) // define um modo específico

// Getters computados (no notifier)
bool get isInstagram
bool get isTikTok
```

**Usado em:** `_AppRoot` (tema), `AppShell` (nav bar), botão de alternância no AppBar.

---

### `FeedNotifier` — `lib/features/feed/state/feed_notifier.dart`
Estado: `FeedState`

```dart
// Providers
final feedRepositoryProvider = Provider<FeedRepository>((_) => FeedRepository());
final feedProvider = StateNotifierProvider<FeedNotifier, FeedState>(
  (ref) => FeedNotifier(ref.watch(feedRepositoryProvider)),
);

// FeedState
List<PostModel> posts
bool isLoading

// Ações do notifier
void toggleLike(String postId)     // curte/descurte um post
void updatePost(PostModel updated) // sincroniza post após comentário
```

**Usado em:** `InstagramFeedScreen`, `TikTokFeedScreen`, `_SideActions` (TikTok), sheets de comentários.

---

### `ProfileNotifier` — `lib/features/profile/state/profile_notifier.dart`
Estado: `ProfileState`

```dart
// Providers
final profileRepositoryProvider = Provider<ProfileRepository>((_) => ProfileRepository());
final profileProvider = StateNotifierProvider<ProfileNotifier, ProfileState>(
  (ref) => ProfileNotifier(ref.watch(profileRepositoryProvider)),
);

// ProfileState
UserModel? currentUser
UserModel? viewedUser
List<PostModel> posts
bool isLoading

// Ações do notifier
void loadUser(String userId) // carrega perfil de outro usuário
void toggleFollow()          // segue/deixa de seguir
```

**Usado em:** `InstagramProfileScreen`, `TikTokProfileScreen`.

---

### `SearchNotifier` — `lib/features/search/state/search_notifier.dart`
Estado: `SearchState`

```dart
// Providers
final searchRepositoryProvider = Provider<SearchRepository>((_) => SearchRepository());
final searchProvider = StateNotifierProvider<SearchNotifier, SearchState>(
  (ref) => SearchNotifier(ref.watch(searchRepositoryProvider)),
);

// SearchState
String query
List<PostModel> explore
List<PostModel> postResults
List<UserModel> userResults
bool get hasQuery  // getter derivado

// Ações do notifier
void search(String query)
void clear()
```

**Usado em:** `InstagramSearchScreen`, `TikTokSearchScreen`.

---

### `CommentsNotifier` — `lib/features/comments/state/comments_notifier.dart`
Estado: `CommentsState`

```dart
// Providers
final commentsRepositoryProvider = Provider<CommentsRepository>((_) => CommentsRepository());
final commentsProvider = StateNotifierProvider<CommentsNotifier, CommentsState>(
  (ref) => CommentsNotifier(ref.watch(commentsRepositoryProvider)),
);

// CommentsState
PostModel? post
List<CommentModel> comments

// Ações do notifier
void loadPost(PostModel post)      // carrega comentários de um post
PostModel? addComment({...})       // adiciona comentário e retorna post atualizado
```

**Usado em:** bottom sheet de comentários (Instagram e TikTok).

---

## 🔌 Registro em `main.dart`

```dart
void main() {
  runApp(const ProviderScope(child: InstatokApp()));
}
```

Não há registro explícito de providers — eles são top-level e criados sob demanda pelo Riverpod.

---

## 🔁 Padrão de uso na UI

```dart
// Widget reativo — substitui StatelessWidget
class MeuWidget extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Leitura reativa (rebuilda quando o estado muda)
    final state = ref.watch(feedProvider);

    // Ação (sem reconstrução)
    ref.read(feedProvider.notifier).toggleLike(post.id);

    return ListView.builder(itemCount: state.posts.length, ...);
  }
}

// Widget com estado local — substitui StatefulWidget
class MeuWidgetComEstado extends ConsumerStatefulWidget {
  @override
  ConsumerState<MeuWidgetComEstado> createState() => _State();
}

class _State extends ConsumerState<MeuWidgetComEstado> {
  @override
  Widget build(BuildContext context) {
    final state = ref.watch(searchProvider); // ref disponível no ConsumerState
    return ...;
  }
}

// Modal bottom sheet — sem BlocProvider.value (providers são globais)
showModalBottomSheet(
  context: context,
  builder: (_) => const _CommentsSheet(), // acessa ref.watch internamente
);
```

---

## 🔄 Fluxo de dados

```
MockData (core/mock/)
    ↓
Repository (data/) — Dart puro, sem SM
    ↓
StateNotifier (state/) — recebe repository via Provider, guarda estado via state=, expõe via StateNotifierProvider
    ↓
Widget (instagram/ ou tiktok/) — consome via ref.watch / ref.read em ConsumerWidget
```

---

## ⚠️ Lembrete para próximos branches

Ao iniciar um novo branch de SM (GetX, MobX):

1. **Copiar este arquivo** como base
2. **Atualizar o cabeçalho** (branch, versão, pacote)
3. **Reescrever cada seção** refletindo o novo SM
4. **Manter a seção "Fluxo de dados"** — ela não muda entre versões

O que NÃO muda entre versões e não precisa estar neste arquivo:
- Repositórios (`data/`)
- Modelos (`domain/`)
- Widgets de UI (`instagram/`, `tiktok/`)
- Dados mock (`core/mock/`)
