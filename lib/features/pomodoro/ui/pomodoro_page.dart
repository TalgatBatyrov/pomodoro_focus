import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pomodoro_focus/core/constants/pomodoro_phase.dart';
import 'package:pomodoro_focus/features/pomodoro/ui/widgets/controls.dart';
import 'package:pomodoro_focus/features/pomodoro/ui/widgets/phase_title.dart';
import 'package:pomodoro_focus/features/pomodoro/ui/widgets/timer_text.dart';

import '../cubit/pomodoro_cubit.dart';

class PomodoroPage extends StatelessWidget {
  const PomodoroPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<PomodoroCubit, PomodoroState>(
        builder: (context, state) {
          final color = _phaseColor(state.phase);

          return AnimatedContainer(
            duration: const Duration(milliseconds: 400),
            curve: Curves.easeInOut,
            color: color.withOpacity(0.12),
            alignment: Alignment.center,
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: SafeArea(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  PhaseTitle(phase: state.phase),
                  const SizedBox(height: 32),
                  TimerText(seconds: state.remainingSeconds),
                  const SizedBox(height: 48),
                  Controls(state: state),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Color _phaseColor(PomodoroPhase phase) {
    switch (phase) {
      case PomodoroPhase.focus:
        return Colors.green;
      case PomodoroPhase.shortBreak:
        return Colors.blue;
      case PomodoroPhase.longBreak:
        return Colors.purple;
    }
  }
}
