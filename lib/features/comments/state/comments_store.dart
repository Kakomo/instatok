import 'package:mobx/mobx.dart';
import '../data/comments_repository.dart';
import '../../feed/domain/post_model.dart';

part 'comments_store.g.dart';

/// Instância global do store
final commentsStore = CommentsStore(CommentsRepository());

class CommentsStore = _CommentsStore with _$CommentsStore;

abstract class _CommentsStore with Store {
  final CommentsRepository _repository;

  _CommentsStore(this._repository);

  @observable
  PostModel? post;

  @observable
  ObservableList<CommentModel> comments = ObservableList<CommentModel>();

  /// Carrega os comentários de um post
  @action
  void loadPost(PostModel p) {
    post = p;
    comments = ObservableList.of(_repository.getComments(p));
  }

  /// Adiciona um comentário e retorna o post atualizado
  @action
  PostModel? addComment({
    required String userId,
    required String username,
    required String text,
  }) {
    if (post == null || text.trim().isEmpty) return null;

    final updated = _repository.addComment(
      post: post!,
      userId: userId,
      username: username,
      text: text,
    );

    post = updated;
    comments = ObservableList.of(updated.comments);

    return updated;
  }
}
