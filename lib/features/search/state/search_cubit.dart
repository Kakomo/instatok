import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/search_repository.dart';
import 'search_state.dart';

class SearchCubit extends Cubit<SearchState> {
  final SearchRepository _repository;

  SearchCubit(this._repository) : super(const SearchState()) {
    final explore = _repository.getExplore();
    emit(state.copyWith(explore: explore));
  }

  void search(String query) {
    emit(state.copyWith(
      query: query,
      postResults: _repository.searchPosts(query),
      userResults: _repository.searchUsers(query),
    ));
  }

  void clear() {
    emit(state.copyWith(
      query: '',
      postResults: [],
      userResults: [],
    ));
  }
}
