import 'package:flutter/material.dart';
import 'package:mobx/mobx.dart';
import 'package:pomodoro/locator.dart';
import 'package:pomodoro/store/pomodoro.store.dart';

class AnimatedAppBar extends StatefulWidget implements PreferredSizeWidget {
  const AnimatedAppBar({super.key});

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
  @override
  State<AnimatedAppBar> createState() => _AnimatedAppBarState();
}

class _AnimatedAppBarState extends State<AnimatedAppBar>
    with SingleTickerProviderStateMixin {
  late final PomodoroStore store;
  late final ReactionDisposer disposer;
  late final AnimationController _controller;
  late final Animation<double> _r;
  late final Animation<double> _g;
  late final Animation<double> _b;

  @override
  void initState() {
    super.initState();
    store = sl.get();
    final Color red = Colors.red;
    final Color green = Colors.green;
    _controller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 500),
    );
    _r = Tween(begin: red.r, end: green.r).animate(_controller);
    _g = Tween(begin: red.g, end: green.g).animate(_controller);
    _b = Tween(begin: red.b, end: green.b).animate(_controller);

    disposer = reaction<bool>((_) => store.isOnTrabalho, (isOnTrabalho) {
      if (isOnTrabalho) {
        _controller.reverse();
      } else {
        _controller.forward();
      }
    });
  }

  @override
  void dispose() {
    disposer();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return AppBar(
          backgroundColor: Color.from(
            alpha: 1,
            red: _r.value,
            green: _g.value,
            blue: _b.value,
          ),
        );
      },
    );
  }
}
