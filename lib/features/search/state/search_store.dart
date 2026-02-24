import 'package:mobx/mobx.dart';
import '../data/search_repository.dart';
import '../../feed/domain/post_model.dart';
import '../../profile/domain/user_model.dart';

part 'search_store.g.dart';

/// Instância global do store
final searchStore = SearchStore(SearchRepository());

class SearchStore = _SearchStore with _$SearchStore;

abstract class _SearchStore with Store {
  final SearchRepository _repository;

  _SearchStore(this._repository) {
    _loadExplore();
  }

  @observable
  String query = '';

  @observable
  ObservableList<PostModel> explore = ObservableList<PostModel>();

  @observable
  ObservableList<PostModel> postResults = ObservableList<PostModel>();

  @observable
  ObservableList<UserModel> userResults = ObservableList<UserModel>();

  @computed
  bool get hasQuery => query.isNotEmpty;

  @action
  void _loadExplore() {
    explore = ObservableList.of(_repository.getExplore());
  }

  @action
  void search(String q) {
    query = q;
    postResults = ObservableList.of(_repository.searchPosts(q));
    userResults = ObservableList.of(_repository.searchUsers(q));
  }

  @action
  void clear() {
    query = '';
    postResults.clear();
    userResults.clear();
  }
}
