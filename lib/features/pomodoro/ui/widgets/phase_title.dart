import 'package:flutter/material.dart';
import 'package:pomodoro_focus/core/constants/pomodoro_phase.dart';

class PhaseTitle extends StatelessWidget {
  final PomodoroPhase phase;

  const PhaseTitle({super.key, required this.phase});

  @override
  Widget build(BuildContext context) {
    String text;

    switch (phase) {
      case PomodoroPhase.focus:
        text = 'FOCUS';
        break;
      case PomodoroPhase.shortBreak:
        text = 'SHORT BREAK';
        break;
      case PomodoroPhase.longBreak:
        text = 'LONG BREAK';
        break;
    }

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 300),
      child: Text(
        text,
        key: ValueKey(text),
        style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold, letterSpacing: 2),
      ),
    );
  }
}
