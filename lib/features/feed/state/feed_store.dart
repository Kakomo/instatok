import 'package:mobx/mobx.dart';
import '../data/feed_repository.dart';
import '../domain/post_model.dart';

part 'feed_store.g.dart';

/// Instância global do store
final feedStore = FeedStore(FeedRepository());

class FeedStore = _FeedStore with _$FeedStore;

abstract class _FeedStore with Store {
  final FeedRepository _repository;

  _FeedStore(this._repository) {
    _load();
  }

  @observable
  ObservableList<PostModel> posts = ObservableList<PostModel>();

  @observable
  bool isLoading = false;

  @action
  void _load() {
    isLoading = true;
    posts = ObservableList.of(_repository.getFeed());
    isLoading = false;
  }

  @action
  void toggleLike(String postId) {
    final index = posts.indexWhere((p) => p.id == postId);
    if (index == -1) return;
    posts[index] = _repository.toggleLike(posts[index]);
  }

  /// Atualiza um post (ex: após adicionar comentário via CommentsStore)
  @action
  void updatePost(PostModel updated) {
    final index = posts.indexWhere((p) => p.id == updated.id);
    if (index == -1) return;
    posts[index] = updated;
  }
}
