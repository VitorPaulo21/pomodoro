// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pomodoro.store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$PomodoroStore on _PomodoroStore, Store {
  late final _$isOnTrabalhoAtom = Atom(
    name: '_PomodoroStore.isOnTrabalho',
    context: context,
  );

  @override
  bool get isOnTrabalho {
    _$isOnTrabalhoAtom.reportRead();
    return super.isOnTrabalho;
  }

  @override
  set isOnTrabalho(bool value) {
    _$isOnTrabalhoAtom.reportWrite(value, super.isOnTrabalho, () {
      super.isOnTrabalho = value;
    });
  }

  late final _$isRunningAtom = Atom(
    name: '_PomodoroStore.isRunning',
    context: context,
  );

  @override
  bool get isRunning {
    _$isRunningAtom.reportRead();
    return super.isRunning;
  }

  @override
  set isRunning(bool value) {
    _$isRunningAtom.reportWrite(value, super.isRunning, () {
      super.isRunning = value;
    });
  }

  late final _$minutosAtom = Atom(
    name: '_PomodoroStore.minutos',
    context: context,
  );

  @override
  int get minutos {
    _$minutosAtom.reportRead();
    return super.minutos;
  }

  @override
  set minutos(int value) {
    _$minutosAtom.reportWrite(value, super.minutos, () {
      super.minutos = value;
    });
  }

  late final _$segundosAtom = Atom(
    name: '_PomodoroStore.segundos',
    context: context,
  );

  @override
  int get segundos {
    _$segundosAtom.reportRead();
    return super.segundos;
  }

  @override
  set segundos(int value) {
    _$segundosAtom.reportWrite(value, super.segundos, () {
      super.segundos = value;
    });
  }

  late final _$tempoTrabalhoAtom = Atom(
    name: '_PomodoroStore.tempoTrabalho',
    context: context,
  );

  @override
  int get tempoTrabalho {
    _$tempoTrabalhoAtom.reportRead();
    return super.tempoTrabalho;
  }

  @override
  set tempoTrabalho(int value) {
    _$tempoTrabalhoAtom.reportWrite(value, super.tempoTrabalho, () {
      super.tempoTrabalho = value;
    });
  }

  late final _$tempoDescansoAtom = Atom(
    name: '_PomodoroStore.tempoDescanso',
    context: context,
  );

  @override
  int get tempoDescanso {
    _$tempoDescansoAtom.reportRead();
    return super.tempoDescanso;
  }

  @override
  set tempoDescanso(int value) {
    _$tempoDescansoAtom.reportWrite(value, super.tempoDescanso, () {
      super.tempoDescanso = value;
    });
  }

  late final _$_PomodoroStoreActionController = ActionController(
    name: '_PomodoroStore',
    context: context,
  );

  @override
  void _timerCallback(Timer timer) {
    final _$actionInfo = _$_PomodoroStoreActionController.startAction(
      name: '_PomodoroStore._timerCallback',
    );
    try {
      return super._timerCallback(timer);
    } finally {
      _$_PomodoroStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void start() {
    final _$actionInfo = _$_PomodoroStoreActionController.startAction(
      name: '_PomodoroStore.start',
    );
    try {
      return super.start();
    } finally {
      _$_PomodoroStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void reestart() {
    final _$actionInfo = _$_PomodoroStoreActionController.startAction(
      name: '_PomodoroStore.reestart',
    );
    try {
      return super.reestart();
    } finally {
      _$_PomodoroStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void incrTempoTrabalho() {
    final _$actionInfo = _$_PomodoroStoreActionController.startAction(
      name: '_PomodoroStore.incrTempoTrabalho',
    );
    try {
      return super.incrTempoTrabalho();
    } finally {
      _$_PomodoroStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void decrTempoTrabalho() {
    final _$actionInfo = _$_PomodoroStoreActionController.startAction(
      name: '_PomodoroStore.decrTempoTrabalho',
    );
    try {
      return super.decrTempoTrabalho();
    } finally {
      _$_PomodoroStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void incrTempoDescanso() {
    final _$actionInfo = _$_PomodoroStoreActionController.startAction(
      name: '_PomodoroStore.incrTempoDescanso',
    );
    try {
      return super.incrTempoDescanso();
    } finally {
      _$_PomodoroStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void decrTempoDescanso() {
    final _$actionInfo = _$_PomodoroStoreActionController.startAction(
      name: '_PomodoroStore.decrTempoDescanso',
    );
    try {
      return super.decrTempoDescanso();
    } finally {
      _$_PomodoroStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
isOnTrabalho: ${isOnTrabalho},
isRunning: ${isRunning},
minutos: ${minutos},
segundos: ${segundos},
tempoTrabalho: ${tempoTrabalho},
tempoDescanso: ${tempoDescanso}
    ''';
  }
}
