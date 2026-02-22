# Plano: v0.1 — Provider | App funcional com dados mockados
> Iniciado em: Fevereiro 2026
> Versão: v0.1 (Provider)

---

## 🎯 Objetivo desta versão
Construir o app instaTok completo e funcional usando **Provider** como gerenciamento de estado.
A arquitetura deve ser desenhada para que nas versões futuras (v0.2–v0.5) apenas a pasta
`state/` de cada feature precise ser substituída.

---

## 🔧 Sessão atual — Correções pós-fase 7
- [x] A — Corrigir bug Explorar: vídeos exibem fundo escuro + ícone de play em vez de tentar carregar .mp4 como imagem (instagram_search_screen.dart + tiktok_search_screen.dart)
- [x] B — Mover botão de alternância Instagram ↔ TikTok para o AppBar das telas de Perfil (instagram_profile_screen.dart + tiktok_profile_screen.dart)
- [x] C — Remover botão de alternância da nav bar — app_shell.dart simplificado para 3 itens cada modo

---

## ✅ Passos Concluídos
- [x] 1.1 — Dependências instaladas no pubspec.yaml (provider 6.1.5, video_player 2.11.0, cached_network_image 3.4.1, flutter_staggered_grid_view 0.7.0, image_picker 1.2.1)
- [x] 1.2 — Estrutura de pastas criada em lib/ (core/theme, core/mock, features/feed|profile|search|comments com domain/data/state/instagram/tiktok, shared/widgets)
- [x] 1.3 — Design system criado: app_colors.dart (InstagramColors + TikTokColors), app_typography.dart, app_theme.dart (ThemeData para cada modo)
- [x] 2.1 — UserModel criado em features/profile/domain/ (id, name, username, avatarUrl, bio, followers, following, isFollowing, copyWith)
- [x] 2.2 — PostModel e CommentModel criados em features/feed/domain/ (id, userId, mediaType, mediaUrl, caption, likes, isLiked, comments, copyWith)
- [x] 2.3 — MockData criado em core/mock/ (5 usuários, 8 posts com imagens e vídeos, helpers: userById, postsByUser, search, currentUser)
- [x] 2.4 — Repositórios mock criados: FeedRepository, ProfileRepository, SearchRepository, CommentsRepository (Dart puro, sem SM)
- [x] 3.1 — LayoutModeProvider criado em core/state/ (toggle Instagram/TikTok)
- [x] 3.2 — FeedProvider criado (getFeed, toggleLike, updatePost)
- [x] 3.3 — ProfileProvider criado (loadUser, toggleFollow)
- [x] 3.4 — SearchProvider criado (search, clear, explore)
- [x] 3.5 — CommentsProvider criado (loadPost, addComment)
- [x] 3.6 — main.dart reescrito com MultiProvider + tema dinâmico por modo
- [x] 4.1 — AppShell criado (IndexedStack + nav bar que muda visual por modo)
- [x] 4.2 — Botão de alternância Instagram ↔ TikTok na nav bar (centro)
- [x] 4.3 — Telas placeholder criadas para todas as features (feed/search/profile × instagram/tiktok)
- [x] 5.1 — Feed Instagram completo: InstagramFeedScreen + InstagramPostCard (header, mídia, ações, legenda, comentários inline)
- [x] 5.3 — InstagramVideoPlayer criado (video_player, play/pause por toque)
- [x] 5.2 — Feed TikTok completo: PageView vertical fullscreen + TikTokPostItem (overlay ações lateral, info inferior, gradiente)
- [x] 5.4 — Curtir atualiza estado via FeedProvider nos dois modos
- [x] 6.1 — Perfil Instagram: avatar, bio, stats, seguir/seguindo, grid 3 colunas
- [x] 6.2 — Perfil TikTok: avatar centralizado, stats, seguir, grid 2 colunas com contagem
- [x] 6.3 — toggleFollow implementado via ProfileProvider nos dois modos
- [x] 7.1 — Busca Instagram: campo de texto + explore grid 3 colunas + resultados (contas + posts)
- [x] 7.2 — Busca TikTok: campo de texto + trending list com thumbnail + resultados (contas + grid 2 colunas)
- [x] 7.3 — Ambas conectadas ao SearchProvider (search, clear, explore)

---

## 🔲 Passos Pendentes

### FASE 1 — Fundação
- [ ] 1.2 — Criar estrutura de pastas completa em lib/ (core/, features/, shared/)
- [ ] 1.3 — Criar o design system: cores, tipografia e tema para modo Instagram e modo TikTok (`core/theme/`)

### FASE 2 — Dados Mock
- [ ] 2.1 — Criar modelo `UserModel` (id, nome, username, avatar, bio, seguidores, seguindo)
- [ ] 2.2 — Criar modelo `PostModel` (id, userId, tipo: imagem/vídeo, url, legenda, curtidas, comentários, data)
- [ ] 2.3 — Criar `MockData` com lista de usuários e posts falsos (`core/mock/`)
- [ ] 2.4 — Criar repositórios mock: `FeedRepository`, `ProfileRepository`, `SearchRepository`, `CommentsRepository` (Dart puro, sem Provider)

### FASE 3 — Estado Global (Provider)
- [ ] 3.1 — Criar `LayoutModeProvider` — controla se o app está em modo Instagram ou TikTok
- [ ] 3.2 — Criar `FeedProvider` — lista de posts do feed
- [ ] 3.3 — Criar `ProfileProvider` — dados do perfil do usuário
- [ ] 3.4 — Criar `SearchProvider` — estado da busca
- [ ] 3.5 — Criar `CommentsProvider` — comentários de um post
- [ ] 3.6 — Registrar todos os providers no `main.dart` via `MultiProvider`

### FASE 4 — Navegação e Shell
- [ ] 4.1 — Criar `AppShell` — bottom nav bar que muda de visual conforme o modo ativo
- [ ] 4.2 — Criar botão de alternância de layout (Instagram ↔ TikTok) na AppBar/nav
- [ ] 4.3 — Garantir que a troca de modo preserva a aba ativa e o scroll do feed

### FASE 5 — Feature: Feed
- [ ] 5.1 — Criar widgets do feed modo Instagram (cards verticais com imagem/vídeo + ações)
- [ ] 5.2 — Criar widgets do feed modo TikTok (tela cheia com overlay de ações)
- [ ] 5.3 — Implementar reprodução de vídeo nos dois modos (video_player)
- [ ] 5.4 — Implementar ação de curtir (atualiza estado via FeedProvider)

### FASE 6 — Feature: Perfil
- [ ] 6.1 — Criar tela de perfil modo Instagram (avatar, bio, grid de posts)
- [ ] 6.2 — Criar tela de perfil modo TikTok (avatar, bio, grid de vídeos com estilo TikTok)
- [ ] 6.3 — Implementar ação de seguir/deixar de seguir

### FASE 7 — Feature: Busca
- [ ] 7.1 — Criar tela de busca modo Instagram (grid de resultados)
- [ ] 7.2 — Criar tela de busca modo TikTok (lista de resultados com thumbnail)
- [ ] 7.3 — Conectar campo de busca ao SearchProvider

### FASE 8 — Feature: Comentários
- [ ] 8.1 — Criar bottom sheet / tela de comentários (compartilhado nos dois modos)
- [ ] 8.2 — Implementar adição de comentário (mock, sem persistência)

### FASE 9 — Ajustes finais v0.1
- [x] 9.1 — Transição revisada: players de vídeo dispostos corretamente, barra de status gerenciada via AppBarTheme + chamada manual no feed TikTok fullscreen, aba preservada via _currentIndex no AppShell
- [x] 9.2 — Auditoria concluída: zero imports de SM em domain/ e data/ — único "provider" em comments_repository.dart é menção em comentário de texto
- [x] 9.3 — CLAUDE.md atualizado com seção "O QUE MUDA NA v0.2 (BLoC)": mapeamento Provider→Cubit, estrutura de arquivos, pacotes e padrão de State

---

## 📝 Contexto (para retomar se sessão cair)
**v0.1 CONCLUÍDA.** Todas as fases (1–9) entregues.
App funcional com Provider: feed Instagram/TikTok, perfil, busca e estrutura pronta para refatoração.
Próximo: iniciar v0.2 (BLoC) — refatorar apenas a pasta `state/` de cada feature conforme documentado no CLAUDE.md.

---

## ⚠️ Regras desta versão
- Usar **somente Provider** como SM — nada de BLoC, GetX ou Riverpod nesta versão
- Repositórios e modelos em Dart puro (sem `import 'package:provider/...'`)
- Dados mockados em `core/mock/` — nenhuma chamada de rede ou Firebase
- Plataforma: Android e iOS (sem código específico de Web)
