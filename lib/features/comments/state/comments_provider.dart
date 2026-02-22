import 'package:flutter/material.dart';
import '../data/comments_repository.dart';
import '../../feed/domain/post_model.dart';

class CommentsProvider extends ChangeNotifier {
  final CommentsRepository _repository;

  CommentsProvider(this._repository);

  PostModel? _post;
  List<CommentModel> _comments = [];

  PostModel? get post => _post;
  List<CommentModel> get comments => _comments;

  /// Carrega os comentários de um post
  void loadPost(PostModel post) {
    _post = post;
    _comments = _repository.getComments(post);
    notifyListeners();
  }

  /// Adiciona um comentário e retorna o post atualizado (para sincronizar com FeedProvider)
  PostModel? addComment({
    required String userId,
    required String username,
    required String text,
  }) {
    if (_post == null || text.trim().isEmpty) return null;

    final updated = _repository.addComment(
      post: _post!,
      userId: userId,
      username: username,
      text: text,
    );

    _post = updated;
    _comments = List<CommentModel>.from(updated.comments);
    notifyListeners();

    return updated;
  }
}
