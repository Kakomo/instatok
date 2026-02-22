# referencia-base.md — Análise dos Projetos de Referência
> Criado em: Fevereiro 2026
> Repositórios analisados como base para o instaTok

---

## 1. Instagram Flutter Clone
**Repo:** https://github.com/RivaanRanawat/instagram-flutter-clone
**Descrição:** Clone responsivo do Instagram com Flutter & Firebase (Android, iOS e Web)
**Estrelas:** 922 | **Forks:** 496

### Estrutura de Pastas (lib/)
```
lib/
├── main.dart
├── models/
│   ├── post.dart
│   └── user.dart
├── providers/
│   └── user_provider.dart
├── resources/
│   ├── auth_methods.dart
│   ├── firestore_methods.dart
│   └── storage_methods.dart
├── responsive/
│   ├── mobile_screen_layout.dart
│   ├── responsive_layout.dart
│   └── web_screen_layout.dart
├── screens/
│   ├── add_post_screen.dart
│   ├── comments_screen.dart
│   ├── feed_screen.dart
│   ├── login_screen.dart
│   ├── profile_screen.dart
│   ├── search_screen.dart
│   └── signup_screen.dart
├── utils/
│   ├── colors.dart
│   ├── global_variable.dart
│   └── utils.dart
└── widgets/
    ├── comment_card.dart
    ├── follow_button.dart
    ├── like_animation.dart
    ├── post_card.dart
    └── text_field_input.dart
```

### Dependências
| Pacote | Versão | Uso |
|--------|--------|-----|
| `firebase_core` | ^2.14.0 | Inicialização Firebase |
| `firebase_auth` | ^4.6.3 | Autenticação email/senha |
| `cloud_firestore` | ^4.8.1 | Banco de dados em tempo real |
| `firebase_storage` | ^11.2.3 | Upload de imagens |
| `provider` | ^6.0.1 | Gerenciamento de estado |
| `flutter_staggered_grid_view` | ^0.6.2 | Grid de fotos no perfil |
| `flutter_svg` | ^2.0.7 | Ícone SVG do Instagram |
| `image_picker` | ^0.8.4+4 | Seleção de foto da galeria |
| `intl` | ^0.18.1 | Formatação de data |
| `uuid` | ^3.0.5 | Geração de IDs únicos |

### Gerenciamento de Estado
**Provider** — Um único `UserProvider` que mantém o usuário autenticado e o disponibiliza para toda a árvore de widgets.

### Arquitetura
**Service/Repository pattern** com 4 camadas:
1. **Models** — `User`, `Post` (serialização Firestore)
2. **Resources** — Classes de serviço (`auth_methods`, `firestore_methods`, `storage_methods`)
3. **Providers** — Consumem os Resources e expõem estado para a UI
4. **Screens + Widgets** — Camada pura de UI

### Responsividade
Camada `responsive/` dedicada: decide entre layout mobile (bottom nav) e web (side nav) com base na largura da tela.

### Funcionalidades Implementadas
- Login / Cadastro com email e senha
- Feed de posts com imagens e legendas
- Curtir e comentar posts
- Buscar usuários
- Seguir/deixar de seguir usuários
- Perfil com contagem de posts, seguidores e seguindo
- Upload de posts com imagem da galeria
- Tudo em tempo real via Firestore

---

## 2. TikTok Flutter Clone
**Repo:** https://github.com/RivaanRanawat/tiktok-flutter-clone
**Descrição:** Clone full stack do TikTok com Flutter, Firebase & GetX
**Estrelas:** 395 | **Forks:** 210

### Estrutura de Pastas (lib/)
```
lib/
├── main.dart
├── constants.dart
├── controllers/
│   ├── auth_controller.dart
│   ├── comment_controller.dart
│   ├── profile_controller.dart
│   ├── search_controller.dart
│   ├── upload_video_controller.dart
│   └── video_controller.dart
├── models/
│   ├── comment.dart
│   ├── user.dart
│   └── video.dart
└── views/
    ├── screens/
    │   ├── auth/
    │   │   ├── login_screen.dart
    │   │   └── signup_screen.dart
    │   ├── add_video_screen.dart
    │   ├── comment_screen.dart
    │   ├── confirm_screen.dart
    │   ├── home_screen.dart
    │   ├── profile_screen.dart
    │   ├── search_screen.dart
    │   └── video_screen.dart
    └── widgets/
        ├── circle_animation.dart
        ├── custom_icon.dart
        ├── text_input_field.dart
        └── video_player_iten.dart
```

### Dependências
| Pacote | Versão | Uso |
|--------|--------|-----|
| `get` | ^4.6.1 | GetX — estado, rotas e injeção de dependência |
| `firebase_core` | ^1.11.0 | Inicialização Firebase |
| `firebase_auth` | ^3.3.5 | Autenticação email/senha |
| `cloud_firestore` | ^3.1.6 | Banco de dados (posts, usuários, comentários) |
| `firebase_storage` | ^10.2.5 | Upload de vídeos e imagens |
| `video_player` | ^2.2.11 | Reprodução de vídeos no feed |
| `video_compress` | ^3.1.0 | Compressão de vídeo antes do upload |
| `image_picker` | ^0.8.4+4 | Seleção de vídeo da galeria/câmera |
| `cached_network_image` | ^3.2.0 | Cache eficiente de imagens de rede |
| `timeago` | ^3.1.0 | Timestamps legíveis ("há 2 minutos") |

### Gerenciamento de Estado
**GetX** — Cada feature tem um `GetxController` dedicado. Controllers são injetados reativamente nas views. GetX também cuida de rotas e injeção de dependência.

### Arquitetura
**MVC estrito:**
1. **Models** — `User`, `Video`, `Comment`
2. **Views** — Screens + Widgets (zero lógica de negócio)
3. **Controllers** — Toda lógica de negócio e chamadas Firebase
4. **constants.dart** — Cores, nomes de coleções Firestore

### Funcionalidades Implementadas
- Login / Cadastro com email e senha
- Feed vertical de vídeos (scroll estilo TikTok)
- Upload de vídeo com legenda
- Compressão de vídeo + geração de thumbnail antes do upload
- Curtir posts e comentários individuais
- Comentar em vídeos
- Buscar usuários
- Seguir/deixar de seguir usuários
- Perfil com contagem de seguidores, seguindo, curtidas e posts

---

## 3. Comparativo Direto

| Aspecto | Instagram Clone | TikTok Clone |
|---------|----------------|--------------|
| **Conteúdo** | Fotos (imagens estáticas) | Vídeos (reprodução contínua) |
| **Layout do feed** | Cards verticais com imagem + ações | Tela cheia com vídeo + overlay de ações |
| **Navegação** | Bottom nav (4 abas) | Bottom nav (5 abas) |
| **Estado** | Provider | GetX |
| **Arquitetura** | Service/Repository | MVC |
| **Responsividade** | Mobile + Web | Mobile apenas |
| **Backend** | Firebase (versões mais novas) | Firebase (versões mais antigas) |
| **Assets** | SVG do logo | Sem asset especial |

---

## 4. O Que Aproveitar para o instaTok

### Telas compartilhadas (presentes nos dois)
As seguintes telas existem em ambos e podem ter **uma implementação base única** com layout alternável:
- `login_screen` / `signup_screen` — lógica idêntica
- `profile_screen` — mesma estrutura, visual diferente
- `search_screen` — mesma lógica, visual diferente
- `comment_screen` — mesma lógica, visual diferente

### Telas exclusivas por modo
| Modo Instagram | Modo TikTok |
|----------------|-------------|
| `feed_screen` (cards de foto) | `video_screen` (vídeo tela cheia) |
| `add_post_screen` (imagem) | `add_video_screen` + `confirm_screen` |

### Estratégia de alternância de layout
O instaTok precisa de uma camada de "tema de layout" que:
1. Mantém a **lógica de negócio e dados compartilhados** (um único BLoC/Provider por feature)
2. Troca apenas a **camada de UI** (widgets de apresentação) com base no modo ativo
3. Um único botão na home dispara a troca de modo (Instagram ↔ TikTok)

### Dependências relevantes a avaliar
- `video_player` — obrigatório para modo TikTok
- `video_compress` — necessário para upload de vídeo
- `image_picker` — necessário nos dois modos
- `cached_network_image` — recomendado nos dois modos
- `flutter_staggered_grid_view` — necessário para grid de perfil no modo Instagram
- Estado: **BLoC** (definido no CLAUDE.md) — diferente dos dois projetos de referência

---

## 5. Pontos de Atenção

1. **Versões de pacotes desatualizadas** — Ambos os projetos usam Firebase em versões antigas. No instaTok, usar as versões mais recentes compatíveis com SDK ^3.x.
2. **GetX vs BLoC** — O TikTok clone usa GetX, mas o CLAUDE.md define BLoC. Não misturar.
3. **Sem backend próprio** — Ambas as referências usam Firebase diretamente. O instaTok seguirá a mesma abordagem (a definir).
4. **Responsividade** — O Instagram clone tem suporte web; o TikTok não. Definir escopo do instaTok.
5. **video_compress** — Pode ter problemas de compatibilidade com versões novas do Flutter. Verificar alternativas na hora da implementação.
