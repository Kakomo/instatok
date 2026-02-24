import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/state/layout_mode_cubit.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../feed/domain/post_model.dart';
import '../state/profile_cubit.dart';
import '../state/profile_state.dart';

class TikTokProfileScreen extends StatelessWidget {
  const TikTokProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileCubit, ProfileState>(
      builder: (_, state) {
        final user = state.viewedUser;
        final posts = state.posts;

        if (user == null) {
          return const Scaffold(
            backgroundColor: Colors.black,
            body: Center(
              child: CircularProgressIndicator(color: Colors.white),
            ),
          );
        }

        return Scaffold(
          backgroundColor: TikTokColors.background,
          appBar: AppBar(
            backgroundColor: TikTokColors.background,
            title: Text(
              user.username,
              style: TikTokTypography.username,
            ),
            actions: [
              // Botão de alternância de modo
              GestureDetector(
                onTap: () => context.read<LayoutModeCubit>().toggle(),
                child: Container(
                  margin: const EdgeInsets.only(right: 8),
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: TikTokColors.primary,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: const Text(
                    'Insta',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              const Icon(Icons.more_horiz, color: TikTokColors.iconDefault),
              const SizedBox(width: 12),
            ],
          ),
          body: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: _TikTokProfileHeader(
                  user: user,
                  postCount: posts.length,
                  onFollowTap: () => context.read<ProfileCubit>().toggleFollow(),
                ),
              ),
              const SliverToBoxAdapter(child: _TikTokTabBar()),
              SliverPadding(
                padding: const EdgeInsets.all(1),
                sliver: _TikTokPostGrid(posts: posts),
              ),
            ],
          ),
        );
      },
    );
  }
}

// ---------------------------------------------------------------------------
// Header TikTok — avatar centralizado + stats + bio + botão
// ---------------------------------------------------------------------------

class _TikTokProfileHeader extends StatelessWidget {
  const _TikTokProfileHeader({
    required this.user,
    required this.postCount,
    required this.onFollowTap,
  });

  final dynamic user;
  final int postCount;
  final VoidCallback onFollowTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Column(
        children: [
          // Avatar
          CircleAvatar(
            radius: 44,
            backgroundImage: CachedNetworkImageProvider(user.avatarUrl),
            backgroundColor: TikTokColors.surface,
          ),
          const SizedBox(height: 10),
          // Username
          Text('@${user.username}', style: TikTokTypography.username),
          const SizedBox(height: 12),
          // Stats
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _TikTokStat(value: _formatCount(user.following), label: 'seguindo'),
              const SizedBox(width: 24),
              _TikTokStat(value: _formatCount(user.followers), label: 'seguidores'),
              const SizedBox(width: 24),
              _TikTokStat(value: '$postCount', label: 'curtidas'),
            ],
          ),
          const SizedBox(height: 12),
          // Bio
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Text(
              user.bio,
              style: TikTokTypography.caption,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(height: 14),
          // Botão seguir/seguindo
          GestureDetector(
            onTap: onFollowTap,
            child: Container(
              width: 160,
              height: 36,
              decoration: BoxDecoration(
                color: user.isFollowing
                    ? Colors.transparent
                    : TikTokColors.primary,
                border: user.isFollowing
                    ? Border.all(color: TikTokColors.border)
                    : null,
                borderRadius: BorderRadius.circular(4),
              ),
              child: Center(
                child: Text(
                  user.isFollowing ? 'Seguindo' : 'Seguir',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 4),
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

class _TikTokStat extends StatelessWidget {
  const _TikTokStat({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            color: TikTokColors.textPrimary,
            fontSize: 17,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 2),
        Text(label, style: TikTokTypography.secondary),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Barra de abas TikTok
// ---------------------------------------------------------------------------

class _TikTokTabBar extends StatelessWidget {
  const _TikTokTabBar();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Divider(height: 1, color: TikTokColors.border),
        Row(
          children: [
            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 10),
                decoration: const BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: TikTokColors.textPrimary, width: 1.5),
                  ),
                ),
                child: const Icon(Icons.grid_on,
                    size: 22, color: TikTokColors.textPrimary),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: const Icon(Icons.favorite_border,
                    size: 22, color: TikTokColors.textSecondary),
              ),
            ),
          ],
        ),
        const Divider(height: 1, color: TikTokColors.border),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Grid de posts TikTok (2 colunas)
// ---------------------------------------------------------------------------

class _TikTokPostGrid extends StatelessWidget {
  const _TikTokPostGrid({required this.posts});

  final List<PostModel> posts;

  @override
  Widget build(BuildContext context) {
    if (posts.isEmpty) {
      return const SliverToBoxAdapter(
        child: Padding(
          padding: EdgeInsets.all(32),
          child: Center(
            child: Text(
              'Nenhum vídeo ainda.',
              style: TextStyle(color: TikTokColors.textSecondary),
            ),
          ),
        ),
      );
    }

    return SliverGrid(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 1,
        mainAxisSpacing: 1,
        childAspectRatio: 0.7,
      ),
      delegate: SliverChildBuilderDelegate(
        (_, index) {
          final post = posts[index];
          return Stack(
            fit: StackFit.expand,
            children: [
              CachedNetworkImage(
                imageUrl: post.mediaUrl,
                fit: BoxFit.cover,
                placeholder: (_, __) =>
                    const ColoredBox(color: TikTokColors.surface),
                errorWidget: (_, __, ___) => const ColoredBox(
                  color: TikTokColors.surface,
                  child: Icon(Icons.broken_image,
                      color: TikTokColors.textSecondary),
                ),
              ),
              // Gradiente + curtidas na parte inferior
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Colors.transparent, Colors.black54],
                    ),
                  ),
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
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
        childCount: posts.length,
      ),
    );
  }

  String _formatCount(int count) {
    if (count >= 1000) return '${(count / 1000).toStringAsFixed(1)}K';
    return '$count';
  }
}
