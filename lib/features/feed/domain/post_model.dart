/// Tipo de mídia do post
enum MediaType { image, video }

/// Modelo de comentário embutido no post
class CommentModel {
  final String id;
  final String userId;
  final String username;
  final String text;
  final DateTime createdAt;

  const CommentModel({
    required this.id,
    required this.userId,
    required this.username,
    required this.text,
    required this.createdAt,
  });
}

/// Modelo de post — Dart puro, sem dependência de SM
class PostModel {
  final String id;
  final String userId;
  final String username;
  final String userAvatarUrl;
  final MediaType mediaType;
  final String mediaUrl;
  final String caption;
  final int likes;
  final bool isLiked;       // estado local: o usuário curtiu?
  final List<CommentModel> comments;
  final DateTime createdAt;

  const PostModel({
    required this.id,
    required this.userId,
    required this.username,
    required this.userAvatarUrl,
    required this.mediaType,
    required this.mediaUrl,
    required this.caption,
    required this.likes,
    required this.comments,
    required this.createdAt,
    this.isLiked = false,
  });

  PostModel copyWith({
    String? id,
    String? userId,
    String? username,
    String? userAvatarUrl,
    MediaType? mediaType,
    String? mediaUrl,
    String? caption,
    int? likes,
    bool? isLiked,
    List<CommentModel>? comments,
    DateTime? createdAt,
  }) {
    return PostModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      username: username ?? this.username,
      userAvatarUrl: userAvatarUrl ?? this.userAvatarUrl,
      mediaType: mediaType ?? this.mediaType,
      mediaUrl: mediaUrl ?? this.mediaUrl,
      caption: caption ?? this.caption,
      likes: likes ?? this.likes,
      isLiked: isLiked ?? this.isLiked,
      comments: comments ?? this.comments,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is PostModel && other.id == id;

  @override
  int get hashCode => id.hashCode;
}
