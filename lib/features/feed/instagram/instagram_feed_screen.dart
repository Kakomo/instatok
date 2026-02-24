import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';

import '../../../core/theme/app_colors.dart';
import '../state/feed_store.dart';
import 'widgets/instagram_post_card.dart';

class InstagramFeedScreen extends StatelessWidget {
  const InstagramFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
      body: Observer(
        builder: (_) {
          if (feedStore.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (feedStore.posts.isEmpty) {
            return const Center(
              child: Text(
                'Nenhum post no feed.',
                style: TextStyle(color: InstagramColors.textSecondary),
              ),
            );
          }
          return ListView.builder(
            itemCount: feedStore.posts.length,
            itemBuilder: (_, index) =>
                InstagramPostCard(post: feedStore.posts[index]),
          );
        },
      ),
    );
  }
}
