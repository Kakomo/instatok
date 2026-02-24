// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'feed_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$FeedStore on _FeedStore, Store {
  late final _$postsAtom = Atom(name: '_FeedStore.posts', context: context);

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
    name: '_FeedStore.isLoading',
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

  late final _$_FeedStoreActionController = ActionController(
    name: '_FeedStore',
    context: context,
  );

  @override
  void _load() {
    final _$actionInfo = _$_FeedStoreActionController.startAction(
      name: '_FeedStore._load',
    );
    try {
      return super._load();
    } finally {
      _$_FeedStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void toggleLike(String postId) {
    final _$actionInfo = _$_FeedStoreActionController.startAction(
      name: '_FeedStore.toggleLike',
    );
    try {
      return super.toggleLike(postId);
    } finally {
      _$_FeedStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void updatePost(PostModel updated) {
    final _$actionInfo = _$_FeedStoreActionController.startAction(
      name: '_FeedStore.updatePost',
    );
    try {
      return super.updatePost(updated);
    } finally {
      _$_FeedStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
posts: ${posts},
isLoading: ${isLoading}
    ''';
  }
}
