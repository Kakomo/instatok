import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/state/layout_mode_cubit.dart';
import 'core/theme/app_theme.dart';

import 'features/feed/data/feed_repository.dart';
import 'features/feed/state/feed_cubit.dart';

import 'features/profile/data/profile_repository.dart';
import 'features/profile/state/profile_cubit.dart';

import 'features/search/data/search_repository.dart';
import 'features/search/state/search_cubit.dart';

import 'features/comments/data/comments_repository.dart';
import 'features/comments/state/comments_cubit.dart';

import 'shared/widgets/app_shell.dart';

void main() {
  runApp(const InstatokApp());
}

class InstatokApp extends StatelessWidget {
  const InstatokApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        // Controle do modo (Instagram/TikTok)
        BlocProvider(create: (_) => LayoutModeCubit()),

        // Feed
        BlocProvider(create: (_) => FeedCubit(FeedRepository())),

        // Perfil
        BlocProvider(create: (_) => ProfileCubit(ProfileRepository())),

        // Busca
        BlocProvider(create: (_) => SearchCubit(SearchRepository())),

        // Comentários
        BlocProvider(create: (_) => CommentsCubit(CommentsRepository())),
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
        context.select<LayoutModeCubit, bool>((c) => c.isInstagram);

    return MaterialApp(
      title: 'instaTok',
      debugShowCheckedModeBanner: false,
      theme: isInstagram ? AppTheme.instagram : AppTheme.tiktok,
      home: const AppShell(),
    );
  }
}
