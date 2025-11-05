import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:gap/gap.dart';
import 'package:pomodoro/components/cronometro_botao.dart';
import 'package:pomodoro/locator.dart';
import 'package:pomodoro/store/pomodoro.store.dart';

class Cronometro extends StatelessWidget {
  const Cronometro({super.key});

  @override
  Widget build(BuildContext context) {
    final PomodoroStore store = sl.get();

    return Observer(
      builder: (_) {
        return AnimatedContainer(
          duration: Duration(milliseconds: 500),
          padding: EdgeInsets.all(20),
          color: store.isOnTrabalho ? Colors.red : Colors.green,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              FittedBox(
                child: Text(
                  "Hora de ${store.isOnTrabalho ? "Trabalhar" : "Descansar"}",
                  style: TextStyle(color: Colors.white, fontSize: 40),
                ),
              ),
              FittedBox(
                child: Text(
                  "${store.minutos.toString().padLeft(2, "0")}:${store.segundos.toString().padLeft(2, "0")}",
                  style: TextStyle(color: Colors.white, fontSize: 120),
                ),
              ),
              Gap(15),
              FittedBox(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CronometroBotao(
                      text: "Iniciar",
                      icon: Icons.play_arrow,
                      onPress: store.isRunning ? null : store.start,
                    ),
                    Gap(15),
                    CronometroBotao(
                      text: "Reiniciar",
                      icon: Icons.replay,
                      onPress: store.reestart,
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
