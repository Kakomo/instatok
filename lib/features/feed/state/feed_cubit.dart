import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/feed_repository.dart';
import '../domain/post_model.dart';
import 'feed_state.dart';

class FeedCubit extends Cubit<FeedState> {
  final FeedRepository _repository;

  FeedCubit(this._repository) : super(const FeedState(posts: [])) {
    _load();
  }

  void _load() {
    emit(state.copyWith(isLoading: true));
    final posts = _repository.getFeed();
    emit(FeedState(posts: posts));
  }

  void toggleLike(String postId) {
    final index = state.posts.indexWhere((p) => p.id == postId);
    if (index == -1) return;

    final updated = List<PostModel>.from(state.posts)
      ..[index] = _repository.toggleLike(state.posts[index]);
    emit(state.copyWith(posts: updated));
  }

  /// Atualiza um post (ex: após adicionar comentário via CommentsCubit)
  void updatePost(PostModel updated) {
    final index = state.posts.indexWhere((p) => p.id == updated.id);
    if (index == -1) return;

    final posts = List<PostModel>.from(state.posts)..[index] = updated;
    emit(state.copyWith(posts: posts));
  }
}
