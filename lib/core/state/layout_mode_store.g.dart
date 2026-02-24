// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'layout_mode_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$LayoutModeStore on _LayoutModeStore, Store {
  Computed<bool>? _$isInstagramComputed;

  @override
  bool get isInstagram => (_$isInstagramComputed ??= Computed<bool>(
    () => super.isInstagram,
    name: '_LayoutModeStore.isInstagram',
  )).value;
  Computed<bool>? _$isTikTokComputed;

  @override
  bool get isTikTok => (_$isTikTokComputed ??= Computed<bool>(
    () => super.isTikTok,
    name: '_LayoutModeStore.isTikTok',
  )).value;

  late final _$modeAtom = Atom(name: '_LayoutModeStore.mode', context: context);

  @override
  AppMode get mode {
    _$modeAtom.reportRead();
    return super.mode;
  }

  @override
  set mode(AppMode value) {
    _$modeAtom.reportWrite(value, super.mode, () {
      super.mode = value;
    });
  }

  late final _$_LayoutModeStoreActionController = ActionController(
    name: '_LayoutModeStore',
    context: context,
  );

  @override
  void toggle() {
    final _$actionInfo = _$_LayoutModeStoreActionController.startAction(
      name: '_LayoutModeStore.toggle',
    );
    try {
      return super.toggle();
    } finally {
      _$_LayoutModeStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setMode(AppMode m) {
    final _$actionInfo = _$_LayoutModeStoreActionController.startAction(
      name: '_LayoutModeStore.setMode',
    );
    try {
      return super.setMode(m);
    } finally {
      _$_LayoutModeStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
mode: ${mode},
isInstagram: ${isInstagram},
isTikTok: ${isTikTok}
    ''';
  }
}
