import '../../../core/mock/mock_data.dart';
import '../../feed/domain/post_model.dart';
import '../domain/user_model.dart';

/// Repositório de perfil — Dart puro, sem dependência de SM
class ProfileRepository {
  /// Retorna o usuário logado
  UserModel getCurrentUser() => MockData.currentUser;

  /// Retorna um usuário pelo id
  UserModel? getUserById(String id) => MockData.userById(id);

  /// Retorna todos os posts de um usuário (ordem cronológica inversa)
  List<PostModel> getPostsByUser(String userId) {
    final posts = MockData.postsByUser(userId);
    posts.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return posts;
  }

  /// Alterna o estado de seguir/deixar de seguir e retorna o usuário atualizado
  UserModel toggleFollow(UserModel user) {
    final following = !user.isFollowing;
    return user.copyWith(
      isFollowing: following,
      followers: following ? user.followers + 1 : user.followers - 1,
    );
  }
}
