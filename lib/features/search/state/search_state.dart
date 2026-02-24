import '../../feed/domain/post_model.dart';
import '../../profile/domain/user_model.dart';

class SearchState {
  final String query;
  final List<PostModel> explore;
  final List<PostModel> postResults;
  final List<UserModel> userResults;

  const SearchState({
    this.query = '',
    this.explore = const [],
    this.postResults = const [],
    this.userResults = const [],
  });

  bool get hasQuery => query.isNotEmpty;

  SearchState copyWith({
    String? query,
    List<PostModel>? explore,
    List<PostModel>? postResults,
    List<UserModel>? userResults,
  }) {
    return SearchState(
      query: query ?? this.query,
      explore: explore ?? this.explore,
      postResults: postResults ?? this.postResults,
      userResults: userResults ?? this.userResults,
    );
  }
}
