import 'package:flutter/material.dart';
import '../data/search_repository.dart';
import '../../feed/domain/post_model.dart';
import '../../profile/domain/user_model.dart';

class SearchProvider extends ChangeNotifier {
  final SearchRepository _repository;

  SearchProvider(this._repository) {
    _explore = _repository.getExplore();
  }

  String _query = '';
  List<PostModel> _explore = [];
  List<PostModel> _postResults = [];
  List<UserModel> _userResults = [];

  String get query => _query;
  List<PostModel> get explore => _explore;
  List<PostModel> get postResults => _postResults;
  List<UserModel> get userResults => _userResults;

  /// True quando há uma busca ativa
  bool get hasQuery => _query.isNotEmpty;

  void search(String query) {
    _query = query;
    _postResults = _repository.searchPosts(query);
    _userResults = _repository.searchUsers(query);
    notifyListeners();
  }

  void clear() {
    _query = '';
    _postResults = [];
    _userResults = [];
    notifyListeners();
  }
}
