part of 'pomodoro_cubit.dart';

class PomodoroState extends Equatable {
  final PomodoroPhase phase;
  final TimerStatus status;
  final int remainingSeconds;
  final int completedFocusSessions;
  final DateTime? sessionStartTime;

  const PomodoroState({
    required this.phase,
    required this.status,
    required this.remainingSeconds,
    required this.completedFocusSessions,
    required this.sessionStartTime,
  });

  factory PomodoroState.initial({int focusDurationSeconds = 25}) {
    // factory PomodoroState.initial({int focusDurationSeconds = 25 * 60}) {
    return PomodoroState(
      phase: PomodoroPhase.focus,
      status: TimerStatus.idle,
      remainingSeconds: focusDurationSeconds,
      completedFocusSessions: 0,
      sessionStartTime: null,
    );
  }

  PomodoroState copyWith({
    PomodoroPhase? phase,
    TimerStatus? status,
    int? remainingSeconds,
    int? completedFocusSessions,
    DateTime? sessionStartTime,
  }) {
    return PomodoroState(
      phase: phase ?? this.phase,
      status: status ?? this.status,
      remainingSeconds: remainingSeconds ?? this.remainingSeconds,
      completedFocusSessions: completedFocusSessions ?? this.completedFocusSessions,
      sessionStartTime: sessionStartTime,
    );
  }

  @override
  List<Object?> get props => [phase, status, remainingSeconds, completedFocusSessions, sessionStartTime];
}
