import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'data/fitness_repository.dart';
import 'state/fitness_cubit.dart';
import 'screens/home_screen.dart';

void main() => runApp(const FitnessApp());

class FitnessApp extends StatelessWidget {
  const FitnessApp({super.key});
  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => FitnessCubit(FitnessRepository())..load(),
    child: MaterialApp(debugShowCheckedModeBanner: false, title: 'Fitness V3', theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xff20c766)), scaffoldBackgroundColor: Colors.white, useMaterial3: true), home: const HomeScreen()),
  );
}
