# Gerenciamento de Estado — instaTok
> Branch atual: `provider` | Versão: v0.1
> Atualizar este arquivo ao iniciar cada novo branch de SM.

---

## 📦 Pacote utilizado

```yaml
provider: ^6.1.5
```

---

## 🧩 Como funciona o Provider

O **Provider** é um wrapper sobre o `InheritedWidget` do Flutter.
Ele permite expor objetos na árvore de widgets e notificar reconstruções quando o estado muda.

### Peças fundamentais

| Peça | Papel |
|------|-------|
| `ChangeNotifier` | Classe base dos providers — guarda o estado e expõe `notifyListeners()` |
| `ChangeNotifierProvider` | Cria e injeta o provider na árvore de widgets |
| `MultiProvider` | Registra todos os providers de uma vez no `main.dart` |
| `context.watch<T>()` | Assina o provider — reconstrói o widget quando o estado muda |
| `context.read<T>()` | Acessa o provider **sem** assinar — usado em callbacks/ações |
| `context.select<T, R>()` | Assina apenas um campo específico — evita reconstruções desnecessárias |

---

## 🗂️ Providers do app

### `LayoutModeProvider` — `lib/core/state/layout_mode_provider.dart`
Controla o modo ativo do app (Instagram ou TikTok).

```dart
// Estado
AppMode _mode = AppMode.instagram;

// Ações
void toggle()              // alterna entre os dois modos
void setMode(AppMode mode) // define um modo específico

// Getters
bool get isInstagram
bool get isTikTok
```

**Usado em:** `_AppRoot` (tema), `AppShell` (nav bar), botão de alternância no AppBar.

---

### `FeedProvider` — `lib/features/feed/state/feed_provider.dart`
Gerencia a lista de posts do feed.

```dart
// Estado
List<PostModel> _posts
bool _isLoading

// Ações
void toggleLike(String postId)     // curte/descurte um post
void updatePost(PostModel updated) // sincroniza post após comentário
```

**Recebe:** `FeedRepository` via construtor.
**Usado em:** `InstagramFeedScreen`, `TikTokFeedScreen`.

---

### `ProfileProvider` — `lib/features/profile/state/profile_provider.dart`
Gerencia o perfil do usuário visualizado e seus posts.

```dart
// Estado
UserModel? _currentUser  // usuário logado
UserModel? _viewedUser   // perfil em exibição
List<PostModel> _posts
bool _isLoading

// Ações
void loadUser(String userId) // carrega perfil de outro usuário
void toggleFollow()          // segue/deixa de seguir
```

**Recebe:** `ProfileRepository` via construtor.
**Usado em:** `InstagramProfileScreen`, `TikTokProfileScreen`.

---

### `SearchProvider` — `lib/features/search/state/search_provider.dart`
Gerencia o estado da busca e o grid de exploração.

```dart
// Estado
String _query
List<PostModel> _explore      // grid inicial (sem busca ativa)
List<PostModel> _postResults  // resultados de posts
List<UserModel> _userResults  // resultados de usuários

// Ações
void search(String query) // executa busca
void clear()              // limpa busca

// Getter derivado
bool get hasQuery
```

**Recebe:** `SearchRepository` via construtor.
**Usado em:** `InstagramSearchScreen`, `TikTokSearchScreen`.

---

### `CommentsProvider` — `lib/features/comments/state/comments_provider.dart`
Gerencia os comentários do post aberto.

```dart
// Estado
PostModel? _post
List<CommentModel> _comments

// Ações
void loadPost(PostModel post)   // carrega comentários de um post
PostModel? addComment({...})    // adiciona comentário e retorna post atualizado
```

**Recebe:** `CommentsRepository` via construtor.
**Usado em:** bottom sheet de comentários (Instagram e TikTok).

---

## 🔌 Registro em `main.dart`

```dart
MultiProvider(
  providers: [
    ChangeNotifierProvider(create: (_) => LayoutModeProvider()),
    ChangeNotifierProvider(create: (_) => FeedProvider(FeedRepository())),
    ChangeNotifierProvider(create: (_) => ProfileProvider(ProfileRepository())),
    ChangeNotifierProvider(create: (_) => SearchProvider(SearchRepository())),
    ChangeNotifierProvider(create: (_) => CommentsProvider(CommentsRepository())),
  ],
  child: const _AppRoot(),
)
```

---

## 🔁 Padrão de uso na UI

```dart
// Leitura reativa (reconstrói ao mudar)
final posts = context.watch<FeedProvider>().posts;

// Leitura seletiva (reconstrói só se isInstagram mudar)
final isInstagram = context.select<LayoutModeProvider, bool>((p) => p.isInstagram);

// Ação (sem reconstrução)
context.read<FeedProvider>().toggleLike(post.id);
```

---

## 🔄 Fluxo de dados

```
MockData (core/mock/)
    ↓
Repository (data/) — Dart puro, sem SM
    ↓
Provider (state/) — recebe repository, guarda estado, expõe via getters
    ↓
Widget (instagram/ ou tiktok/) — consome via context.watch / context.read
```

---

## ⚠️ Lembrete para próximos branches

Ao iniciar um novo branch de SM (BLoC, Riverpod, GetX, MobX):

1. **Copiar este arquivo** como base
2. **Atualizar o cabeçalho** (branch, versão, pacote)
3. **Reescrever cada seção** refletindo o novo SM
4. **Manter a seção "Fluxo de dados"** — ela não muda entre versões

O que NÃO muda entre versões e não precisa estar neste arquivo:
- Repositórios (`data/`)
- Modelos (`domain/`)
- Widgets de UI (`instagram/`, `tiktok/`)
- Dados mock (`core/mock/`)
