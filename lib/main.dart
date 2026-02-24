import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/state/layout_mode_notifier.dart';
import 'core/theme/app_theme.dart';
import 'shared/widgets/app_shell.dart';

void main() {
  runApp(const ProviderScope(child: InstatokApp()));
}

class InstatokApp extends StatelessWidget {
  const InstatokApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const _AppRoot();
  }
}

class _AppRoot extends ConsumerWidget {
  const _AppRoot();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isInstagram = ref.watch(layoutModeProvider) == AppMode.instagram;

    return MaterialApp(
      title: 'instaTok',
      debugShowCheckedModeBanner: false,
      theme: isInstagram ? AppTheme.instagram : AppTheme.tiktok,
      home: const AppShell(),
    );
  }
}
