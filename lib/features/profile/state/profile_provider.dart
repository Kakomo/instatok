import 'package:flutter/material.dart';
import '../data/profile_repository.dart';
import '../../feed/domain/post_model.dart';
import '../domain/user_model.dart';

class ProfileProvider extends ChangeNotifier {
  final ProfileRepository _repository;

  ProfileProvider(this._repository) {
    _loadCurrentUser();
  }

  UserModel? _currentUser;
  UserModel? _viewedUser;
  List<PostModel> _posts = [];
  bool _isLoading = false;

  UserModel? get currentUser => _currentUser;
  UserModel? get viewedUser => _viewedUser;
  List<PostModel> get posts => _posts;
  bool get isLoading => _isLoading;

  void _loadCurrentUser() {
    _currentUser = _repository.getCurrentUser();
    _viewedUser = _currentUser;
    _posts = _repository.getPostsByUser(_currentUser!.id);
    notifyListeners();
  }

  /// Carrega perfil de outro usuário
  void loadUser(String userId) {
    _isLoading = true;
    notifyListeners();

    _viewedUser = _repository.getUserById(userId) ?? _currentUser;
    _posts = _repository.getPostsByUser(userId);
    _isLoading = false;
    notifyListeners();
  }

  void toggleFollow() {
    if (_viewedUser == null) return;
    _viewedUser = _repository.toggleFollow(_viewedUser!);
    notifyListeners();
  }
}
