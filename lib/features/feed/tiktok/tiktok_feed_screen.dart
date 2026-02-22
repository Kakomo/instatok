import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../state/feed_provider.dart';
import 'widgets/tiktok_post_item.dart';

class TikTokFeedScreen extends StatefulWidget {
  const TikTokFeedScreen({super.key});

  @override
  State<TikTokFeedScreen> createState() => _TikTokFeedScreenState();
}

class _TikTokFeedScreenState extends State<TikTokFeedScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    // Barra de status transparente no modo TikTok
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.light);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<FeedProvider>(
      builder: (_, feedProvider, __) {
        final posts = feedProvider.posts;

        if (posts.isEmpty) {
          return const ColoredBox(
            color: Colors.black,
            child: Center(
              child: Text(
                'Nenhum post.',
                style: TextStyle(color: Colors.white54),
              ),
            ),
          );
        }

        return PageView.builder(
          controller: _pageController,
          scrollDirection: Axis.vertical,
          itemCount: posts.length,
          onPageChanged: (index) => setState(() => _currentPage = index),
          itemBuilder: (_, index) {
            return TikTokPostItem(
              post: posts[index],
              isActive: index == _currentPage,
            );
          },
        );
      },
    );
  }
}
