import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../feed/domain/post_model.dart';
import '../../profile/domain/user_model.dart';
import '../state/search_notifier.dart';
import '../state/search_state.dart';

class InstagramSearchScreen extends ConsumerStatefulWidget {
  const InstagramSearchScreen({super.key});

  @override
  ConsumerState<InstagramSearchScreen> createState() =>
      _InstagramSearchScreenState();
}

class _InstagramSearchScreenState extends ConsumerState<InstagramSearchScreen> {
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
      appBar: AppBar(
        titleSpacing: 12,
        title: _SearchField(
          controller: _controller,
          onChanged: (q) => ref.read(searchProvider.notifier).search(q),
          onClear: () {
            _controller.clear();
            ref.read(searchProvider.notifier).clear();
          },
        ),
      ),
      body: state.hasQuery
          ? _SearchResults(
              postResults: state.postResults,
              userResults: state.userResults,
            )
          : _ExploreGrid(posts: state.explore),
    );
  }
}

// ---------------------------------------------------------------------------
// Campo de busca
// ---------------------------------------------------------------------------

class _SearchField extends StatelessWidget {
  const _SearchField({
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
      height: 36,
      decoration: BoxDecoration(
        color: const Color(0xFFEFEFEF),
        borderRadius: BorderRadius.circular(10),
      ),
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        style: InstagramTypography.caption,
        decoration: InputDecoration(
          hintText: 'Pesquisar',
          hintStyle: const TextStyle(color: InstagramColors.textSecondary),
          prefixIcon: const Icon(Icons.search,
              color: InstagramColors.textSecondary, size: 20),
          suffixIcon: controller.text.isNotEmpty
              ? GestureDetector(
                  onTap: onClear,
                  child: const Icon(Icons.close,
                      color: InstagramColors.textSecondary, size: 18),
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
// Grid de explore (sem busca ativa)
// ---------------------------------------------------------------------------

class _ExploreGrid extends StatelessWidget {
  const _ExploreGrid({required this.posts});

  final List<PostModel> posts;

  @override
  Widget build(BuildContext context) {
    if (posts.isEmpty) return const SizedBox.shrink();

    return GridView.builder(
      padding: const EdgeInsets.all(1.5),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 1.5,
        mainAxisSpacing: 1.5,
      ),
      itemCount: posts.length,
      itemBuilder: (_, index) {
        final post = posts[index];
        return Stack(
          fit: StackFit.expand,
          children: [
            // Vídeos não têm thumbnail — exibe fundo escuro com ícone
            if (post.mediaType == MediaType.video)
              const ColoredBox(color: Color(0xFF1A1A1A))
            else
              CachedNetworkImage(
                imageUrl: post.mediaUrl,
                fit: BoxFit.cover,
                placeholder: (_, __) =>
                    const ColoredBox(color: Color(0xFFEFEFEF)),
                errorWidget: (_, __, ___) => const ColoredBox(
                  color: Color(0xFFEFEFEF),
                  child: Icon(Icons.broken_image_outlined,
                      color: InstagramColors.textSecondary),
                ),
              ),
            if (post.mediaType == MediaType.video)
              const Positioned(
                top: 6,
                right: 6,
                child: Icon(Icons.play_arrow, color: Colors.white, size: 18),
              ),
          ],
        );
      },
    );
  }
}

// ---------------------------------------------------------------------------
// Resultados de busca — usuários + posts
// ---------------------------------------------------------------------------

class _SearchResults extends StatelessWidget {
  const _SearchResults({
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
            Icon(Icons.search_off,
                size: 48, color: InstagramColors.textSecondary),
            SizedBox(height: 8),
            Text('Nenhum resultado encontrado.',
                style: TextStyle(color: InstagramColors.textSecondary)),
          ],
        ),
      );
    }

    return ListView(
      children: [
        // Seção de usuários
        if (userResults.isNotEmpty) ...[
          const _SectionTitle(title: 'Contas'),
          ...userResults.map((u) => _UserTile(user: u)),
        ],
        // Seção de posts
        if (postResults.isNotEmpty) ...[
          const _SectionTitle(title: 'Posts'),
          GridView.builder(
            padding: const EdgeInsets.all(1.5),
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 1.5,
              mainAxisSpacing: 1.5,
            ),
            itemCount: postResults.length,
            itemBuilder: (_, index) {
              final post = postResults[index];
              return CachedNetworkImage(
                imageUrl: post.mediaUrl,
                fit: BoxFit.cover,
                placeholder: (_, __) =>
                    const ColoredBox(color: Color(0xFFEFEFEF)),
              );
            },
          ),
        ],
      ],
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 6),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w700,
          color: InstagramColors.textPrimary,
        ),
      ),
    );
  }
}

class _UserTile extends StatelessWidget {
  const _UserTile({required this.user});

  final UserModel user;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      leading: CircleAvatar(
        radius: 24,
        backgroundImage: CachedNetworkImageProvider(user.avatarUrl),
        backgroundColor: InstagramColors.border,
      ),
      title: Text(user.username, style: InstagramTypography.username),
      subtitle: Text(user.name, style: InstagramTypography.secondary),
    );
  }
}
