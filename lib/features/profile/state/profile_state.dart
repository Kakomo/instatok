import '../../feed/domain/post_model.dart';
import '../domain/user_model.dart';

class ProfileState {
  final UserModel? currentUser;
  final UserModel? viewedUser;
  final List<PostModel> posts;
  final bool isLoading;

  const ProfileState({
    this.currentUser,
    this.viewedUser,
    this.posts = const [],
    this.isLoading = false,
  });

  ProfileState copyWith({
    UserModel? currentUser,
    UserModel? viewedUser,
    List<PostModel>? posts,
    bool? isLoading,
  }) {
    return ProfileState(
      currentUser: currentUser ?? this.currentUser,
      viewedUser: viewedUser ?? this.viewedUser,
      posts: posts ?? this.posts,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}
