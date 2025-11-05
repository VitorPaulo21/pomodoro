import 'package:get_it/get_it.dart';
import 'package:pomodoro/store/pomodoro.store.dart';

final sl = GetIt.instance;

void setupLocator() {
  sl.registerSingleton<PomodoroStore>(PomodoroStore());
}
