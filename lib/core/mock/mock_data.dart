
import '../../features/feed/domain/post_model.dart';
import '../../features/profile/domain/user_model.dart';

/// Dados mockados — não mudam entre versões do SM
/// Referências: política/comunismo, anime/mangá, jogos, literatura, cultura brasileira
class MockData {
  MockData._();

  // ---------------------------------------------------------------------------
  // Usuários (11 usuários — 3 posts cada)
  // ---------------------------------------------------------------------------

  static final List<UserModel> users = [
    // 1. Karl Marx
    const UserModel(
      id: 'u1',
      name: 'Karl Marx',
      username: 'karl.marx',
      avatarUrl: 'https://picsum.photos/seed/marxkarl/200/200',
      bio: 'Filósofo, economista e revolucionário ✊ | Autor de O Capital e o Manifesto Comunista | Trier, Prússia',
      followers: 2400000,
      following: 3,
    ),
    // 2. Angela Davis
    const UserModel(
      id: 'u2',
      name: 'Angela Davis',
      username: 'angela.davis',
      avatarUrl: 'https://picsum.photos/seed/angeladavis/200/200',
      bio: 'Ativista, escritora e filósofa ✊🖤 | Abolicionista | "São as Prisões Obsoletas?" | Birmingham, EUA',
      followers: 1800000,
      following: 210,
    ),
    // 3. Paulo Freire
    const UserModel(
      id: 'u3',
      name: 'Paulo Freire',
      username: 'paulo.freire',
      avatarUrl: 'https://picsum.photos/seed/paulofreire/200/200',
      bio: 'Educador e filósofo 📚 | Autor da Pedagogia do Oprimido | Recife, Brasil',
      followers: 950000,
      following: 87,
    ),
    // 4. Bell Hooks
    const UserModel(
      id: 'u4',
      name: 'Bell Hooks',
      username: 'bell.hooks',
      avatarUrl: 'https://picsum.photos/seed/bellhooks/200/200',
      bio: 'Escritora, feminista e ativista 📖💜 | "O feminismo é para todo mundo" | Kentucky, EUA',
      followers: 1200000,
      following: 156,
    ),
    // 5. Lélia Gonzalez
    const UserModel(
      id: 'u5',
      name: 'Lélia Gonzalez',
      username: 'lelia.gonzalez',
      avatarUrl: 'https://picsum.photos/seed/leliagonzalez/200/200',
      bio: 'Antropóloga e ativista afro-brasileira 🖤 | Criadora da Amefricanidade | Rio de Janeiro, Brasil',
      followers: 430000,
      following: 98,
    ),
    // 6. Marielle Franco
    const UserModel(
      id: 'u6',
      name: 'Marielle Franco',
      username: 'marielle.franco',
      avatarUrl: 'https://picsum.photos/seed/mariellefco/200/200',
      bio: 'Vereadora, socióloga e ativista 🌹 | Mulher negra da favela | Rio de Janeiro | #MariellePresente',
      followers: 2100000,
      following: 312,
    ),
    // 7. Carolina Maria de Jesus
    const UserModel(
      id: 'u7',
      name: 'Carolina Maria de Jesus',
      username: 'carolina.jesus',
      avatarUrl: 'https://picsum.photos/seed/carolinajesus/200/200',
      bio: 'Escritora e catadora de papel ✍️ | Autora de "Quarto de Despejo" | Sacramento, MG',
      followers: 380000,
      following: 45,
    ),
    // 8. Monkey D. Luffy — One Piece
    const UserModel(
      id: 'u8',
      name: 'Monkey D. Luffy',
      username: 'mugiwara.luffy',
      avatarUrl: 'https://picsum.photos/seed/luffymugiwara/200/200',
      bio: 'Futuro Rei dos Piratas 🏴‍☠️🍖 | Gear 5 desbloqueado! | Tripulação do Chapéu de Palha',
      followers: 8900000,
      following: 9,
    ),
    // 9. Avatar Aang — Avatar: A Lenda de Aang
    const UserModel(
      id: 'u9',
      name: 'Aang',
      username: 'avatar.aang',
      avatarUrl: 'https://picsum.photos/seed/avataaraang/200/200',
      bio: 'O Avatar 🌪️🔥💧🌍 | Último Mestre do Ar | Mensageiro da paz entre as nações',
      followers: 5600000,
      following: 4,
    ),
    // 10. Jiraiya — Naruto
    const UserModel(
      id: 'u10',
      name: 'Jiraiya',
      username: 'jiraiya.sensei',
      avatarUrl: 'https://picsum.photos/seed/jiraiyasage/200/200',
      bio: 'Sannin Lendário 🐸📖 | Modo Sábio | Escritor de romances | Sensei do Naruto | Konoha',
      followers: 3200000,
      following: 2,
    ),
    // 11. All Might — My Hero Academia
    const UserModel(
      id: 'u11',
      name: 'All Might',
      username: 'all.might',
      avatarUrl: 'https://picsum.photos/seed/allmighthero/200/200',
      bio: 'Símbolo da Paz 💪☀️ | "Eu vim!" | Usuário do One For All | UA High School | PLUS ULTRA!',
      followers: 9800000,
      following: 1,
    ),
  ];

  // ---------------------------------------------------------------------------
  // Posts (33 posts — 3 por usuário)
  // ---------------------------------------------------------------------------

  static final List<PostModel> posts = [
    // ── Karl Marx ─────────────────────────────────────────────────────────────
    PostModel(
      id: 'p1',
      userId: 'u1',
      username: 'karl.marx',
      userAvatarUrl: 'https://picsum.photos/seed/marxkarl/200/200',
      mediaType: MediaType.image,
      mediaUrl: 'https://picsum.photos/seed/manifesto1848/600/600',
      caption:
          '"Um espectro ronda a Europa — o espectro do comunismo." 📕 O Manifesto Comunista completa mais um ano. A luta de classes é o motor da história. ✊ #ManifestoComunista #MarxEngels #Comunismo',
      likes: 142800,
      comments: _commentsFor('p1'),
      createdAt: DateTime(2026, 2, 21),
    ),
    PostModel(
      id: 'p2',
      userId: 'u1',
      username: 'karl.marx',
      userAvatarUrl: 'https://picsum.photos/seed/marxkarl/200/200',
      mediaType: MediaType.image,
      mediaUrl: 'https://picsum.photos/seed/daskapital/600/600',
      caption:
          'O capital não é uma coisa, é uma relação social. 📚 O trabalho alienado é a base da exploração capitalista. Leia O Capital e entenda o sistema. #OCapital #MaisValia #Marxismo',
      likes: 98400,
      comments: _commentsFor('p2'),
      createdAt: DateTime(2026, 2, 19),
    ),
    PostModel(
      id: 'p3',
      userId: 'u1',
      username: 'karl.marx',
      userAvatarUrl: 'https://picsum.photos/seed/marxkarl/200/200',
      mediaType: MediaType.video,
      mediaUrl: 'https://www.w3schools.com/html/mov_bbb.mp4',
      caption:
          'A história de toda sociedade até hoje é a história das lutas de classes. 🔴 Proletários de todos os países, uni-vos! A emancipação da classe trabalhadora é obra da própria classe. #LutaDeClasses #Proletariado',
      likes: 210500,
      comments: _commentsFor('p3'),
      createdAt: DateTime(2026, 2, 17),
    ),

    // ── Angela Davis ───────────────────────────────────────────────────────────
    PostModel(
      id: 'p4',
      userId: 'u2',
      username: 'angela.davis',
      userAvatarUrl: 'https://picsum.photos/seed/angeladavis/200/200',
      mediaType: MediaType.image,
      mediaUrl: 'https://picsum.photos/seed/abolition2026/600/600',
      caption:
          '"Alguém tem que fazer algo, e é muito trágico que tenha que ser nós." Abolicionismo não é utopia — é necessidade urgente. 🖤✊ #AbolicaoPrisional #AngelaDavis #JusticaRacial',
      likes: 87300,
      comments: _commentsFor('p4'),
      createdAt: DateTime(2026, 2, 21),
    ),
    PostModel(
      id: 'p5',
      userId: 'u2',
      username: 'angela.davis',
      userAvatarUrl: 'https://picsum.photos/seed/angeladavis/200/200',
      mediaType: MediaType.image,
      mediaUrl: 'https://picsum.photos/seed/davisblackpower/600/600',
      caption:
          '"O feminismo não é apenas para mulheres brancas." A liberdade das mulheres negras é a liberdade de todas. Raça, gênero e classe são inseparáveis. 🖤💜 #FeminismoNegro #MulheresNegras',
      likes: 134600,
      comments: _commentsFor('p5'),
      createdAt: DateTime(2026, 2, 18),
    ),
    PostModel(
      id: 'p6',
      userId: 'u2',
      username: 'angela.davis',
      userAvatarUrl: 'https://picsum.photos/seed/angeladavis/200/200',
      mediaType: MediaType.video,
      mediaUrl: 'https://www.w3schools.com/html/movie.mp4',
      caption:
          'As prisões não desaparecem problemas sociais — apenas os ocultam. 📖 "São as Prisões Obsoletas?" é uma pergunta que precisamos responder com ação coletiva. #PrisaoNao #Abolicionismo',
      likes: 193200,
      comments: _commentsFor('p6'),
      createdAt: DateTime(2026, 2, 15),
    ),

    // ── Paulo Freire ───────────────────────────────────────────────────────────
    PostModel(
      id: 'p7',
      userId: 'u3',
      username: 'paulo.freire',
      userAvatarUrl: 'https://picsum.photos/seed/paulofreire/200/200',
      mediaType: MediaType.image,
      mediaUrl: 'https://picsum.photos/seed/pedagogiaoprimido/600/600',
      caption:
          '"Ninguém educa ninguém, ninguém educa a si mesmo, os homens se educam entre si, mediatizados pelo mundo." 📚 Pedagogia do Oprimido — o livro mais citado nas ciências humanas. #PauloFreire #Educacao',
      likes: 56700,
      comments: _commentsFor('p7'),
      createdAt: DateTime(2026, 2, 20),
    ),
    PostModel(
      id: 'p8',
      userId: 'u3',
      username: 'paulo.freire',
      userAvatarUrl: 'https://picsum.photos/seed/paulofreire/200/200',
      mediaType: MediaType.image,
      mediaUrl: 'https://picsum.photos/seed/educacaobancaria/600/600',
      caption:
          'A educação bancária deposita conteúdo nos alunos como um banco deposita dinheiro. A educação libertadora transforma o mundo. 🌱 Qual educação queremos construir? #EducacaoLibertadora #Conscientizacao',
      likes: 43200,
      comments: _commentsFor('p8'),
      createdAt: DateTime(2026, 2, 17),
    ),
    PostModel(
      id: 'p9',
      userId: 'u3',
      username: 'paulo.freire',
      userAvatarUrl: 'https://picsum.photos/seed/paulofreire/200/200',
      mediaType: MediaType.video,
      mediaUrl: 'https://www.w3schools.com/html/mov_bbb.mp4',
      caption:
          '"A leitura do mundo precede a leitura da palavra." Antes de aprender letras, a criança já lê o mundo ao redor. 🌍📖 A alfabetização é um ato político. #LeituradeMundo #PedagogiaFreire',
      likes: 78900,
      comments: _commentsFor('p9'),
      createdAt: DateTime(2026, 2, 14),
    ),

    // ── Bell Hooks ────────────────────────────────────────────────────────────
    PostModel(
      id: 'p10',
      userId: 'u4',
      username: 'bell.hooks',
      userAvatarUrl: 'https://picsum.photos/seed/bellhooks/200/200',
      mediaType: MediaType.image,
      mediaUrl: 'https://picsum.photos/seed/allaboutlove/600/600',
      caption:
          '"O amor é uma ação, nunca simplesmente um sentimento." 💜 All About Love — nossa cultura carece de amor verdadeiro como prática ética e política. #BellHooks #AllAboutLove #Amor',
      likes: 92100,
      comments: _commentsFor('p10'),
      createdAt: DateTime(2026, 2, 22),
    ),
    PostModel(
      id: 'p11',
      userId: 'u4',
      username: 'bell.hooks',
      userAvatarUrl: 'https://picsum.photos/seed/bellhooks/200/200',
      mediaType: MediaType.image,
      mediaUrl: 'https://picsum.photos/seed/feminismhooks/600/600',
      caption:
          '"O feminismo é para todo mundo." Não é uma questão de gênero isolada — é uma questão de humanidade e justiça. 💜✊ Quando as mulheres são livres, todos somos mais livres. #FeminismoParaTodos #BellHooks',
      likes: 148300,
      comments: _commentsFor('p11'),
      createdAt: DateTime(2026, 2, 19),
    ),
    PostModel(
      id: 'p12',
      userId: 'u4',
      username: 'bell.hooks',
      userAvatarUrl: 'https://picsum.photos/seed/bellhooks/200/200',
      mediaType: MediaType.video,
      mediaUrl: 'https://www.w3schools.com/html/movie.mp4',
      caption:
          'Teaching to Transgress — a educação como prática da liberdade. A sala de aula pode ser um lugar de transformação radical quando professores e alunos aprendem juntos. 📚🔥 #TeachingToTransgress #Educacao',
      likes: 67800,
      comments: _commentsFor('p12'),
      createdAt: DateTime(2026, 2, 16),
    ),

    // ── Lélia Gonzalez ────────────────────────────────────────────────────────
    PostModel(
      id: 'p13',
      userId: 'u5',
      username: 'lelia.gonzalez',
      userAvatarUrl: 'https://picsum.photos/seed/leliagonzalez/200/200',
      mediaType: MediaType.image,
      mediaUrl: 'https://picsum.photos/seed/amefricanidade/600/600',
      caption:
          '"Amefricanidade" — a identidade que une as populações negras e indígenas das Américas. 🖤 Nossa diáspora nos une além das fronteiras coloniais impostas. #Amefricanidade #LeliaGonzalez #IdentidadeAfro',
      likes: 34500,
      comments: _commentsFor('p13'),
      createdAt: DateTime(2026, 2, 21),
    ),
    PostModel(
      id: 'p14',
      userId: 'u5',
      username: 'lelia.gonzalez',
      userAvatarUrl: 'https://picsum.photos/seed/leliagonzalez/200/200',
      mediaType: MediaType.image,
      mediaUrl: 'https://picsum.photos/seed/pretuguesa/600/600',
      caption:
          'A "pretuguesa" — nossa língua marcada pela influência africana e indígena. O português brasileiro é, na verdade, uma língua afro-indígena disfarçada. 🗣️🌍 #Pretuguesa #LinguagemAfro #Yoruba #Kimbundu',
      likes: 28900,
      comments: _commentsFor('p14'),
      createdAt: DateTime(2026, 2, 18),
    ),
    PostModel(
      id: 'p15',
      userId: 'u5',
      username: 'lelia.gonzalez',
      userAvatarUrl: 'https://picsum.photos/seed/leliagonzalez/200/200',
      mediaType: MediaType.video,
      mediaUrl: 'https://www.w3schools.com/html/mov_bbb.mp4',
      caption:
          'Racismo e sexismo estruturam a sociedade brasileira desde a colonização. A luta da mulher negra é dupla — contra o racismo e contra o machismo. 🖤✊ #MulherNegra #Racismo #LeliaGonzalez',
      likes: 52300,
      comments: _commentsFor('p15'),
      createdAt: DateTime(2026, 2, 15),
    ),

    // ── Marielle Franco ───────────────────────────────────────────────────────
    PostModel(
      id: 'p16',
      userId: 'u6',
      username: 'marielle.franco',
      userAvatarUrl: 'https://picsum.photos/seed/mariellefco/200/200',
      mediaType: MediaType.image,
      mediaUrl: 'https://picsum.photos/seed/mariellefavela/600/600',
      caption:
          'Mulher negra, favelada, mãe e vereadora. A representatividade muda mundos. 🌹🖤 "Minha existência como mulher negra e periférica já é uma resistência." #MariellePresente #RepresentatividadeNegra',
      likes: 312400,
      comments: _commentsFor('p16'),
      createdAt: DateTime(2026, 2, 20),
    ),
    PostModel(
      id: 'p17',
      userId: 'u6',
      username: 'marielle.franco',
      userAvatarUrl: 'https://picsum.photos/seed/mariellefco/200/200',
      mediaType: MediaType.image,
      mediaUrl: 'https://picsum.photos/seed/riodemarielle/600/600',
      caption:
          'A política precisa da nossa presença. Mulheres negras nos espaços de poder transformam as estruturas que nos excluem há séculos. 🌹 Rio de Janeiro merece representação real. #PoliticaNegra #MulheresNegras',
      likes: 287600,
      comments: _commentsFor('p17'),
      createdAt: DateTime(2026, 2, 17),
    ),
    PostModel(
      id: 'p18',
      userId: 'u6',
      username: 'marielle.franco',
      userAvatarUrl: 'https://picsum.photos/seed/mariellefco/200/200',
      mediaType: MediaType.video,
      mediaUrl: 'https://www.w3schools.com/html/movie.mp4',
      caption:
          'Cada mulher negra que assume um mandato transforma a estrutura do poder. 🌹✊ Quantas Marielles precisam existir? Nosso mandato é vivo — a luta continua! #MariellePresente #MulheresNegras',
      likes: 456800,
      comments: _commentsFor('p18'),
      createdAt: DateTime(2026, 2, 14),
    ),

    // ── Carolina Maria de Jesus ───────────────────────────────────────────────
    PostModel(
      id: 'p19',
      userId: 'u7',
      username: 'carolina.jesus',
      userAvatarUrl: 'https://picsum.photos/seed/carolinajesus/200/200',
      mediaType: MediaType.image,
      mediaUrl: 'https://picsum.photos/seed/quartodespejo/600/600',
      caption:
          '"Quarto de Despejo" — o Brasil que não quer ver. 📓 Escrevo nos papéis que coleto para contar a história que ninguém quer ouvir. A favela tem nome, tem voz. #QuartoDeDespejo #CarolinaDeJesus #LiteraturaBrasileira',
      likes: 67200,
      comments: _commentsFor('p19'),
      createdAt: DateTime(2026, 2, 22),
    ),
    PostModel(
      id: 'p20',
      userId: 'u7',
      username: 'carolina.jesus',
      userAvatarUrl: 'https://picsum.photos/seed/carolinajesus/200/200',
      mediaType: MediaType.image,
      mediaUrl: 'https://picsum.photos/seed/favela1950/600/600',
      caption:
          '"Hoje não tem o que comer. Comi papelão." ✍️ A fome não é natural — é política. A literatura pode ser o grito de quem a sociedade tenta calar. #EscritaNegra #Fome #Resistencia',
      likes: 89400,
      comments: _commentsFor('p20'),
      createdAt: DateTime(2026, 2, 19),
    ),
    PostModel(
      id: 'p21',
      userId: 'u7',
      username: 'carolina.jesus',
      userAvatarUrl: 'https://picsum.photos/seed/carolinajesus/200/200',
      mediaType: MediaType.video,
      mediaUrl: 'https://www.w3schools.com/html/mov_bbb.mp4',
      caption:
          'A caneta é minha arma, o papel é meu campo de batalha. ✍️🖤 Uma catadora de papel que sacudiu o Brasil com a força da sua escrita. Palavras da periferia que chegaram ao mundo inteiro. #EscritaNegra #LiteraturaAfro',
      likes: 112300,
      comments: _commentsFor('p21'),
      createdAt: DateTime(2026, 2, 16),
    ),

    // ── Monkey D. Luffy — One Piece ───────────────────────────────────────────
    PostModel(
      id: 'p22',
      userId: 'u8',
      username: 'mugiwara.luffy',
      userAvatarUrl: 'https://picsum.photos/seed/luffymugiwara/200/200',
      mediaType: MediaType.image,
      mediaUrl: 'https://picsum.photos/seed/onepieceship/600/600',
      caption:
          'Vou ser o Rei dos Piratas!!! 🏴‍☠️🍖 A Thousand Sunny nos espera. Zoro, Nami, Usopp, Sanji, Chopper, Robin, Franky, Brook, Jinbe — juntos somos imparáveis! Nakama > tudo! #OnePiece #StrawHatCrew',
      likes: 1240000,
      comments: _commentsFor('p22'),
      createdAt: DateTime(2026, 2, 21),
    ),
    PostModel(
      id: 'p23',
      userId: 'u8',
      username: 'mugiwara.luffy',
      userAvatarUrl: 'https://picsum.photos/seed/luffymugiwara/200/200',
      mediaType: MediaType.video,
      mediaUrl: 'https://www.w3schools.com/html/movie.mp4',
      caption:
          'GEAR FIVE!!! ☀️🔥 O Sol Nascente! Nika! A liberdade definitiva chegou! Não vou deixar meus nakama morrerem — nunca! 💪 #GearFive #SunGod #Nika #OnePiece',
      likes: 3890000,
      comments: _commentsFor('p23'),
      createdAt: DateTime(2026, 2, 18),
    ),
    PostModel(
      id: 'p24',
      userId: 'u8',
      username: 'mugiwara.luffy',
      userAvatarUrl: 'https://picsum.photos/seed/luffymugiwara/200/200',
      mediaType: MediaType.image,
      mediaUrl: 'https://picsum.photos/seed/luffygrandline/600/600',
      caption:
          'A Grand Line não é para os fracos de coração. 🏴‍☠️ Mas com meus nakama ao lado, nenhum mar é grande o suficiente para nos parar. Aventura é o que nos define! #GrandLine #OnePiece #Nakama',
      likes: 2100000,
      comments: _commentsFor('p24'),
      createdAt: DateTime(2026, 2, 15),
    ),

    // ── Avatar Aang — Avatar: A Lenda de Aang ────────────────────────────────
    PostModel(
      id: 'p25',
      userId: 'u9',
      username: 'avatar.aang',
      userAvatarUrl: 'https://picsum.photos/seed/avataaraang/200/200',
      mediaType: MediaType.image,
      mediaUrl: 'https://picsum.photos/seed/airbending/600/600',
      caption:
          'O estado Avatar é paz e equilíbrio entre os quatro elementos. 🌪️ A Nação do Fogo, Água, Terra e Ar devem viver em harmonia. Enquanto o Avatar existir, a esperança persiste. #AvatarAang #AirBending #Equilíbrio',
      likes: 892000,
      comments: _commentsFor('p25'),
      createdAt: DateTime(2026, 2, 22),
    ),
    PostModel(
      id: 'p26',
      userId: 'u9',
      username: 'avatar.aang',
      userAvatarUrl: 'https://picsum.photos/seed/avataaraang/200/200',
      mediaType: MediaType.image,
      mediaUrl: 'https://picsum.photos/seed/appaavatar/600/600',
      caption:
          'Appa, meu fiel companheiro yak voador! 🦬💨 Nenhuma aventura seria possível sem ele — e sem Katara, Sokka, Toph e Zuko. Giu também conta (às vezes). #Appa #AvatarALendaDeAang #TeamAvatar',
      likes: 1340000,
      comments: _commentsFor('p26'),
      createdAt: DateTime(2026, 2, 19),
    ),
    PostModel(
      id: 'p27',
      userId: 'u9',
      username: 'avatar.aang',
      userAvatarUrl: 'https://picsum.photos/seed/avataaraang/200/200',
      mediaType: MediaType.video,
      mediaUrl: 'https://www.w3schools.com/html/mov_bbb.mp4',
      caption:
          'Aprendi com as quatro nações que a verdadeira força vem da compaixão, não da dominação. 🌍🔥💧🌪️ A paz não é ausência de conflito — é presença de justiça. #AvatarState #PeaceNotWar #Equilíbrio',
      likes: 2670000,
      comments: _commentsFor('p27'),
      createdAt: DateTime(2026, 2, 16),
    ),

    // ── Jiraiya — Naruto ──────────────────────────────────────────────────────
    PostModel(
      id: 'p28',
      userId: 'u10',
      username: 'jiraiya.sensei',
      userAvatarUrl: 'https://picsum.photos/seed/jiraiyasage/200/200',
      mediaType: MediaType.image,
      mediaUrl: 'https://picsum.photos/seed/sagemode/600/600',
      caption:
          'Modo Sábio ativado! 🐸🍃 Monte Myōboku me ensinou que a força verdadeira vem do equilíbrio com a natureza. Senjutsu não é para qualquer um — exige paciência e humildade. #ModoSabio #SageMode #Jiraiya #Naruto',
      likes: 734000,
      comments: _commentsFor('p28'),
      createdAt: DateTime(2026, 2, 21),
    ),
    PostModel(
      id: 'p29',
      userId: 'u10',
      username: 'jiraiya.sensei',
      userAvatarUrl: 'https://picsum.photos/seed/jiraiyasage/200/200',
      mediaType: MediaType.image,
      mediaUrl: 'https://picsum.photos/seed/icharaicha/600/600',
      caption:
          'Novo volume de "Icha Icha Paradise" disponível! 📖😏 Minha obra-prima literária — Kakashi aprova, e isso já é recomendação suficiente. Arte é arte, independente do gênero. #IchaIcha #JiraiyaEscritor #Konoha',
      likes: 1820000,
      comments: _commentsFor('p29'),
      createdAt: DateTime(2026, 2, 18),
    ),
    PostModel(
      id: 'p30',
      userId: 'u10',
      username: 'jiraiya.sensei',
      userAvatarUrl: 'https://picsum.photos/seed/jiraiyasage/200/200',
      mediaType: MediaType.video,
      mediaUrl: 'https://www.w3schools.com/html/movie.mp4',
      caption:
          'Treinando o Naruto hoje. Esse garoto vai mudar o mundo ninja — eu acredito nisso mais do que qualquer coisa. 🍥🐸 "Nunca recue, nunca finja, nunca se arrependa" — o código do Sannin. #Naruto #Jiraiya',
      likes: 2930000,
      comments: _commentsFor('p30'),
      createdAt: DateTime(2026, 2, 15),
    ),

    // ── All Might — My Hero Academia ──────────────────────────────────────────
    PostModel(
      id: 'p31',
      userId: 'u11',
      username: 'all.might',
      userAvatarUrl: 'https://picsum.photos/seed/allmighthero/200/200',
      mediaType: MediaType.image,
      mediaUrl: 'https://picsum.photos/seed/allmightpunch/600/600',
      caption:
          'EU VIM!!! 💪☀️ O Símbolo da Paz está aqui! Nunca deixarei nenhum civil se machucar enquanto eu puder lutar. Um herói verdadeiro age antes de pensar. #AllMight #EuVim #SymbolOfPeace #MyHeroAcademia',
      likes: 4520000,
      comments: _commentsFor('p31'),
      createdAt: DateTime(2026, 2, 22),
    ),
    PostModel(
      id: 'p32',
      userId: 'u11',
      username: 'all.might',
      userAvatarUrl: 'https://picsum.photos/seed/allmighthero/200/200',
      mediaType: MediaType.image,
      mediaUrl: 'https://picsum.photos/seed/oneforall/600/600',
      caption:
          'One For All — o legado que carrego e passei para Midoriya. 💪🌟 Ele vai me superar. Eu sei disso. Vai além, meu garoto! Você será um herói maior do que eu jamais fui. #OneForAll #Midoriya #UAHighSchool',
      likes: 6780000,
      comments: _commentsFor('p32'),
      createdAt: DateTime(2026, 2, 19),
    ),
    PostModel(
      id: 'p33',
      userId: 'u11',
      username: 'all.might',
      userAvatarUrl: 'https://picsum.photos/seed/allmighthero/200/200',
      mediaType: MediaType.video,
      mediaUrl: 'https://www.w3schools.com/html/mov_bbb.mp4',
      caption:
          '"Vai além! PLUS ULTRA!" 🌟💪 Aos estudantes de UA: vocês são o futuro dos heróis. Nunca desistam dos seus sonhos, mesmo quando tudo parecer impossível. Um sorriso protege mais do que um soco. #PlusUltra #MHA',
      likes: 8930000,
      comments: _commentsFor('p33'),
      createdAt: DateTime(2026, 2, 16),
    ),
  ];

  // ---------------------------------------------------------------------------
  // Comentários por post
  // ---------------------------------------------------------------------------

  static List<CommentModel> _commentsFor(String postId) {
    final base = [
      CommentModel(
        id: '${postId}_c1',
        userId: 'u2',
        username: 'angela.davis',
        text: 'Que reflexão poderosa! ✊🖤',
        createdAt: DateTime(2026, 2, 20, 10, 30),
      ),
      CommentModel(
        id: '${postId}_c2',
        userId: 'u8',
        username: 'mugiwara.luffy',
        text: 'Incrível!!! Isso é muito legal!!! 🏴‍☠️🔥',
        createdAt: DateTime(2026, 2, 20, 11, 0),
      ),
      CommentModel(
        id: '${postId}_c3',
        userId: 'u9',
        username: 'avatar.aang',
        text: 'Equilíbrio e paz para todos 🌪️✨',
        createdAt: DateTime(2026, 2, 20, 12, 15),
      ),
    ];
    return base;
  }

  // ---------------------------------------------------------------------------
  // Helpers
  // ---------------------------------------------------------------------------

  /// Retorna usuário pelo id (null se não encontrar)
  static UserModel? userById(String id) {
    try {
      return users.firstWhere((u) => u.id == id);
    } catch (_) {
      return null;
    }
  }

  /// Retorna posts de um usuário específico
  static List<PostModel> postsByUser(String userId) {
    return posts.where((p) => p.userId == userId).toList();
  }

  /// Busca por username ou caption
  static List<PostModel> search(String query) {
    final q = query.toLowerCase();
    return posts
        .where((p) =>
            p.username.toLowerCase().contains(q) ||
            p.caption.toLowerCase().contains(q))
        .toList();
  }

  /// Usuário "logado" para esta sessão mock (Karl Marx)
  static UserModel get currentUser => users.first;
}
