import 'package:get/get.dart';
import '../data/search_repository.dart';
import '../../feed/domain/post_model.dart';
import '../../profile/domain/user_model.dart';

/// Renomeado para AppSearchController para evitar conflito com
/// o SearchController do Flutter (material.dart).
class AppSearchController extends GetxController {
  final SearchRepository _repository;
  AppSearchController(this._repository);

  final query = ''.obs;
  final explore = <PostModel>[].obs;
  final postResults = <PostModel>[].obs;
  final userResults = <UserModel>[].obs;

  bool get hasQuery => query.value.isNotEmpty;

  @override
  void onInit() {
    super.onInit();
    explore.value = _repository.getExplore();
  }

  void search(String q) {
    query.value = q;
    postResults.value = _repository.searchPosts(q);
    userResults.value = _repository.searchUsers(q);
  }

  void clear() {
    query.value = '';
    postResults.clear();
    userResults.clear();
  }
}
