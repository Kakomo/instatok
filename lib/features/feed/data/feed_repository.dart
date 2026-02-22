import '../../../core/mock/mock_data.dart';
import '../domain/post_model.dart';

/// Repositório de feed — Dart puro, sem dependência de SM
class FeedRepository {
  /// Retorna todos os posts do feed (ordem cronológica inversa)
  List<PostModel> getFeed() {
    final posts = List<PostModel>.from(MockData.posts);
    posts.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return posts;
  }

  /// Alterna curtida em um post e retorna o post atualizado
  PostModel toggleLike(PostModel post) {
    final liked = !post.isLiked;
    return post.copyWith(
      isLiked: liked,
      likes: liked ? post.likes + 1 : post.likes - 1,
    );
  }
}
