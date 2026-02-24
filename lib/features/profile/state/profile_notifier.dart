import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/profile_repository.dart';
import 'profile_state.dart';

final profileRepositoryProvider = Provider<ProfileRepository>((_) => ProfileRepository());

final profileProvider = StateNotifierProvider<ProfileNotifier, ProfileState>(
  (ref) => ProfileNotifier(ref.watch(profileRepositoryProvider)),
);

class ProfileNotifier extends StateNotifier<ProfileState> {
  final ProfileRepository _repository;

  ProfileNotifier(this._repository) : super(const ProfileState()) {
    _loadCurrentUser();
  }

  void _loadCurrentUser() {
    final user = _repository.getCurrentUser();
    final posts = _repository.getPostsByUser(user.id);
    state = ProfileState(currentUser: user, viewedUser: user, posts: posts);
  }

  /// Carrega perfil de outro usuário
  void loadUser(String userId) {
    state = state.copyWith(isLoading: true);
    final user = _repository.getUserById(userId) ?? state.currentUser;
    final posts = _repository.getPostsByUser(userId);
    state = state.copyWith(viewedUser: user, posts: posts, isLoading: false);
  }

  void toggleFollow() {
    if (state.viewedUser == null) return;
    final updated = _repository.toggleFollow(state.viewedUser!);
    state = state.copyWith(viewedUser: updated);
  }
}
