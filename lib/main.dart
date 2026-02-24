import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';

import 'core/state/layout_mode_store.dart';
import 'core/theme/app_theme.dart';
import 'shared/widgets/app_shell.dart';

void main() {
  runApp(const InstatokApp());
}

class InstatokApp extends StatelessWidget {
  const InstatokApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Observer reage à troca de modo e atualiza o tema globalmente
    return Observer(
      builder: (_) {
        final isInstagram = layoutModeStore.isInstagram;
        return MaterialApp(
          title: 'instaTok',
          debugShowCheckedModeBanner: false,
          theme: isInstagram ? AppTheme.instagram : AppTheme.tiktok,
          home: const AppShell(),
        );
      },
    );
  }
}
