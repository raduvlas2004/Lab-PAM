import 'dart:convert';
import 'dart:io';
import '../domain/entities.dart';
import '../domain/fitness_repository.dart';

class FitnessApiRepository implements FitnessRepository {
  final HttpClient client;
  final Uri baseUri;
  FitnessApiRepository({HttpClient? client, Uri? baseUri})
      : client = client ?? HttpClient(), baseUri = baseUri ?? Uri.parse('https://test-api-jlbn.onrender.com/lab2026/v3/');
  Future<Map<String, dynamic>> _get(String path) async {
    final request = await client.getUrl(baseUri.resolve(path)).timeout(const Duration(seconds: 30));
    request.headers.set(HttpHeaders.acceptHeader, 'application/json');
    final response = await request.close().timeout(const Duration(seconds: 30));
    if (response.statusCode != HttpStatus.ok) {
      await response.drain<void>();
      throw HttpException('HTTP ${response.statusCode}');
    }
    final body = await utf8.decoder.bind(response).join().timeout(const Duration(seconds: 30));
    final decoded = jsonDecode(body);
    if (decoded is! Map<String, dynamic>) throw const FormatException('Invalid JSON');
    return decoded;
  }
  @override
  Future<FitnessData> loadFeed() async => FeedDto.fromJson(await _get('feed')).toEntity();
  @override
  Future<GymDetails> loadDetails() async => GymDetailsDto.fromJson(await _get('feed/details')).toEntity();
}
class FeedDto {
  final Map<String, dynamic> json;
  const FeedDto.fromJson(this.json);
  FitnessData toEntity() {
    final workouts = json['workoutPrograms'] as Map<String, dynamic>;
    final programs = (workouts['items'] as List).map((raw) {
      final item = raw as Map<String, dynamic>;
      final title = item['title'] as String;
      final lower = title.toLowerCase();
      return Program(id: item['id'] as String, title: title, imageUrl: item['imageUrl'] as String,
        category: lower.contains('yoga') ? 'yoga' : lower.contains('cardio') ? 'cardio' : 'strength',
        calories: (item['calories'] as num).toInt(), minutes: (item['durationMinutes'] as num).toInt(), isPro: item['isPro'] as bool);
    }).toList();
    return FitnessData(home: json, programs: programs);
  }
}
class GymDetailsDto {
  final Map<String, dynamic> json;
  const GymDetailsDto.fromJson(this.json);
  GymDetails toEntity() => GymDetails(json['gym'] as Map<String, dynamic>);
}
