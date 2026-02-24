import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/comments_repository.dart';
import '../../feed/domain/post_model.dart';
import 'comments_state.dart';

class CommentsCubit extends Cubit<CommentsState> {
  final CommentsRepository _repository;

  CommentsCubit(this._repository) : super(const CommentsState());

  /// Carrega os comentários de um post
  void loadPost(PostModel post) {
    final comments = _repository.getComments(post);
    emit(CommentsState(post: post, comments: comments));
  }

  /// Adiciona um comentário e retorna o post atualizado (para sincronizar com FeedCubit)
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

    emit(CommentsState(
      post: updated,
      comments: List<CommentModel>.from(updated.comments),
    ));

    return updated;
  }
}
