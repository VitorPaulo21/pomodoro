import 'dart:async';

import 'package:mobx/mobx.dart';

part 'pomodoro.store.g.dart';

class PomodoroStore = _PomodoroStore with _$PomodoroStore;

abstract class _PomodoroStore with Store {
  Timer? timer;

  @observable
  bool isOnTrabalho = true;

  @observable
  bool isRunning = false;

  @observable
  int minutos = 2;

  @observable
  int segundos = 0;

  @observable
  int tempoTrabalho = 60;

  @observable
  int tempoDescanso = 15;

  @action
  void _timerCallback(final Timer timer) {
    if (minutos == 0 && segundos == 0) {
      isOnTrabalho = !isOnTrabalho;
      start();
      return;
    }

    if (segundos == 0) {
      minutos--;
      segundos = 59;
    } else {
      segundos--;
    }
  }

  @action
  void start() {
    timer?.cancel();
    isRunning = true;
    if (isOnTrabalho) {
      minutos = tempoTrabalho;
    } else {
      minutos = tempoDescanso;
    }
    segundos = 0;
    timer = Timer.periodic(Duration(seconds: 1), _timerCallback);
  }

  @action
  void reestart() {
    timer?.cancel();
    isRunning = false;
    isOnTrabalho = true;
    minutos = tempoTrabalho;
    segundos = 0;
  }

  @action
  void incrTempoTrabalho() {
    tempoTrabalho++;

    if (!isRunning && isOnTrabalho) {
      minutos = tempoTrabalho;
    }
  }

  @action
  void decrTempoTrabalho() {
    if (tempoTrabalho > 0) {
      tempoTrabalho--;
      if (!isRunning && isOnTrabalho) {
        minutos = tempoTrabalho;
      }
    }
  }

  @action
  void incrTempoDescanso() {
    tempoDescanso++;
    if (!isRunning && !isOnTrabalho) {
      minutos = tempoDescanso;
    }
  }

  @action
  void decrTempoDescanso() {
    if (tempoDescanso > 0) {
      tempoDescanso--;
      if (!isRunning && !isOnTrabalho) {
        minutos = tempoDescanso;
      }
    }
  }
}
