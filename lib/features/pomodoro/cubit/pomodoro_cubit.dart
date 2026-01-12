import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pomodoro_focus/core/constants/pomodoro_phase.dart';
import 'package:pomodoro_focus/core/constants/timer_status.dart';

part 'pomodoro_state.dart';

class PomodoroCubit extends Cubit<PomodoroState> {
  PomodoroCubit() : super(PomodoroState.initial());

  Timer? _timer;

  // === НАСТРОЙКИ ===
  static const int focusDuration = 25;
  static const int shortBreakDuration = 5;
  static const int longBreakDuration = 15;
  static const int sessionsBeforeLongBreak = 4;
  bool autoStartNextPhase = true;
  // static const int focusDuration = 25 * 60;
  // static const int shortBreakDuration = 5 * 60;
  // static const int longBreakDuration = 15 * 60;
  // static const int sessionsBeforeLongBreak = 4;

  // =======================
  // PUBLIC API
  // =======================

  void start() {
    if (state.status == TimerStatus.running) return;

    emit(state.copyWith(status: TimerStatus.running, sessionStartTime: state.sessionStartTime ?? DateTime.now()));

    _startTimer();
  }

  void pause() {
    if (state.status != TimerStatus.running) return;

    _timer?.cancel();
    emit(state.copyWith(status: TimerStatus.paused));
  }

  void resume() {
    if (state.status != TimerStatus.paused) return;

    emit(state.copyWith(status: TimerStatus.running));
    _startTimer();
  }

  void stop() {
    _timer?.cancel();

    emit(PomodoroState.initial(focusDurationSeconds: focusDuration));
  }

  // =======================
  // TIMER LOGIC
  // =======================

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => _tick());
  }

  void _tick() {
    if (state.status != TimerStatus.running) return;

    final newSeconds = state.remainingSeconds - 1;

    if (newSeconds <= 0) {
      _finishPhase();
    } else {
      emit(state.copyWith(remainingSeconds: newSeconds));
    }
  }

  void _finishPhase() {
    _timer?.cancel();

    PomodoroPhase nextPhase;
    int nextDuration;
    int completedFocus = state.completedFocusSessions;

    if (state.phase == PomodoroPhase.focus) {
      completedFocus += 1;

      final isLongBreak = completedFocus % sessionsBeforeLongBreak == 0;

      nextPhase = isLongBreak ? PomodoroPhase.longBreak : PomodoroPhase.shortBreak;

      nextDuration = isLongBreak ? longBreakDuration : shortBreakDuration;
    } else {
      nextPhase = PomodoroPhase.focus;
      nextDuration = focusDuration;
    }

    emit(
      state.copyWith(
        phase: nextPhase,
        status: TimerStatus.idle,
        remainingSeconds: nextDuration,
        completedFocusSessions: completedFocus,
        sessionStartTime: null,
      ),
    );

    if (autoStartNextPhase) {
      start();
    }
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
