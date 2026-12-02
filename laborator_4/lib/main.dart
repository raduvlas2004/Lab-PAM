import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'data/fitness_api.dart';
import 'domain/fitness_repository.dart';
import 'presentation/state/fitness_cubit.dart';
import 'presentation/screens/home_screen.dart';
void main() => runApp(const FitnessApp());
class FitnessApp extends StatelessWidget {
  const FitnessApp({super.key});
  @override
  Widget build(BuildContext context) {
    final repository = FitnessApiRepository();
    return RepositoryProvider<GetGymDetails>(
      create: (_) => GetGymDetails(repository),
      child: BlocProvider(
        create: (_) => FitnessCubit(GetFitnessFeed(repository))..load(),
        child: MaterialApp(debugShowCheckedModeBanner: false, title: 'Fitness Lab 4', theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xff20c766)), scaffoldBackgroundColor: Colors.white, useMaterial3: true), home: const HomeScreen()),
      ),
    );
  }
}
