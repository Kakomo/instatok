import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'core/state/layout_mode_controller.dart';
import 'core/theme/app_theme.dart';

import 'features/feed/data/feed_repository.dart';
import 'features/feed/state/feed_controller.dart';

import 'features/profile/data/profile_repository.dart';
import 'features/profile/state/profile_controller.dart';

import 'features/search/data/search_repository.dart';
import 'features/search/state/search_controller.dart';

import 'features/comments/data/comments_repository.dart';
import 'features/comments/state/comments_controller.dart';

import 'shared/widgets/app_shell.dart';

void main() {
  // Registrar controllers antes de runApp
  Get.put(LayoutModeController());
  Get.put(FeedController(FeedRepository()));
  Get.put(ProfileController(ProfileRepository()));
  Get.put(AppSearchController(SearchRepository()));
  Get.put(CommentsController(CommentsRepository()));

  runApp(const InstatokApp());
}

class InstatokApp extends StatelessWidget {
  const InstatokApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Obx reage à troca de modo e atualiza o tema globalmente
    return Obx(() {
      final isInstagram = Get.find<LayoutModeController>().isInstagram;
      return GetMaterialApp(
        title: 'instaTok',
        debugShowCheckedModeBanner: false,
        theme: isInstagram ? AppTheme.instagram : AppTheme.tiktok,
        home: const AppShell(),
      );
    });
  }
}
