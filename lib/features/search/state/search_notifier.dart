import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/search_repository.dart';
import 'search_state.dart';

final searchRepositoryProvider = Provider<SearchRepository>((_) => SearchRepository());

final searchProvider = StateNotifierProvider<SearchNotifier, SearchState>(
  (ref) => SearchNotifier(ref.watch(searchRepositoryProvider)),
);

class SearchNotifier extends StateNotifier<SearchState> {
  final SearchRepository _repository;

  SearchNotifier(this._repository) : super(const SearchState()) {
    final explore = _repository.getExplore();
    state = state.copyWith(explore: explore);
  }

  void search(String query) {
    state = state.copyWith(
      query: query,
      postResults: _repository.searchPosts(query),
      userResults: _repository.searchUsers(query),
    );
  }

  void clear() {
    state = state.copyWith(
      query: '',
      postResults: [],
      userResults: [],
    );
  }
}
