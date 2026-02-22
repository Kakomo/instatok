/// Modelo de usuário — Dart puro, sem dependência de SM
class UserModel {
  final String id;
  final String name;
  final String username;
  final String avatarUrl;
  final String bio;
  final int followers;
  final int following;
  final bool isFollowing; // estado local: o usuário atual segue este perfil?

  const UserModel({
    required this.id,
    required this.name,
    required this.username,
    required this.avatarUrl,
    required this.bio,
    required this.followers,
    required this.following,
    this.isFollowing = false,
  });

  UserModel copyWith({
    String? id,
    String? name,
    String? username,
    String? avatarUrl,
    String? bio,
    int? followers,
    int? following,
    bool? isFollowing,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      username: username ?? this.username,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      bio: bio ?? this.bio,
      followers: followers ?? this.followers,
      following: following ?? this.following,
      isFollowing: isFollowing ?? this.isFollowing,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is UserModel && other.id == id;

  @override
  int get hashCode => id.hashCode;
}
