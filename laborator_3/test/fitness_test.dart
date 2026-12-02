import 'dart:convert';
import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:fitness_lab3/models/fitness_data.dart';
import 'package:fitness_lab3/state/fitness_cubit.dart';

void main() {
  late FitnessData data;
  setUp(() { data = FitnessData.fromJson(jsonDecode(File('assets/fitness.json').readAsStringSync()) as Map<String, dynamic>); });
  test('loads supplied V3 data', () {
    expect(data.programs.length, 3);
    expect(data.gym['name'], 'Mid City Gym Training');
  });
  test('search, category, favorites and sort combine correctly', () {
    final state = FitnessState(status: LoadStatus.success, data: data, query: 'training', filter: 'cardio');
    expect(state.visible.single.title, 'Cardio Training');
    expect(state.copy(query: 'missing').visible, isEmpty);
    expect(FitnessState(status: LoadStatus.success, data: data, favoritesOnly: true, favorites: const {'wp001'}).visible.single.title, 'Yoga');
    expect(FitnessState(status: LoadStatus.success, data: data, sort: ProgramSort.duration).visible.first.title, 'Cardio Training');
  });
}
