import 'package:flutter_test/flutter_test.dart';
import 'package:fitness_lab4/data/fitness_api.dart';
import 'dart:io';
import 'dart:convert';
void main() {
  test('deserializes feed data', () {
    final data = FeedDto.fromJson({'header': {}, 'workoutPrograms': {'items': [
      {'id': '1', 'title': 'Yoga', 'imageUrl': 'https://example.com/yoga.jpg', 'calories': 210, 'durationMinutes': 120, 'isPro': false}
    ]}}).toEntity();
    expect(data.programs.single.category, 'yoga');
    expect(data.programs.single.minutes, 120);
  });
  test('deserializes details', () {
    expect(GymDetailsDto.fromJson({'gym': {'name': 'Gym'}}).toEntity().gym['name'], 'Gym');
  });
  test('uses both HTTP endpoints and reports server failures', () async {
    final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    server.listen((request) async {
      if (request.uri.path == '/feed') {
        request.response.write(jsonEncode({'workoutPrograms': {'items': []}}));
      } else if (request.uri.path == '/feed/details') {
        request.response.write(jsonEncode({'gym': {'name': 'Test gym'}}));
      } else {
        request.response.statusCode = 500;
      }
      await request.response.close();
    });
    final client = HttpClient();
    final api = FitnessApiRepository(client: client, baseUri: Uri.parse('http://127.0.0.1:${server.port}/'));
    expect((await api.loadFeed()).programs, isEmpty);
    expect((await api.loadDetails()).gym['name'], 'Test gym');
    final failing = FitnessApiRepository(client: client, baseUri: Uri.parse('http://127.0.0.1:${server.port}/missing/'));
    await expectLater(failing.loadFeed(), throwsA(isA<HttpException>()));
    client.close(force: true);
    await server.close(force: true);
  });
}
