import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pomodoro_focus/features/pomodoro/cubit/pomodoro_cubit.dart';
import 'package:pomodoro_focus/features/pomodoro/ui/pomodoro_page.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => PomodoroCubit(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Pomodoro Focus',
        theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.redAccent), useMaterial3: true),
        home: const PomodoroPage(),
      ),
    );
  }
}
