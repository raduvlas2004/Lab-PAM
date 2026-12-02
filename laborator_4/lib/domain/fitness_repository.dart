import 'entities.dart';
abstract interface class FitnessRepository {
  Future<FitnessData> loadFeed();
  Future<GymDetails> loadDetails();
}
class GetFitnessFeed {
  final FitnessRepository repository;
  const GetFitnessFeed(this.repository);
  Future<FitnessData> call() => repository.loadFeed();
}
class GetGymDetails {
  final FitnessRepository repository;
  const GetGymDetails(this.repository);
  Future<GymDetails> call() => repository.loadDetails();
}
