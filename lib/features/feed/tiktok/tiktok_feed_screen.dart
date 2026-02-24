import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../state/feed_controller.dart';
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
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.light);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = Get.find<FeedController>();

    return Obx(() {
      if (c.posts.isEmpty) {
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
        itemCount: c.posts.length,
        onPageChanged: (index) => setState(() => _currentPage = index),
        itemBuilder: (_, index) => TikTokPostItem(
          post: c.posts[index],
          isActive: index == _currentPage,
        ),
      );
    });
  }
}
