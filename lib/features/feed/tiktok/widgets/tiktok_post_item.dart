import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../comments/state/comments_cubit.dart';
import '../../../comments/state/comments_state.dart';
import '../../domain/post_model.dart';
import '../../state/feed_cubit.dart';
import '../../state/feed_state.dart';
import 'tiktok_video_player.dart';

class TikTokPostItem extends StatelessWidget {
  const TikTokPostItem({
    super.key,
    required this.post,
    required this.isActive,
  });

  final PostModel post;
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        // Mídia (fundo)
        _Media(post: post, isActive: isActive),

        // Gradiente inferior para legibilidade
        const _BottomGradient(),

        // Overlay lateral direita — ações
        Positioned(
          right: 10,
          bottom: 80,
          child: _SideActions(post: post),
        ),

        // Overlay inferior — username + legenda
        Positioned(
          left: 16,
          right: 80,
          bottom: 20,
          child: _BottomInfo(post: post),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Mídia
// ---------------------------------------------------------------------------

class _Media extends StatelessWidget {
  const _Media({required this.post, required this.isActive});

  final PostModel post;
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    if (post.mediaType == MediaType.video) {
      return TikTokVideoPlayer(url: post.mediaUrl, isActive: isActive);
    }

    // Imagem fullscreen
    return CachedNetworkImage(
      imageUrl: post.mediaUrl,
      fit: BoxFit.cover,
      placeholder: (_, __) => const ColoredBox(color: Colors.black),
      errorWidget: (_, __, ___) => const ColoredBox(
        color: Colors.black,
        child: Icon(Icons.broken_image, color: Colors.white54, size: 48),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Gradiente escuro na parte inferior
// ---------------------------------------------------------------------------

class _BottomGradient extends StatelessWidget {
  const _BottomGradient();

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        height: 280,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.transparent, Colors.black87],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Ações laterais (direita) — avatar, curtir, comentar, compartilhar
// ---------------------------------------------------------------------------

class _SideActions extends StatelessWidget {
  const _SideActions({required this.post});

  final PostModel post;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Avatar com botão "+"
        Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.bottomCenter,
          children: [
            CircleAvatar(
              radius: 24,
              backgroundImage: CachedNetworkImageProvider(post.userAvatarUrl),
              backgroundColor: TikTokColors.surface,
            ),
            Positioned(
              bottom: -8,
              child: Container(
                width: 20,
                height: 20,
                decoration: const BoxDecoration(
                  color: TikTokColors.primary,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.add, color: Colors.white, size: 14),
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),

        // Curtir
        BlocBuilder<FeedCubit, FeedState>(
          builder: (context, feedState) {
            final current = feedState.posts.firstWhere(
              (p) => p.id == post.id,
              orElse: () => post,
            );
            return _ActionButton(
              icon: current.isLiked ? Icons.favorite : Icons.favorite_border,
              label: _formatCount(current.likes),
              color: current.isLiked ? TikTokColors.primary : Colors.white,
              onTap: () => context.read<FeedCubit>().toggleLike(post.id),
            );
          },
        ),
        const SizedBox(height: 16),

        // Comentar
        _ActionButton(
          icon: Icons.chat_bubble_outlined,
          label: _formatCount(post.comments.length),
          color: Colors.white,
          onTap: () => _openComments(context),
        ),
        const SizedBox(height: 16),

        // Compartilhar
        _ActionButton(
          icon: Icons.reply_outlined,
          label: 'Compartilhar',
          color: Colors.white,
          onTap: () {},
        ),
      ],
    );
  }

  void _openComments(BuildContext context) {
    context.read<CommentsCubit>().loadPost(post);
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: TikTokColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
      ),
      builder: (_) => BlocProvider.value(
        value: context.read<CommentsCubit>(),
        child: const _TikTokCommentsSheet(),
      ),
    );
  }

  String _formatCount(int count) {
    if (count >= 1000000) return '${(count / 1000000).toStringAsFixed(1)}M';
    if (count >= 1000) return '${(count / 1000).toStringAsFixed(1)}K';
    return '$count';
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Icon(icon, color: color, size: 32),
          const SizedBox(height: 4),
          Text(label, style: TikTokTypography.actionCount),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Info inferior (esquerda) — username + legenda
// ---------------------------------------------------------------------------

class _BottomInfo extends StatelessWidget {
  const _BottomInfo({required this.post});

  final PostModel post;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('@${post.username}', style: TikTokTypography.username),
        const SizedBox(height: 6),
        Text(
          post.caption,
          style: TikTokTypography.caption,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 8),
        // Música mock
        Row(
          children: const [
            Icon(Icons.music_note, color: Colors.white, size: 14),
            SizedBox(width: 4),
            Text(
              'som original — instaTok',
              style: TextStyle(color: Colors.white, fontSize: 12),
            ),
          ],
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Bottom sheet de comentários — estilo TikTok
// ---------------------------------------------------------------------------

class _TikTokCommentsSheet extends StatefulWidget {
  const _TikTokCommentsSheet();

  @override
  State<_TikTokCommentsSheet> createState() => _TikTokCommentsSheetState();
}

class _TikTokCommentsSheetState extends State<_TikTokCommentsSheet> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<CommentsCubit>().state;

    return DraggableScrollableSheet(
      initialChildSize: 0.6,
      minChildSize: 0.4,
      maxChildSize: 0.92,
      expand: false,
      builder: (_, scrollController) => Column(
        children: [
          // Handle
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Center(
              child: Container(
                width: 36,
                height: 4,
                decoration: BoxDecoration(
                  color: TikTokColors.border,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
          ),
          Text(
            '${state.comments.length} comentários',
            style: TikTokTypography.username,
          ),
          const SizedBox(height: 8),
          const Divider(height: 1, color: TikTokColors.border),
          Expanded(
            child: state.comments.isEmpty
                ? const Center(
                    child: Text(
                      'Nenhum comentário ainda.',
                      style: TextStyle(color: TikTokColors.textSecondary),
                    ),
                  )
                : ListView.builder(
                    controller: scrollController,
                    itemCount: state.comments.length,
                    itemBuilder: (_, i) {
                      final c = state.comments[i];
                      return Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 10),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CircleAvatar(
                              radius: 16,
                              backgroundColor: TikTokColors.surface,
                              child: Text(
                                c.username[0].toUpperCase(),
                                style: const TextStyle(color: Colors.white),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(c.username,
                                      style: TikTokTypography.username),
                                  const SizedBox(height: 2),
                                  Text(c.text,
                                      style: TikTokTypography.caption),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
          const Divider(height: 1, color: TikTokColors.border),
          // Input
          Padding(
            padding: EdgeInsets.only(
              left: 12,
              right: 12,
              top: 8,
              bottom: MediaQuery.of(context).viewInsets.bottom + 8,
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    style: TikTokTypography.caption,
                    decoration: InputDecoration(
                      hintText: 'Adicione um comentário...',
                      hintStyle: const TextStyle(
                          color: TikTokColors.textSecondary),
                      filled: true,
                      fillColor: TikTokColors.border,
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 8),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () {
                    final text = _controller.text.trim();
                    if (text.isEmpty) return;
                    final updated = context.read<CommentsCubit>().addComment(
                      userId: 'u1',
                      username: 'ana.lima',
                      text: text,
                    );
                    if (updated != null) {
                      context.read<FeedCubit>().updatePost(updated);
                    }
                    _controller.clear();
                  },
                  icon: const Icon(Icons.send, color: TikTokColors.primary),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
