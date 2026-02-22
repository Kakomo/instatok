import '../../../core/mock/mock_data.dart';
import '../../feed/domain/post_model.dart';
import '../../profile/domain/user_model.dart';

/// Repositório de busca — Dart puro, sem dependência de SM
class SearchRepository {
  /// Retorna posts cujo username ou legenda contém [query]
  List<PostModel> searchPosts(String query) {
    if (query.trim().isEmpty) return [];
    return MockData.search(query);
  }

  /// Retorna usuários cujo nome ou username contém [query]
  List<UserModel> searchUsers(String query) {
    if (query.trim().isEmpty) return [];
    final q = query.toLowerCase();
    return MockData.users
        .where((u) =>
            u.name.toLowerCase().contains(q) ||
            u.username.toLowerCase().contains(q))
        .toList();
  }

  /// Retorna posts em destaque (mais curtidos) para a tela inicial de busca
  List<PostModel> getExplore() {
    final posts = List<PostModel>.from(MockData.posts);
    posts.sort((a, b) => b.likes.compareTo(a.likes));
    return posts;
  }
}
