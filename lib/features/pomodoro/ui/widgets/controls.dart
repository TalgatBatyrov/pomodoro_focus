import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pomodoro_focus/core/constants/timer_status.dart';
import 'package:pomodoro_focus/features/pomodoro/cubit/pomodoro_cubit.dart';
import 'package:pomodoro_focus/features/pomodoro/ui/widgets/main_button.dart';

class Controls extends StatelessWidget {
  final PomodoroState state;

  const Controls({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<PomodoroCubit>();

    switch (state.status) {
      case TimerStatus.idle:
        return MainButton(
          text: 'Start',
          onPressed: () {
            HapticFeedback.lightImpact();
            cubit.start();
          },
        );

      case TimerStatus.running:
        return MainButton(
          text: 'Pause',
          onPressed: () {
            HapticFeedback.lightImpact();
            cubit.pause();
          },
        );

      case TimerStatus.paused:
        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            MainButton(
              text: 'Resume',
              onPressed: () {
                HapticFeedback.lightImpact();
                cubit.resume();
              },
            ),
            const SizedBox(width: 16),
            MainButton(
              text: 'Stop',
              onPressed: () {
                HapticFeedback.mediumImpact();
                cubit.stop();
              },
              isSecondary: true,
            ),
          ],
        );
      case TimerStatus.finished:
        // TODO: Handle this case.
        throw UnimplementedError();
    }
  }
}
