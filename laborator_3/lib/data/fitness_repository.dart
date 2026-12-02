import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/fitness_data.dart';

class FitnessRepository {
  final AssetBundle bundle;
  FitnessRepository({AssetBundle? bundle}) : bundle = bundle ?? rootBundle;
  Future<FitnessData> load() async {
    final text = await bundle.loadString('assets/fitness.json');
    return FitnessData.fromJson(jsonDecode(text) as Map<String, dynamic>);
  }
}
