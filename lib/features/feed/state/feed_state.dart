import '../domain/post_model.dart';

class FeedState {
  final List<PostModel> posts;
  final bool isLoading;

  const FeedState({required this.posts, this.isLoading = false});

  FeedState copyWith({List<PostModel>? posts, bool? isLoading}) {
    return FeedState(
      posts: posts ?? this.posts,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}
