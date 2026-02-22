import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/theme/app_colors.dart';
import '../state/feed_provider.dart';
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
      body: Consumer<FeedProvider>(
        builder: (_, feedProvider, __) {
          final posts = feedProvider.posts;

          if (feedProvider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (posts.isEmpty) {
            return const Center(
              child: Text(
                'Nenhum post no feed.',
                style: TextStyle(color: InstagramColors.textSecondary),
              ),
            );
          }

          return ListView.builder(
            itemCount: posts.length,
            itemBuilder: (_, index) => InstagramPostCard(post: posts[index]),
          );
        },
      ),
    );
  }
}
