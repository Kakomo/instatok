import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_colors.dart';
import '../state/feed_notifier.dart';
import 'widgets/instagram_post_card.dart';

class InstagramFeedScreen extends ConsumerWidget {
  const InstagramFeedScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(feedProvider);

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
      body: state.isLoading
          ? const Center(child: CircularProgressIndicator())
          : state.posts.isEmpty
              ? const Center(
                  child: Text(
                    'Nenhum post no feed.',
                    style: TextStyle(color: InstagramColors.textSecondary),
                  ),
                )
              : ListView.builder(
                  itemCount: state.posts.length,
                  itemBuilder: (_, index) =>
                      InstagramPostCard(post: state.posts[index]),
                ),
    );
  }
}
