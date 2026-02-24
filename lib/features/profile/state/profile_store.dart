import 'package:mobx/mobx.dart';
import '../data/profile_repository.dart';
import '../domain/user_model.dart';
import '../../feed/domain/post_model.dart';

part 'profile_store.g.dart';

/// Instância global do store
final profileStore = ProfileStore(ProfileRepository());

class ProfileStore = _ProfileStore with _$ProfileStore;

abstract class _ProfileStore with Store {
  final ProfileRepository _repository;

  _ProfileStore(this._repository) {
    _loadCurrentUser();
  }

  @observable
  UserModel? currentUser;

  @observable
  UserModel? viewedUser;

  @observable
  ObservableList<PostModel> posts = ObservableList<PostModel>();

  @observable
  bool isLoading = false;

  @action
  void _loadCurrentUser() {
    final user = _repository.getCurrentUser();
    currentUser = user;
    viewedUser = user;
    posts = ObservableList.of(_repository.getPostsByUser(user.id));
  }

  /// Carrega perfil de outro usuário
  @action
  void loadUser(String userId) {
    isLoading = true;
    final user = _repository.getUserById(userId) ?? currentUser;
    viewedUser = user;
    posts = ObservableList.of(_repository.getPostsByUser(userId));
    isLoading = false;
  }

  @action
  void toggleFollow() {
    if (viewedUser == null) return;
    viewedUser = _repository.toggleFollow(viewedUser!);
  }
}
