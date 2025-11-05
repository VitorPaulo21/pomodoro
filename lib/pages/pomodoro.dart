import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:pomodoro/components/animated_app_bar.dart';
import 'package:pomodoro/components/cronometro.dart';
import 'package:pomodoro/components/entrada_tempo.dart';
import 'package:pomodoro/locator.dart';
import 'package:pomodoro/store/pomodoro.store.dart';

class Pomodoro extends StatelessWidget {
  const Pomodoro({super.key});

  @override
  Widget build(BuildContext context) {
    final PomodoroStore store = sl.get();

    return Observer(
      builder: (context) {
        return Scaffold(
          appBar: AnimatedAppBar(),
          body: SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(child: Cronometro()),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    EntradaTempo(
                      titulo: "Trabalho",
                      valor: store.tempoTrabalho,
                      increment: store.incrTempoTrabalho,
                      decrement: store.decrTempoTrabalho,
                      isEnabled: !store.isRunning || !store.isOnTrabalho,
                      buttonCollor: Colors.red,
                    ),
                    EntradaTempo(
                      titulo: "Descanso",
                      valor: store.tempoDescanso,
                      increment: store.incrTempoDescanso,
                      decrement: store.decrTempoDescanso,
                      isEnabled: !store.isRunning || store.isOnTrabalho,
                      buttonCollor: Colors.green,
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
