class Program {
  final String id, title, imageUrl, category;
  final int calories, minutes;
  final bool isPro;
  const Program({required this.id, required this.title, required this.imageUrl, required this.category, required this.calories, required this.minutes, required this.isPro});
}
class FitnessData {
  final Map<String, dynamic> home;
  final List<Program> programs;
  const FitnessData({required this.home, required this.programs});
}
class GymDetails {
  final Map<String, dynamic> gym;
  const GymDetails(this.gym);
}
