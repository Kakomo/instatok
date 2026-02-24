import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

import '../../../core/state/layout_mode_cubit.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../feed/domain/post_model.dart';
import '../state/profile_cubit.dart';
import '../state/profile_state.dart';

class InstagramProfileScreen extends StatelessWidget {
  const InstagramProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileCubit, ProfileState>(
      builder: (_, state) {
        final user = state.viewedUser;
        final posts = state.posts;

        if (user == null) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        return Scaffold(
          appBar: AppBar(
            title: Text(user.username, style: InstagramTypography.username),
            actions: [
              // Botão de alternância de modo
              GestureDetector(
                onTap: () => context.read<LayoutModeCubit>().toggle(),
                child: Container(
                  margin: const EdgeInsets.only(right: 8),
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    border: Border.all(color: InstagramColors.border),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: const Text(
                    'TikTok',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: InstagramColors.textPrimary,
                    ),
                  ),
                ),
              ),
              const Icon(Icons.add_box_outlined, size: 24),
              const SizedBox(width: 16),
              const Icon(Icons.menu, size: 24),
              const SizedBox(width: 12),
            ],
          ),
          body: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: _ProfileHeader(
                  user: user,
                  postCount: posts.length,
                  onFollowTap: () => context.read<ProfileCubit>().toggleFollow(),
                ),
              ),
              // Separador de abas (só grid por enquanto)
              const SliverToBoxAdapter(child: _TabBar()),
              SliverPadding(
                padding: const EdgeInsets.all(1.5),
                sliver: _PostGrid(posts: posts),
              ),
            ],
          ),
        );
      },
    );
  }
}

// ---------------------------------------------------------------------------
// Header — avatar + estatísticas + bio + botões
// ---------------------------------------------------------------------------

class _ProfileHeader extends StatelessWidget {
  const _ProfileHeader({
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
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Linha: avatar + stats
          Row(
            children: [
              // Avatar
              CircleAvatar(
                radius: 38,
                backgroundImage:
                    CachedNetworkImageProvider(user.avatarUrl),
                backgroundColor: InstagramColors.border,
              ),
              const SizedBox(width: 24),
              // Stats
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _Stat(label: 'posts', value: '$postCount'),
                    _Stat(
                        label: 'seguidores',
                        value: _formatCount(user.followers)),
                    _Stat(
                        label: 'seguindo',
                        value: _formatCount(user.following)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          // Nome
          Text(user.name,
              style: InstagramTypography.username
                  .copyWith(fontSize: 14)),
          const SizedBox(height: 2),
          // Bio
          Text(user.bio, style: InstagramTypography.caption),
          const SizedBox(height: 12),
          // Botões
          Row(
            children: [
              Expanded(
                child: _ProfileButton(
                  label: user.isFollowing ? 'Seguindo' : 'Seguir',
                  isPrimary: !user.isFollowing,
                  onTap: onFollowTap,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _ProfileButton(
                  label: 'Mensagem',
                  isPrimary: false,
                  onTap: () {},
                ),
              ),
              const SizedBox(width: 8),
              _ProfileButton(
                label: '',
                isPrimary: false,
                icon: Icons.person_add_outlined,
                onTap: () {},
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _formatCount(int count) {
    if (count >= 1000000) return '${(count / 1000000).toStringAsFixed(1)}M';
    if (count >= 1000) return '${(count / 1000).toStringAsFixed(1)}k';
    return '$count';
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: InstagramColors.textPrimary,
          ),
        ),
        Text(label, style: InstagramTypography.secondary),
      ],
    );
  }
}

class _ProfileButton extends StatelessWidget {
  const _ProfileButton({
    required this.label,
    required this.isPrimary,
    required this.onTap,
    this.icon,
  });

  final String label;
  final bool isPrimary;
  final VoidCallback onTap;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 32,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
          color: isPrimary ? InstagramColors.primary : Colors.transparent,
          border: Border.all(color: InstagramColors.border),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Center(
          child: icon != null
              ? Icon(icon, size: 16, color: InstagramColors.textPrimary)
              : Text(
                  label,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: isPrimary
                        ? Colors.white
                        : InstagramColors.textPrimary,
                  ),
                ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Barra de abas (apenas visual por enquanto)
// ---------------------------------------------------------------------------

class _TabBar extends StatelessWidget {
  const _TabBar();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Divider(height: 1, color: InstagramColors.border),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: const [
              Icon(Icons.grid_on, size: 24, color: InstagramColors.textPrimary),
              Icon(Icons.person_pin_outlined,
                  size: 24, color: InstagramColors.textSecondary),
            ],
          ),
        ),
        const Divider(height: 1, color: InstagramColors.border),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Grid de posts (3 colunas)
// ---------------------------------------------------------------------------

class _PostGrid extends StatelessWidget {
  const _PostGrid({required this.posts});

  final List<PostModel> posts;

  @override
  Widget build(BuildContext context) {
    if (posts.isEmpty) {
      return const SliverToBoxAdapter(
        child: Padding(
          padding: EdgeInsets.all(32),
          child: Center(
            child: Text(
              'Nenhum post ainda.',
              style: TextStyle(color: InstagramColors.textSecondary),
            ),
          ),
        ),
      );
    }

    return SliverGrid(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 1.5,
        mainAxisSpacing: 1.5,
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
                    const ColoredBox(color: Color(0xFFEFEFEF)),
                errorWidget: (_, __, ___) => const ColoredBox(
                  color: Color(0xFFEFEFEF),
                  child: Icon(Icons.broken_image_outlined,
                      color: InstagramColors.textSecondary),
                ),
              ),
              // Ícone de vídeo no canto superior direito
              if (post.mediaType == MediaType.video)
                const Positioned(
                  top: 6,
                  right: 6,
                  child: Icon(Icons.play_arrow, color: Colors.white, size: 18),
                ),
            ],
          );
        },
        childCount: posts.length,
      ),
    );
  }
}
