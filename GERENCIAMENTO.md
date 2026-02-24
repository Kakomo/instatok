# Gerenciamento de Estado — instaTok
> Branch atual: `bloc` | Versão: v0.2
> Atualizar este arquivo ao iniciar cada novo branch de SM.

---

## 📦 Pacotes utilizados

```yaml
flutter_bloc: ^8.1.6
equatable: ^2.0.7
```

---

## 🧩 Como funciona o BLoC/Cubit

O **flutter_bloc** é baseado no padrão BLoC (Business Logic Component).
O **Cubit** é a versão simplificada do BLoC — sem eventos explícitos, apenas métodos que chamam `emit()`.

### Peças fundamentais

| Peça | Papel |
|------|-------|
| `Cubit<S>` | Classe base — guarda o estado e expõe métodos que chamam `emit(novoState)` |
| `BlocProvider` | Cria e injeta o cubit na árvore de widgets |
| `MultiBlocProvider` | Registra todos os cubits de uma vez no `main.dart` |
| `BlocBuilder<C, S>` | Reconstrói o widget quando o cubit emite novo estado |
| `context.watch<C>()` | Retorna o cubit e reconstrói quando ele emite |
| `context.read<C>()` | Acessa o cubit **sem** assinar — usado em callbacks/ações |
| `BlocProvider.value` | Passa um cubit existente para um sub-contexto (ex: modal bottom sheet) |

### Diferença entre Cubit e BLoC puro

| Cubit | BLoC |
|-------|------|
| Métodos públicos chamam `emit()` diretamente | Recebe eventos (`add(Evento)`) e os mapeia em estados |
| Mais simples, menos boilerplate | Mais explícito, melhor para fluxos complexos |
| Usado nesta versão | Usado quando há múltiplos caminhos de resposta a um evento |

---

## 🗂️ Cubits do app

### `LayoutModeCubit` — `lib/core/state/layout_mode_cubit.dart`
Estado: `AppMode` (enum direto como state — sem classe wrapper)

```dart
// Estado
AppMode (state) = instagram | tiktok

// Ações
void toggle()              // alterna entre os dois modos
void setMode(AppMode mode) // define um modo específico

// Getters computados
bool get isInstagram
bool get isTikTok
```

**Usado em:** `_AppRoot` (tema), `AppShell` (nav bar), botão de alternância no AppBar.

---

### `FeedCubit` — `lib/features/feed/state/feed_cubit.dart`
Estado: `FeedState`

```dart
// FeedState
List<PostModel> posts
bool isLoading

// Ações do cubit
void toggleLike(String postId)     // curte/descurte um post
void updatePost(PostModel updated) // sincroniza post após comentário
```

**Recebe:** `FeedRepository` via construtor.
**Usado em:** `InstagramFeedScreen`, `TikTokFeedScreen`, `_SideActions` (TikTok), sheets de comentários.

---

### `ProfileCubit` — `lib/features/profile/state/profile_cubit.dart`
Estado: `ProfileState`

```dart
// ProfileState
UserModel? currentUser
UserModel? viewedUser
List<PostModel> posts
bool isLoading

// Ações do cubit
void loadUser(String userId) // carrega perfil de outro usuário
void toggleFollow()          // segue/deixa de seguir
```

**Recebe:** `ProfileRepository` via construtor.
**Usado em:** `InstagramProfileScreen`, `TikTokProfileScreen`.

---

### `SearchCubit` — `lib/features/search/state/search_cubit.dart`
Estado: `SearchState`

```dart
// SearchState
String query
List<PostModel> explore
List<PostModel> postResults
List<UserModel> userResults
bool get hasQuery  // getter derivado

// Ações do cubit
void search(String query)
void clear()
```

**Recebe:** `SearchRepository` via construtor.
**Usado em:** `InstagramSearchScreen`, `TikTokSearchScreen`.

---

### `CommentsCubit` — `lib/features/comments/state/comments_cubit.dart`
Estado: `CommentsState`

```dart
// CommentsState
PostModel? post
List<CommentModel> comments

// Ações do cubit
void loadPost(PostModel post)      // carrega comentários de um post
PostModel? addComment({...})       // adiciona comentário e retorna post atualizado
```

**Recebe:** `CommentsRepository` via construtor.
**Usado em:** bottom sheet de comentários (Instagram e TikTok).

---

## 🔌 Registro em `main.dart`

```dart
MultiBlocProvider(
  providers: [
    BlocProvider(create: (_) => LayoutModeCubit()),
    BlocProvider(create: (_) => FeedCubit(FeedRepository())),
    BlocProvider(create: (_) => ProfileCubit(ProfileRepository())),
    BlocProvider(create: (_) => SearchCubit(SearchRepository())),
    BlocProvider(create: (_) => CommentsCubit(CommentsRepository())),
  ],
  child: const _AppRoot(),
)
```

---

## 🔁 Padrão de uso na UI

```dart
// Leitura reativa com BlocBuilder (rebuilda quando o estado muda)
BlocBuilder<FeedCubit, FeedState>(
  builder: (context, state) {
    return ListView.builder(itemCount: state.posts.length, ...);
  },
)

// Leitura reativa inline (equivalente ao watch do Provider)
final state = context.watch<SearchCubit>().state;

// Leitura seletiva (evita rebuilds desnecessários)
final isInstagram = context.select<LayoutModeCubit, bool>((c) => c.isInstagram);

// Ação (sem reconstrução)
context.read<FeedCubit>().toggleLike(post.id);

// Passar cubit para modal bottom sheet
BlocProvider.value(
  value: context.read<CommentsCubit>(),
  child: const _CommentsSheet(),
)
```

---

## 🔄 Fluxo de dados

```
MockData (core/mock/)
    ↓
Repository (data/) — Dart puro, sem SM
    ↓
Cubit (state/) — recebe repository, guarda estado via emit(), expõe via state
    ↓
Widget (instagram/ ou tiktok/) — consome via BlocBuilder ou context.watch/read
```

---

## ⚠️ Lembrete para próximos branches

Ao iniciar um novo branch de SM (Riverpod, GetX, MobX):

1. **Copiar este arquivo** como base
2. **Atualizar o cabeçalho** (branch, versão, pacote)
3. **Reescrever cada seção** refletindo o novo SM
4. **Manter a seção "Fluxo de dados"** — ela não muda entre versões

O que NÃO muda entre versões e não precisa estar neste arquivo:
- Repositórios (`data/`)
- Modelos (`domain/`)
- Widgets de UI (`instagram/`, `tiktok/`)
- Dados mock (`core/mock/`)
