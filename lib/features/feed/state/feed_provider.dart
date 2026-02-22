import 'package:flutter/material.dart';
import '../data/feed_repository.dart';
import '../domain/post_model.dart';

class FeedProvider extends ChangeNotifier {
  final FeedRepository _repository;

  FeedProvider(this._repository) {
    _load();
  }

  List<PostModel> _posts = [];
  bool _isLoading = false;

  List<PostModel> get posts => _posts;
  bool get isLoading => _isLoading;

  void _load() {
    _isLoading = true;
    _posts = _repository.getFeed();
    _isLoading = false;
    notifyListeners();
  }

  void toggleLike(String postId) {
    final index = _posts.indexWhere((p) => p.id == postId);
    if (index == -1) return;

    _posts = List<PostModel>.from(_posts)
      ..[index] = _repository.toggleLike(_posts[index]);
    notifyListeners();
  }

  /// Atualiza um post (ex: após adicionar comentário via CommentsProvider)
  void updatePost(PostModel updated) {
    final index = _posts.indexWhere((p) => p.id == updated.id);
    if (index == -1) return;

    _posts = List<PostModel>.from(_posts)..[index] = updated;
    notifyListeners();
  }
}
