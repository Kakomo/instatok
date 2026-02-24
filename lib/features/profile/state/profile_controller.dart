import 'package:get/get.dart';
import '../data/profile_repository.dart';
import '../domain/user_model.dart';
import '../../feed/domain/post_model.dart';

class ProfileController extends GetxController {
  final ProfileRepository _repository;
  ProfileController(this._repository);

  final currentUser = Rxn<UserModel>();
  final viewedUser = Rxn<UserModel>();
  final posts = <PostModel>[].obs;
  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    _loadCurrentUser();
  }

  void _loadCurrentUser() {
    final user = _repository.getCurrentUser();
    currentUser.value = user;
    viewedUser.value = user;
    posts.value = _repository.getPostsByUser(user.id);
  }

  /// Carrega perfil de outro usuário
  void loadUser(String userId) {
    isLoading.value = true;
    final user = _repository.getUserById(userId) ?? currentUser.value;
    viewedUser.value = user;
    posts.value = _repository.getPostsByUser(userId);
    isLoading.value = false;
  }

  void toggleFollow() {
    if (viewedUser.value == null) return;
    viewedUser.value = _repository.toggleFollow(viewedUser.value!);
  }
}
