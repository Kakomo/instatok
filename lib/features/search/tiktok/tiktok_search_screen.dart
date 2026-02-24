import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../feed/domain/post_model.dart';
import '../../profile/domain/user_model.dart';
import '../state/search_notifier.dart';
import '../state/search_state.dart';

class TikTokSearchScreen extends ConsumerStatefulWidget {
  const TikTokSearchScreen({super.key});

  @override
  ConsumerState<TikTokSearchScreen> createState() => _TikTokSearchScreenState();
}

class _TikTokSearchScreenState extends ConsumerState<TikTokSearchScreen> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(searchProvider);

    return Scaffold(
      backgroundColor: TikTokColors.background,
      appBar: AppBar(
        backgroundColor: TikTokColors.background,
        titleSpacing: 12,
        title: _TikTokSearchField(
          controller: _controller,
          onChanged: (q) => ref.read(searchProvider.notifier).search(q),
          onClear: () {
            _controller.clear();
            ref.read(searchProvider.notifier).clear();
          },
        ),
      ),
      body: state.hasQuery
          ? _TikTokSearchResults(
              postResults: state.postResults,
              userResults: state.userResults,
            )
          : _TikTokExplore(posts: state.explore),
    );
  }
}

// ---------------------------------------------------------------------------
// Campo de busca TikTok
// ---------------------------------------------------------------------------

class _TikTokSearchField extends StatelessWidget {
  const _TikTokSearchField({
    required this.controller,
    required this.onChanged,
    required this.onClear,
  });

  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 38,
      decoration: BoxDecoration(
        color: TikTokColors.surface,
        borderRadius: BorderRadius.circular(4),
      ),
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        style: TikTokTypography.caption,
        decoration: InputDecoration(
          hintText: 'Pesquisar',
          hintStyle: const TextStyle(color: TikTokColors.textSecondary),
          prefixIcon: const Icon(Icons.search,
              color: TikTokColors.textSecondary, size: 20),
          suffixIcon: controller.text.isNotEmpty
              ? GestureDetector(
                  onTap: onClear,
                  child: const Icon(Icons.close,
                      color: TikTokColors.textSecondary, size: 18),
                )
              : null,
          border: InputBorder.none,
          isDense: true,
          contentPadding:
              const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Explore TikTok — lista de trending com thumbnail
// ---------------------------------------------------------------------------

class _TikTokExplore extends StatelessWidget {
  const _TikTokExplore({required this.posts});

  final List<PostModel> posts;

  @override
  Widget build(BuildContext context) {
    if (posts.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
          child: Text(
            'Em alta',
            style: TikTokTypography.username.copyWith(fontSize: 16),
          ),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: posts.length,
            itemBuilder: (_, index) {
              final post = posts[index];
              return _TrendingTile(post: post, rank: index + 1);
            },
          ),
        ),
      ],
    );
  }
}

class _TrendingTile extends StatelessWidget {
  const _TrendingTile({required this.post, required this.rank});

  final PostModel post;
  final int rank;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Row(
        children: [
          // Ranking
          SizedBox(
            width: 28,
            child: Text(
              '$rank',
              style: TextStyle(
                color: rank <= 3
                    ? TikTokColors.primary
                    : TikTokColors.textSecondary,
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(width: 10),
          // Thumbnail — vídeos não têm thumbnail, exibe fundo com ícone de play
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: post.mediaType == MediaType.video
                ? const SizedBox(
                    width: 72,
                    height: 72,
                    child: ColoredBox(
                      color: TikTokColors.surface,
                      child: Center(
                        child: Icon(Icons.play_circle_outline,
                            color: TikTokColors.textSecondary, size: 28),
                      ),
                    ),
                  )
                : CachedNetworkImage(
                    imageUrl: post.mediaUrl,
                    width: 72,
                    height: 72,
                    fit: BoxFit.cover,
                    placeholder: (_, __) =>
                        const ColoredBox(color: TikTokColors.surface),
                    errorWidget: (_, __, ___) => const SizedBox(
                      width: 72,
                      height: 72,
                      child: ColoredBox(
                        color: TikTokColors.surface,
                        child: Icon(Icons.broken_image,
                            color: TikTokColors.textSecondary),
                      ),
                    ),
                  ),
          ),
          const SizedBox(width: 12),
          // Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '#${post.username}',
                  style: TikTokTypography.username,
                ),
                const SizedBox(height: 4),
                Text(
                  post.caption,
                  style: TikTokTypography.secondary,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  '${_formatCount(post.likes)} curtidas',
                  style: const TextStyle(
                      color: TikTokColors.textSecondary, fontSize: 11),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _formatCount(int count) {
    if (count >= 1000000) return '${(count / 1000000).toStringAsFixed(1)}M';
    if (count >= 1000) return '${(count / 1000).toStringAsFixed(1)}K';
    return '$count';
  }
}

// ---------------------------------------------------------------------------
// Resultados de busca TikTok
// ---------------------------------------------------------------------------

class _TikTokSearchResults extends StatelessWidget {
  const _TikTokSearchResults({
    required this.postResults,
    required this.userResults,
  });

  final List<PostModel> postResults;
  final List<UserModel> userResults;

  @override
  Widget build(BuildContext context) {
    final hasResults = userResults.isNotEmpty || postResults.isNotEmpty;

    if (!hasResults) {
      return const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.search_off, size: 48, color: TikTokColors.textSecondary),
            SizedBox(height: 8),
            Text(
              'Nenhum resultado encontrado.',
              style: TextStyle(color: TikTokColors.textSecondary),
            ),
          ],
        ),
      );
    }

    return ListView(
      children: [
        // Usuários
        if (userResults.isNotEmpty) ...[
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 6),
            child: Text('Contas',
                style: TikTokTypography.username.copyWith(fontSize: 15)),
          ),
          ...userResults.map((u) => _TikTokUserTile(user: u)),
          const Divider(color: TikTokColors.border, height: 1),
        ],
        // Posts
        if (postResults.isNotEmpty) ...[
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 6),
            child: Text('Vídeos',
                style: TikTokTypography.username.copyWith(fontSize: 15)),
          ),
          GridView.builder(
            padding: const EdgeInsets.all(1),
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 1,
              mainAxisSpacing: 1,
              childAspectRatio: 0.7,
            ),
            itemCount: postResults.length,
            itemBuilder: (_, index) {
              final post = postResults[index];
              return Stack(
                fit: StackFit.expand,
                children: [
                  CachedNetworkImage(
                    imageUrl: post.mediaUrl,
                    fit: BoxFit.cover,
                    placeholder: (_, __) =>
                        const ColoredBox(color: TikTokColors.surface),
                  ),
                  Positioned(
                    left: 6,
                    bottom: 6,
                    child: Row(
                      children: [
                        const Icon(Icons.play_arrow,
                            color: Colors.white, size: 14),
                        const SizedBox(width: 2),
                        Text(
                          _formatCount(post.likes),
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ],
    );
  }

  String _formatCount(int count) {
    if (count >= 1000) return '${(count / 1000).toStringAsFixed(1)}K';
    return '$count';
  }
}

class _TikTokUserTile extends StatelessWidget {
  const _TikTokUserTile({required this.user});

  final UserModel user;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      leading: CircleAvatar(
        radius: 24,
        backgroundImage: CachedNetworkImageProvider(user.avatarUrl),
        backgroundColor: TikTokColors.surface,
      ),
      title: Text('@${user.username}', style: TikTokTypography.username),
      subtitle: Text(user.name, style: TikTokTypography.secondary),
    );
  }
}
