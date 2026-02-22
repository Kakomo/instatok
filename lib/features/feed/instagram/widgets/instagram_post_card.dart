import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../features/comments/state/comments_provider.dart';
import '../../domain/post_model.dart';
import '../../state/feed_provider.dart';
import 'instagram_video_player.dart';

class InstagramPostCard extends StatelessWidget {
  const InstagramPostCard({super.key, required this.post});

  final PostModel post;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _Header(post: post),
        _Media(post: post),
        _Actions(post: post),
        _LikesCaption(post: post),
        const Divider(height: 1, color: InstagramColors.border),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Header — avatar + username + botão "..."
// ---------------------------------------------------------------------------

class _Header extends StatelessWidget {
  const _Header({required this.post});

  final PostModel post;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Row(
        children: [
          // Avatar
          CircleAvatar(
            radius: 16,
            backgroundImage: CachedNetworkImageProvider(post.userAvatarUrl),
            backgroundColor: InstagramColors.border,
          ),
          const SizedBox(width: 10),
          // Username
          Expanded(
            child: Text(post.username, style: InstagramTypography.username),
          ),
          // Mais opções
          const Icon(Icons.more_horiz, size: 20, color: InstagramColors.iconDefault),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Mídia — imagem ou vídeo
// ---------------------------------------------------------------------------

class _Media extends StatelessWidget {
  const _Media({required this.post});

  final PostModel post;

  @override
  Widget build(BuildContext context) {
    if (post.mediaType == MediaType.video) {
      return InstagramVideoPlayer(url: post.mediaUrl);
    }

    return CachedNetworkImage(
      imageUrl: post.mediaUrl,
      fit: BoxFit.cover,
      width: double.infinity,
      placeholder: (_, __) => const AspectRatio(
        aspectRatio: 1,
        child: ColoredBox(color: Color(0xFFEFEFEF)),
      ),
      errorWidget: (_, __, ___) => const AspectRatio(
        aspectRatio: 1,
        child: ColoredBox(
          color: Color(0xFFEFEFEF),
          child: Icon(Icons.broken_image_outlined, color: InstagramColors.textSecondary),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Barra de ações — curtir, comentar, compartilhar, salvar
// ---------------------------------------------------------------------------

class _Actions extends StatelessWidget {
  const _Actions({required this.post});

  final PostModel post;

  @override
  Widget build(BuildContext context) {
    final feedProvider = context.read<FeedProvider>();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Row(
        children: [
          // Curtir
          GestureDetector(
            onTap: () => feedProvider.toggleLike(post.id),
            child: Icon(
              post.isLiked ? Icons.favorite : Icons.favorite_border,
              size: 26,
              color: post.isLiked ? InstagramColors.like : InstagramColors.iconDefault,
            ),
          ),
          const SizedBox(width: 16),
          // Comentar
          GestureDetector(
            onTap: () => _openComments(context),
            child: const Icon(
              Icons.chat_bubble_outline,
              size: 24,
              color: InstagramColors.iconDefault,
            ),
          ),
          const SizedBox(width: 16),
          // Compartilhar
          const Icon(
            Icons.send_outlined,
            size: 24,
            color: InstagramColors.iconDefault,
          ),
          const Spacer(),
          // Salvar
          const Icon(
            Icons.bookmark_border,
            size: 26,
            color: InstagramColors.iconDefault,
          ),
        ],
      ),
    );
  }

  void _openComments(BuildContext context) {
    context.read<CommentsProvider>().loadPost(post);
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
      ),
      builder: (_) => ChangeNotifierProvider.value(
        value: context.read<CommentsProvider>(),
        child: const _CommentsSheet(),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Curtidas + legenda + link de comentários + data
// ---------------------------------------------------------------------------

class _LikesCaption extends StatelessWidget {
  const _LikesCaption({required this.post});

  final PostModel post;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Curtidas
          Text(
            '${post.likes} curtidas',
            style: InstagramTypography.likes,
          ),
          const SizedBox(height: 4),
          // Legenda
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: '${post.username} ',
                  style: InstagramTypography.username,
                ),
                TextSpan(
                  text: post.caption,
                  style: InstagramTypography.caption,
                ),
              ],
            ),
          ),
          const SizedBox(height: 4),
          // Link comentários
          if (post.comments.isNotEmpty)
            Text(
              'Ver todos os ${post.comments.length} comentários',
              style: InstagramTypography.secondary,
            ),
          const SizedBox(height: 4),
          // Data relativa
          Text(
            _timeAgo(post.createdAt),
            style: InstagramTypography.secondary,
          ),
          const SizedBox(height: 12),
        ],
      ),
    );
  }

  String _timeAgo(DateTime date) {
    final diff = DateTime.now().difference(date);
    if (diff.inDays >= 1) return 'há ${diff.inDays} dia${diff.inDays > 1 ? 's' : ''}';
    if (diff.inHours >= 1) return 'há ${diff.inHours} hora${diff.inHours > 1 ? 's' : ''}';
    return 'agora mesmo';
  }
}

// ---------------------------------------------------------------------------
// Bottom sheet de comentários (inline, sem rota)
// ---------------------------------------------------------------------------

class _CommentsSheet extends StatefulWidget {
  const _CommentsSheet();

  @override
  State<_CommentsSheet> createState() => _CommentsSheetState();
}

class _CommentsSheetState extends State<_CommentsSheet> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CommentsProvider>();
    final comments = provider.comments;

    return DraggableScrollableSheet(
      initialChildSize: 0.6,
      minChildSize: 0.4,
      maxChildSize: 0.92,
      expand: false,
      builder: (_, scrollController) => Column(
        children: [
          // Handle
          const _SheetHandle(),
          const Divider(height: 1),
          // Lista de comentários
          Expanded(
            child: comments.isEmpty
                ? const Center(
                    child: Text(
                      'Nenhum comentário ainda.',
                      style: TextStyle(color: InstagramColors.textSecondary),
                    ),
                  )
                : ListView.builder(
                    controller: scrollController,
                    itemCount: comments.length,
                    itemBuilder: (_, i) => _CommentTile(comment: comments[i]),
                  ),
          ),
          const Divider(height: 1),
          // Campo de texto
          _CommentInput(
            controller: _controller,
            onSend: () {
              final text = _controller.text.trim();
              if (text.isEmpty) return;
              final updated = provider.addComment(
                userId: 'u1',
                username: 'ana.lima',
                text: text,
              );
              if (updated != null) {
                context.read<FeedProvider>().updatePost(updated);
              }
              _controller.clear();
            },
          ),
        ],
      ),
    );
  }
}

class _SheetHandle extends StatelessWidget {
  const _SheetHandle();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Center(
        child: Container(
          width: 36,
          height: 4,
          decoration: BoxDecoration(
            color: InstagramColors.border,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
      ),
    );
  }
}

class _CommentTile extends StatelessWidget {
  const _CommentTile({required this.comment});

  final CommentModel comment;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 14,
            backgroundColor: InstagramColors.border,
            child: Text(
              comment.username[0].toUpperCase(),
              style: const TextStyle(fontSize: 12, color: InstagramColors.textPrimary),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: '${comment.username} ',
                    style: InstagramTypography.username,
                  ),
                  TextSpan(
                    text: comment.text,
                    style: InstagramTypography.caption,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CommentInput extends StatelessWidget {
  const _CommentInput({required this.controller, required this.onSend});

  final TextEditingController controller;
  final VoidCallback onSend;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 12,
        right: 12,
        bottom: MediaQuery.of(context).viewInsets.bottom + 8,
        top: 8,
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: controller,
              decoration: const InputDecoration(
                hintText: 'Adicione um comentário...',
                hintStyle: TextStyle(color: InstagramColors.textSecondary),
                border: InputBorder.none,
                isDense: true,
              ),
              style: InstagramTypography.caption,
            ),
          ),
          TextButton(
            onPressed: onSend,
            child: const Text(
              'Publicar',
              style: TextStyle(
                color: InstagramColors.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
