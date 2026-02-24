// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$ProfileStore on _ProfileStore, Store {
  late final _$currentUserAtom = Atom(
    name: '_ProfileStore.currentUser',
    context: context,
  );

  @override
  UserModel? get currentUser {
    _$currentUserAtom.reportRead();
    return super.currentUser;
  }

  @override
  set currentUser(UserModel? value) {
    _$currentUserAtom.reportWrite(value, super.currentUser, () {
      super.currentUser = value;
    });
  }

  late final _$viewedUserAtom = Atom(
    name: '_ProfileStore.viewedUser',
    context: context,
  );

  @override
  UserModel? get viewedUser {
    _$viewedUserAtom.reportRead();
    return super.viewedUser;
  }

  @override
  set viewedUser(UserModel? value) {
    _$viewedUserAtom.reportWrite(value, super.viewedUser, () {
      super.viewedUser = value;
    });
  }

  late final _$postsAtom = Atom(name: '_ProfileStore.posts', context: context);

  @override
  ObservableList<PostModel> get posts {
    _$postsAtom.reportRead();
    return super.posts;
  }

  @override
  set posts(ObservableList<PostModel> value) {
    _$postsAtom.reportWrite(value, super.posts, () {
      super.posts = value;
    });
  }

  late final _$isLoadingAtom = Atom(
    name: '_ProfileStore.isLoading',
    context: context,
  );

  @override
  bool get isLoading {
    _$isLoadingAtom.reportRead();
    return super.isLoading;
  }

  @override
  set isLoading(bool value) {
    _$isLoadingAtom.reportWrite(value, super.isLoading, () {
      super.isLoading = value;
    });
  }

  late final _$_ProfileStoreActionController = ActionController(
    name: '_ProfileStore',
    context: context,
  );

  @override
  void _loadCurrentUser() {
    final _$actionInfo = _$_ProfileStoreActionController.startAction(
      name: '_ProfileStore._loadCurrentUser',
    );
    try {
      return super._loadCurrentUser();
    } finally {
      _$_ProfileStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void loadUser(String userId) {
    final _$actionInfo = _$_ProfileStoreActionController.startAction(
      name: '_ProfileStore.loadUser',
    );
    try {
      return super.loadUser(userId);
    } finally {
      _$_ProfileStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void toggleFollow() {
    final _$actionInfo = _$_ProfileStoreActionController.startAction(
      name: '_ProfileStore.toggleFollow',
    );
    try {
      return super.toggleFollow();
    } finally {
      _$_ProfileStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
currentUser: ${currentUser},
viewedUser: ${viewedUser},
posts: ${posts},
isLoading: ${isLoading}
    ''';
  }
}
