// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$SearchStore on _SearchStore, Store {
  Computed<bool>? _$hasQueryComputed;

  @override
  bool get hasQuery => (_$hasQueryComputed ??= Computed<bool>(
    () => super.hasQuery,
    name: '_SearchStore.hasQuery',
  )).value;

  late final _$queryAtom = Atom(name: '_SearchStore.query', context: context);

  @override
  String get query {
    _$queryAtom.reportRead();
    return super.query;
  }

  @override
  set query(String value) {
    _$queryAtom.reportWrite(value, super.query, () {
      super.query = value;
    });
  }

  late final _$exploreAtom = Atom(
    name: '_SearchStore.explore',
    context: context,
  );

  @override
  ObservableList<PostModel> get explore {
    _$exploreAtom.reportRead();
    return super.explore;
  }

  @override
  set explore(ObservableList<PostModel> value) {
    _$exploreAtom.reportWrite(value, super.explore, () {
      super.explore = value;
    });
  }

  late final _$postResultsAtom = Atom(
    name: '_SearchStore.postResults',
    context: context,
  );

  @override
  ObservableList<PostModel> get postResults {
    _$postResultsAtom.reportRead();
    return super.postResults;
  }

  @override
  set postResults(ObservableList<PostModel> value) {
    _$postResultsAtom.reportWrite(value, super.postResults, () {
      super.postResults = value;
    });
  }

  late final _$userResultsAtom = Atom(
    name: '_SearchStore.userResults',
    context: context,
  );

  @override
  ObservableList<UserModel> get userResults {
    _$userResultsAtom.reportRead();
    return super.userResults;
  }

  @override
  set userResults(ObservableList<UserModel> value) {
    _$userResultsAtom.reportWrite(value, super.userResults, () {
      super.userResults = value;
    });
  }

  late final _$_SearchStoreActionController = ActionController(
    name: '_SearchStore',
    context: context,
  );

  @override
  void _loadExplore() {
    final _$actionInfo = _$_SearchStoreActionController.startAction(
      name: '_SearchStore._loadExplore',
    );
    try {
      return super._loadExplore();
    } finally {
      _$_SearchStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void search(String q) {
    final _$actionInfo = _$_SearchStoreActionController.startAction(
      name: '_SearchStore.search',
    );
    try {
      return super.search(q);
    } finally {
      _$_SearchStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void clear() {
    final _$actionInfo = _$_SearchStoreActionController.startAction(
      name: '_SearchStore.clear',
    );
    try {
      return super.clear();
    } finally {
      _$_SearchStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
query: ${query},
explore: ${explore},
postResults: ${postResults},
userResults: ${userResults},
hasQuery: ${hasQuery}
    ''';
  }
}
