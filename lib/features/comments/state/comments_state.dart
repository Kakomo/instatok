import '../../feed/domain/post_model.dart';

class CommentsState {
  final PostModel? post;
  final List<CommentModel> comments;

  const CommentsState({this.post, this.comments = const []});

  CommentsState copyWith({PostModel? post, List<CommentModel>? comments}) {
    return CommentsState(
      post: post ?? this.post,
      comments: comments ?? this.comments,
    );
  }
}
