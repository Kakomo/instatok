# 🌺 CLAUDE.md — Memória do Projeto
> Este arquivo é lido automaticamente pelo Claude Code a cada sessão.
> Ele contém tudo que a IA precisa saber para trabalhar neste projeto.
> Última atualização: Fevereiro 2026

---

## ⚡ REGRA OBRIGATÓRIA — PLANO DE PASSOS

**TODA tarefa de código DEVE começar com um plano.**

Antes de escrever qualquer linha de código, o Claude DEVE:

1. Criar ou atualizar o arquivo `passos-objetivo.md` na raiz do projeto
2. Dividir a tarefa em passos pequenos e concretos
3. Marcar cada passo como `[ ] pendente` ou `[x] concluído`
4. Atualizar o arquivo a cada passo concluído
5. NUNCA pular para o próximo passo sem marcar o anterior

### Formato obrigatório do arquivo `PASSOS.md`

```markdown
# Plano: [nome da tarefa]
> Iniciado em: [data]
> Versão: [v0.x]

## ✅ Passos Concluídos
- [x] Passo 1 — descrição do que foi feito

## 🔲 Passos Pendentes
- [ ] Passo 2 — descrição do que falta fazer
- [ ] Passo 3 — ...

## 📝 Contexto (para retomar se sessão cair)
[Descrever o estado atual do código em 2-3 frases]
```

**Por quê isso é obrigatório:** Se a sessão cair ou acabar a energia,
o arquivo `PASSOS.md` é o único ponto de retomada confiável.
Sem ele, o contexto se perde.

---

## 🧠 O QUE É ESTE PROJETO

**instaTok** — Aplicativo mobile (Android/iOS) que replica as experiências do Instagram e do TikTok em um único app.
O usuário pode alternar entre os dois layouts com um único botão.

- **Modo Instagram:** feed de cards verticais com imagens e vídeos, grid de perfil
- **Modo TikTok:** feed vertical em tela cheia com imagens e vídeos, overlay de ações
- **Conteúdo suportado:** imagens e vídeos nos dois modos
- **Backend:** nenhum — todos os dados são mockados (sem Firebase, sem API externa)
- **Plataforma:** Mobile apenas (Android e iOS)

---




## 📦 VERSÃO ATUAL

```
v0.1 — Provider | Estrutura base + dados mockados + app funcional completo
```

### Mapa de versões
- v0.1 → Provider: estrutura base + features completas (feed, perfil, busca, comentários)
- v0.2 → BLoC: refatoração apenas da camada state/
- v0.3 → Riverpod: refatoração apenas da camada state/
- v0.4 → GetX: refatoração apenas da camada state/
- v0.5 → MobX: refatoração apenas da camada state/

---

## 📄 GERENCIAMENTO.md — LEMBRETE OBRIGATÓRIO

Ao iniciar qualquer novo branch de gerenciamento de estado (v0.2, v0.3...):

1. **Atualizar o cabeçalho** do `GERENCIAMENTO.md` (branch, versão, pacote)
2. **Reescrever cada provider/cubit/notifier** com o nome, API e padrão de uso do novo SM
3. **Manter a seção "Fluxo de dados"** — ela é invariante entre versões
4. **Commitar** junto com o primeiro commit de código da nova versão

O arquivo serve como documentação viva e ponto de referência para quem abre o branch pela primeira vez.

---

## 🔄 O QUE MUDA NA v0.2 (BLoC)

> Leia antes de iniciar a refatoração BLoC.

### O que NÃO muda (intocável)
- `core/mock/` — dados mockados
- `core/theme/` — design system
- `core/state/layout_mode_provider.dart` — pode virar `LayoutModeCubit`, mas a lógica é a mesma
- Todos os arquivos em `domain/` — modelos Dart puros
- Todos os arquivos em `data/` — repositórios Dart puros
- Todos os arquivos de UI: `instagram/`, `tiktok/`, `shared/`
- `main.dart` — muda só o registro dos providers → `BlocProvider`

### O que MUDA (somente `state/`)

| v0.1 (Provider) | v0.2 (BLoC) |
|-----------------|-------------|
| `FeedProvider extends ChangeNotifier` | `FeedCubit extends Cubit<FeedState>` |
| `ProfileProvider extends ChangeNotifier` | `ProfileCubit extends Cubit<ProfileState>` |
| `SearchProvider extends ChangeNotifier` | `SearchCubit extends Cubit<SearchState>` |
| `CommentsProvider extends ChangeNotifier` | `CommentsCubit extends Cubit<CommentsState>` |
| `LayoutModeProvider extends ChangeNotifier` | `LayoutModeCubit extends Cubit<AppMode>` |
| `notifyListeners()` | `emit(novoState)` |
| `context.watch<XProvider>()` na UI | `context.watch<XCubit>().state` ou `BlocBuilder` |
| `context.read<XProvider>().metodo()` | `context.read<XCubit>().metodo()` |
| `MultiProvider` em main.dart | `MultiBlocProvider` em main.dart |

### Estrutura dos arquivos em `state/` na v0.2
```
features/feed/state/
├── feed_cubit.dart      # lógica (era feed_provider.dart)
└── feed_state.dart      # classe de estado imutável (novo)
```

### Pacotes necessários na v0.2
```yaml
flutter_bloc: ^8.1.6
equatable: ^2.0.7   # para comparação de states (opcional mas recomendado)
```
Remover: `provider: ^6.1.5`

### Padrão de State na v0.2
Usar classes de estado simples (não sealed) para v0.2 — sem estados Loading/Error excessivos, pois os dados são mock e nunca falham. Exemplo mínimo:
```dart
class FeedState {
  final List<PostModel> posts;
  const FeedState(this.posts);
}
```


---

## 🏗️ ARQUITETURA — OBJETIVO PRINCIPAL DO PROJETO

> ⚠️ LEIA ANTES DE QUALQUER DECISÃO TÉCNICA

**O objetivo central deste projeto é comparar gerenciamentos de estado.**
O app será construído e refatorado 5 vezes, cada vez com um SM diferente.
A arquitetura deve tornar essa troca o mais cirúrgica possível.

### Ordem de implementação (uma versão por vez)
| Branch/Versão | Gerenciamento de Estado |
|---------------|------------------------|
| v0.1 | **Provider** (primeira implementação) |
| v0.2 | **BLoC** (refatoração) |
| v0.3 | **Riverpod** (refatoração) |
| v0.4 | **GetX** (refatoração) |
| v0.5 | **MobX** (refatoração) |

### Regra de ouro da arquitetura
**A lógica de negócio e os dados NUNCA podem depender do gerenciamento de estado.**
Ao trocar de SM, apenas a pasta `state/` de cada feature deve mudar.
UI e dados permanecem intocados.

### Estrutura de pastas alvo (lib/)
```
lib/
├── core/
│   ├── theme/              # cores e tipografia por modo (Instagram/TikTok)
│   └── mock/               # dados mockados — NUNCA mudam entre versões
├── features/
│   ├── feed/
│   │   ├── domain/         # modelos e interfaces (Dart puro, sem SM)
│   │   ├── data/           # repositório mock (Dart puro, sem SM)
│   │   ├── state/          # ← ÚNICA PASTA QUE MUDA A CADA VERSÃO
│   │   ├── instagram/      # widgets do feed modo Instagram
│   │   └── tiktok/         # widgets do feed modo TikTok
│   ├── profile/            # mesma estrutura
│   ├── search/             # mesma estrutura
│   └── comments/           # mesma estrutura
├── shared/
│   └── widgets/            # widgets reutilizáveis nos dois modos
└── main.dart
```

---

## 🎨 DESIGN — REGRAS INEGOCIÁVEIS

- Nunca alterar cores, fontes ou espaçamentos ao corrigir lógica
- Modo Instagram: paleta clara, ícones lineares, espaçamento generoso
- Modo TikTok: fundo preto, ícones sólidos, layout em tela cheia
- A transição entre modos deve ser imediata (sem animação complexa na v0.1)
- Nenhum asset externo sem avisar e justificar

---

## 🐛 DIRETRIZES DE DEBUG

1. **Entenda antes de agir** — explique a causa antes de propor solução
2. **Uma coisa de cada vez** — resolva um bug por vez, sem refatorações extras
3. **Preserve o visual** — nunca altere cores, fontes ou espaçamentos ao corrigir lógica
4. **Mostre antes/depois** — trecho com erro e corrigido, com explicação
5. **Respeite a versão** — confirme versão do Flutter e pacotes antes de sugerir código
6. **Avise efeitos colaterais** — se a correção impacta outra tela, diga antes
7. **Nunca suponha dados reais** — nas versões 0.x, sempre usar dados mockados
8. **Atualize o PASSOS.md** — após cada correção, 
   registre o que foi feito

---




## 💬 PREFERÊNCIAS DE COMUNICAÇÃO

```
Idioma:      Português sempre
Respostas:   Diretas, sem enrolação
Opções:      Máximo 2 alternativas com prós/contras + recomendação
Incerteza:   Dizer "não sei" em vez de inventar
Ambiguidade: Perguntar antes de agir
```

### No código
```
- Mostrar só o trecho relevante, não o arquivo inteiro
- Comentários em português
- Nomes de variáveis/funções/classes em inglês (padrão Dart)
- Clareza acima de elegância
- Sempre indicar: arquivo + linha onde inserir o código
```

### No ritmo
```
- Uma entrega de cada vez
- Confirmar entendimento antes de tarefas grandes
- Avisar quando tarefa for complexa e sugerir etapas
- Sempre atualizar PASSOS.md ao final de cada resposta
```



*Leia este arquivo completo antes de qualquer tarefa neste projeto.*
*Se algo estiver desatualizado, avise para atualizar.*
*Nunca escreva código sem antes criar/atualizar o PASSOS.
md.*
