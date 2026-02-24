import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/feed_repository.dart';
import '../domain/post_model.dart';
import 'feed_state.dart';

final feedRepositoryProvider = Provider<FeedRepository>((_) => FeedRepository());

final feedProvider = StateNotifierProvider<FeedNotifier, FeedState>(
  (ref) => FeedNotifier(ref.watch(feedRepositoryProvider)),
);

class FeedNotifier extends StateNotifier<FeedState> {
  final FeedRepository _repository;

  FeedNotifier(this._repository) : super(const FeedState(posts: [])) {
    _load();
  }

  void _load() {
    state = state.copyWith(isLoading: true);
    final posts = _repository.getFeed();
    state = FeedState(posts: posts);
  }

  void toggleLike(String postId) {
    final index = state.posts.indexWhere((p) => p.id == postId);
    if (index == -1) return;

    final updated = List<PostModel>.from(state.posts)
      ..[index] = _repository.toggleLike(state.posts[index]);
    state = state.copyWith(posts: updated);
  }

  /// Atualiza um post (ex: após adicionar comentário via CommentsNotifier)
  void updatePost(PostModel updated) {
    final index = state.posts.indexWhere((p) => p.id == updated.id);
    if (index == -1) return;

    final posts = List<PostModel>.from(state.posts)..[index] = updated;
    state = state.copyWith(posts: posts);
  }
}
