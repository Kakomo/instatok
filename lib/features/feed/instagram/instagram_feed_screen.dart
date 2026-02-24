import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/theme/app_colors.dart';
import '../state/feed_controller.dart';
import 'widgets/instagram_post_card.dart';

class InstagramFeedScreen extends StatelessWidget {
  const InstagramFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<FeedController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'instaTok',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: InstagramColors.textPrimary,
          ),
        ),
        actions: const [
          Icon(Icons.favorite_border, size: 24),
          SizedBox(width: 16),
          Icon(Icons.send_outlined, size: 24),
          SizedBox(width: 12),
        ],
      ),
      body: Obx(() {
        if (c.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        if (c.posts.isEmpty) {
          return const Center(
            child: Text(
              'Nenhum post no feed.',
              style: TextStyle(color: InstagramColors.textSecondary),
            ),
          );
        }
        return ListView.builder(
          itemCount: c.posts.length,
          itemBuilder: (_, index) => InstagramPostCard(post: c.posts[index]),
        );
      }),
    );
  }
}
