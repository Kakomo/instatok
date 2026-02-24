import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/profile_repository.dart';
import 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  final ProfileRepository _repository;

  ProfileCubit(this._repository) : super(const ProfileState()) {
    _loadCurrentUser();
  }

  void _loadCurrentUser() {
    final user = _repository.getCurrentUser();
    final posts = _repository.getPostsByUser(user.id);
    emit(ProfileState(currentUser: user, viewedUser: user, posts: posts));
  }

  /// Carrega perfil de outro usuário
  void loadUser(String userId) {
    emit(state.copyWith(isLoading: true));
    final user = _repository.getUserById(userId) ?? state.currentUser;
    final posts = _repository.getPostsByUser(userId);
    emit(state.copyWith(viewedUser: user, posts: posts, isLoading: false));
  }

  void toggleFollow() {
    if (state.viewedUser == null) return;
    final updated = _repository.toggleFollow(state.viewedUser!);
    emit(state.copyWith(viewedUser: updated));
  }
}
