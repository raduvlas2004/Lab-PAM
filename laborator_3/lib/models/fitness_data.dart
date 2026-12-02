class Program {
  final String id, title, imageUrl, category;
  final int calories, minutes;
  final bool isPro;
  const Program({required this.id, required this.title, required this.imageUrl, required this.category, required this.calories, required this.minutes, required this.isPro});
  factory Program.fromJson(Map<String, dynamic> json) {
    final title = json['title'] as String;
    // The source has no category field: infer categories only from explicit titles.
    final category = title.toLowerCase().contains('yoga') ? 'yoga' : title.toLowerCase().contains('cardio') ? 'cardio' : 'strength';
    return Program(id: json['id'] as String, title: title, imageUrl: json['imageUrl'] as String, category: category, calories: json['calories'] as int, minutes: json['durationMinutes'] as int, isPro: json['isPro'] as bool);
  }
}

class FitnessData {
  final Map<String, dynamic> home, gym;
  final List<Program> programs;
  FitnessData.fromJson(Map<String, dynamic> json)
      : home = json['fitnessHomePage'] as Map<String, dynamic>,
        gym = (json['fitnessGymDetailsPage'] as Map<String, dynamic>)['gym'] as Map<String, dynamic>,
        programs = ((json['fitnessHomePage'] as Map<String, dynamic>)['workoutPrograms']['items'] as List).map((e) => Program.fromJson(e as Map<String, dynamic>)).toList();
}
