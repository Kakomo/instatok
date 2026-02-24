import 'package:get/get.dart';
import '../data/feed_repository.dart';
import '../domain/post_model.dart';

class FeedController extends GetxController {
  final FeedRepository _repository;
  FeedController(this._repository);

  final posts = <PostModel>[].obs;
  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    _load();
  }

  void _load() {
    isLoading.value = true;
    posts.value = _repository.getFeed();
    isLoading.value = false;
  }

  void toggleLike(String postId) {
    final index = posts.indexWhere((p) => p.id == postId);
    if (index == -1) return;
    posts[index] = _repository.toggleLike(posts[index]);
  }

  /// Atualiza um post (ex: após adicionar comentário via CommentsController)
  void updatePost(PostModel updated) {
    final index = posts.indexWhere((p) => p.id == updated.id);
    if (index == -1) return;
    posts[index] = updated;
  }
}
