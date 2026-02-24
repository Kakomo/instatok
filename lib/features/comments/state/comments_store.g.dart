// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'comments_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$CommentsStore on _CommentsStore, Store {
  late final _$postAtom = Atom(name: '_CommentsStore.post', context: context);

  @override
  PostModel? get post {
    _$postAtom.reportRead();
    return super.post;
  }

  @override
  set post(PostModel? value) {
    _$postAtom.reportWrite(value, super.post, () {
      super.post = value;
    });
  }

  late final _$commentsAtom = Atom(
    name: '_CommentsStore.comments',
    context: context,
  );

  @override
  ObservableList<CommentModel> get comments {
    _$commentsAtom.reportRead();
    return super.comments;
  }

  @override
  set comments(ObservableList<CommentModel> value) {
    _$commentsAtom.reportWrite(value, super.comments, () {
      super.comments = value;
    });
  }

  late final _$_CommentsStoreActionController = ActionController(
    name: '_CommentsStore',
    context: context,
  );

  @override
  void loadPost(PostModel p) {
    final _$actionInfo = _$_CommentsStoreActionController.startAction(
      name: '_CommentsStore.loadPost',
    );
    try {
      return super.loadPost(p);
    } finally {
      _$_CommentsStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  PostModel? addComment({
    required String userId,
    required String username,
    required String text,
  }) {
    final _$actionInfo = _$_CommentsStoreActionController.startAction(
      name: '_CommentsStore.addComment',
    );
    try {
      return super.addComment(userId: userId, username: username, text: text);
    } finally {
      _$_CommentsStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
post: ${post},
comments: ${comments}
    ''';
  }
}
