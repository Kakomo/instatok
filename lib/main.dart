import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/state/layout_mode_provider.dart';
import 'core/theme/app_theme.dart';

import 'features/feed/data/feed_repository.dart';
import 'features/feed/state/feed_provider.dart';

import 'features/profile/data/profile_repository.dart';
import 'features/profile/state/profile_provider.dart';

import 'features/search/data/search_repository.dart';
import 'features/search/state/search_provider.dart';

import 'features/comments/data/comments_repository.dart';
import 'features/comments/state/comments_provider.dart';

import 'shared/widgets/app_shell.dart';

void main() {
  runApp(const InstatokApp());
}

class InstatokApp extends StatelessWidget {
  const InstatokApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        // Controle do modo (Instagram/TikTok)
        ChangeNotifierProvider(create: (_) => LayoutModeProvider()),

        // Feed
        ChangeNotifierProvider(
          create: (_) => FeedProvider(FeedRepository()),
        ),

        // Perfil
        ChangeNotifierProvider(
          create: (_) => ProfileProvider(ProfileRepository()),
        ),

        // Busca
        ChangeNotifierProvider(
          create: (_) => SearchProvider(SearchRepository()),
        ),

        // Comentários
        ChangeNotifierProvider(
          create: (_) => CommentsProvider(CommentsRepository()),
        ),
      ],
      child: const _AppRoot(),
    );
  }
}

class _AppRoot extends StatelessWidget {
  const _AppRoot();

  @override
  Widget build(BuildContext context) {
    final isInstagram =
        context.select<LayoutModeProvider, bool>((p) => p.isInstagram);

    return MaterialApp(
      title: 'instaTok',
      debugShowCheckedModeBanner: false,
      theme: isInstagram ? AppTheme.instagram : AppTheme.tiktok,
      home: const AppShell(),
    );
  }
}
