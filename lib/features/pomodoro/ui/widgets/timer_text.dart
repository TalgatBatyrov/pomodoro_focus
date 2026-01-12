import 'package:flutter/material.dart';

class TimerText extends StatelessWidget {
  final int seconds;

  const TimerText({super.key, required this.seconds});

  @override
  Widget build(BuildContext context) {
    final minutes = (seconds ~/ 60).toString().padLeft(2, '0');
    final secs = (seconds % 60).toString().padLeft(2, '0');

    return Text(
      '$minutes:$secs',
      style: Theme.of(context).textTheme.displayLarge?.copyWith(fontWeight: FontWeight.w600),
    );
  }
}
