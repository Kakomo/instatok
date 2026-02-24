import 'package:get/get.dart';
import '../data/comments_repository.dart';
import '../../feed/domain/post_model.dart';

class CommentsController extends GetxController {
  final CommentsRepository _repository;
  CommentsController(this._repository);

  final post = Rxn<PostModel>();
  final comments = <CommentModel>[].obs;

  /// Carrega os comentários de um post
  void loadPost(PostModel p) {
    post.value = p;
    comments.value = _repository.getComments(p);
  }

  /// Adiciona um comentário e retorna o post atualizado (para sincronizar com FeedController)
  PostModel? addComment({
    required String userId,
    required String username,
    required String text,
  }) {
    if (post.value == null || text.trim().isEmpty) return null;

    final updated = _repository.addComment(
      post: post.value!,
      userId: userId,
      username: username,
      text: text,
    );

    post.value = updated;
    comments.value = List<CommentModel>.from(updated.comments);

    return updated;
  }
}
