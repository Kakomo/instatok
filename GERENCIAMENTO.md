# Gerenciamento de Estado — instaTok
> Branch atual: `getx` | Versão: v0.4
> Atualizar este arquivo ao iniciar cada novo branch de SM.

---

## 📦 Pacotes utilizados

```yaml
get: ^4.6.6
```

---

## 🧩 Como funciona o GetX

O **get** é um ecossistema completo: gerenciamento de estado, navegação e injeção de dependências.
O estado reativo usa variáveis `.obs` que notificam automaticamente os `Obx(() => ...)` que as observam.

### Peças fundamentais

| Peça | Papel |
|------|-------|
| `GetxController` | Classe base — contém variáveis `.obs` e métodos de lógica |
| `.obs` | Torna qualquer valor reativo (`RxInt`, `RxList`, `Rxn<T>`, etc.) |
| `Obx(() => widget)` | Reconstrói o widget quando qualquer `.obs` lido dentro dele muda |
| `Get.put(controller)` | Registra e cria uma instância do controller |
| `Get.find<C>()` | Recupera a instância já registrada de um controller |
| `GetMaterialApp` | Substitui `MaterialApp` — habilita navegação e DI do GetX |
| `onInit()` | Hook chamado automaticamente após o controller ser criado |

### Diferença entre GetX e Riverpod

| Riverpod | GetX |
|---|---|
| `StateNotifier<S>` + `StateNotifierProvider` | `GetxController` com variáveis `.obs` |
| `state = novoState` (imutável) | `variavel.value = novoValue` (mutável) |
| `ref.watch(provider)` | `Obx(() => controller.variavel.value)` |
| `ref.read(provider.notifier).method()` | `Get.find<Controller>().method()` |
| `ConsumerWidget` / `ConsumerStatefulWidget` | `StatelessWidget` / `StatefulWidget` normais |
| `ProviderScope` na raiz | `Get.put()` antes de `runApp()` |
| Classes de State separadas (`*_state.dart`) | Sem State class — variáveis diretamente no controller |

---

## 🗂️ Controllers do app

### `LayoutModeController` — `lib/core/state/layout_mode_controller.dart`

```dart
// Variáveis reativas
final _mode = AppMode.instagram.obs  // Rx<AppMode>

// Getters computados
bool get isInstagram
bool get isTikTok

// Ações
void toggle()
void setMode(AppMode m)
```

**Usado em:** `InstatokApp` (tema), `AppShell` (nav bar), botão de alternância no AppBar.

---

### `FeedController` — `lib/features/feed/state/feed_controller.dart`

```dart
// Variáveis reativas
final posts = <PostModel>[].obs      // RxList<PostModel>
final isLoading = false.obs          // RxBool

// Ações
void toggleLike(String postId)
void updatePost(PostModel updated)
```

**Usado em:** `InstagramFeedScreen`, `TikTokFeedScreen`, `_SideActions`, sheets de comentários.

---

### `ProfileController` — `lib/features/profile/state/profile_controller.dart`

```dart
// Variáveis reativas
final currentUser = Rxn<UserModel>()  // Rxn<UserModel> (nullable)
final viewedUser = Rxn<UserModel>()
final posts = <PostModel>[].obs
final isLoading = false.obs

// Ações
void loadUser(String userId)
void toggleFollow()
```

**Usado em:** `InstagramProfileScreen`, `TikTokProfileScreen`.

---

### `AppSearchController` — `lib/features/search/state/search_controller.dart`
> Renomeado para evitar conflito com `SearchController` do Flutter (material.dart).

```dart
// Variáveis reativas
final query = ''.obs
final explore = <PostModel>[].obs
final postResults = <PostModel>[].obs
final userResults = <UserModel>[].obs

// Getter computado
bool get hasQuery

// Ações
void search(String q)
void clear()
```

**Usado em:** `InstagramSearchScreen`, `TikTokSearchScreen`.

---

### `CommentsController` — `lib/features/comments/state/comments_controller.dart`

```dart
// Variáveis reativas
final post = Rxn<PostModel>()
final comments = <CommentModel>[].obs

// Ações
void loadPost(PostModel p)
PostModel? addComment({...})
```

**Usado em:** bottom sheet de comentários (Instagram e TikTok).

---

## 🔌 Registro em `main.dart`

```dart
void main() {
  Get.put(LayoutModeController());
  Get.put(FeedController(FeedRepository()));
  Get.put(ProfileController(ProfileRepository()));
  Get.put(AppSearchController(SearchRepository()));
  Get.put(CommentsController(CommentsRepository()));
  runApp(const InstatokApp());
}
```

---

## 🔁 Padrão de uso na UI

```dart
// Widget normal — sem ConsumerWidget
class MeuWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final c = Get.find<FeedController>();

    // Parte reativa — rebuilda quando posts muda
    return Obx(() => ListView.builder(
      itemCount: c.posts.length,
      itemBuilder: (_, i) => PostCard(post: c.posts[i]),
    ));
  }
}

// Ação (sem Obx — não precisa ser reativo)
Get.find<FeedController>().toggleLike(post.id);

// Widget com estado local — StatefulWidget normal
class SearchScreen extends StatefulWidget { ... }
class _SearchScreenState extends State<SearchScreen> {
  @override
  Widget build(BuildContext context) {
    final c = Get.find<AppSearchController>();
    return Scaffold(
      body: Obx(() => c.hasQuery ? _Results(...) : _Explore(...)),
    );
  }
}

// Modal bottom sheet — controllers globais, sem wrapper necessário
showModalBottomSheet(
  context: context,
  builder: (_) => const _CommentsSheet(), // Get.find funciona aqui
);
```

---

## 🔄 Fluxo de dados

```
MockData (core/mock/)
    ↓
Repository (data/) — Dart puro, sem SM
    ↓
GetxController (state/) — variáveis .obs + lógica
    ↓
Widget (instagram/ ou tiktok/) — Obx(() => ...) observa variáveis .obs
```

---

## ⚠️ Lembrete para próximos branches

Ao iniciar um novo branch de SM (MobX):

1. **Copiar este arquivo** como base
2. **Atualizar o cabeçalho** (branch, versão, pacote)
3. **Reescrever cada seção** refletindo o novo SM
4. **Manter a seção "Fluxo de dados"** — ela não muda entre versões

O que NÃO muda entre versões e não precisa estar neste arquivo:
- Repositórios (`data/`)
- Modelos (`domain/`)
- Widgets de UI (`instagram/`, `tiktok/`)
- Dados mock (`core/mock/`)
