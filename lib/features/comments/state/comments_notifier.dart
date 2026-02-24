import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/comments_repository.dart';
import '../../feed/domain/post_model.dart';
import 'comments_state.dart';

final commentsRepositoryProvider = Provider<CommentsRepository>((_) => CommentsRepository());

final commentsProvider = StateNotifierProvider<CommentsNotifier, CommentsState>(
  (ref) => CommentsNotifier(ref.watch(commentsRepositoryProvider)),
);

class CommentsNotifier extends StateNotifier<CommentsState> {
  final CommentsRepository _repository;

  CommentsNotifier(this._repository) : super(const CommentsState());

  /// Carrega os comentários de um post
  void loadPost(PostModel post) {
    final comments = _repository.getComments(post);
    state = CommentsState(post: post, comments: comments);
  }

  /// Adiciona um comentário e retorna o post atualizado (para sincronizar com FeedNotifier)
  PostModel? addComment({
    required String userId,
    required String username,
    required String text,
  }) {
    if (state.post == null || text.trim().isEmpty) return null;

    final updated = _repository.addComment(
      post: state.post!,
      userId: userId,
      username: username,
      text: text,
    );

    state = CommentsState(
      post: updated,
      comments: List<CommentModel>.from(updated.comments),
    );

    return updated;
  }
}
