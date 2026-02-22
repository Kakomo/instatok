import '../../feed/domain/post_model.dart';

/// Repositório de comentários — Dart puro, sem dependência de SM
class CommentsRepository {
  /// Retorna os comentários de um post
  List<CommentModel> getComments(PostModel post) {
    return List<CommentModel>.from(post.comments);
  }

  /// Adiciona um comentário ao post e retorna o post atualizado
  /// (mock: sem persistência, o comentário existe só em memória enquanto o provider estiver vivo)
  PostModel addComment({
    required PostModel post,
    required String userId,
    required String username,
    required String text,
  }) {
    final newComment = CommentModel(
      id: '${post.id}_c${post.comments.length + 1}',
      userId: userId,
      username: username,
      text: text,
      createdAt: DateTime.now(),
    );
    return post.copyWith(
      comments: [...post.comments, newComment],
    );
  }
}
