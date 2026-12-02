import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../domain/fitness_repository.dart';
import '../../domain/entities.dart';

enum LoadStatus { loading, success, empty, error }
enum ProgramSort { original, name, duration, calories }

class FitnessState {
  final LoadStatus status;
  final FitnessData? data;
  final String query, filter, error;
  final ProgramSort sort;
  final Set<String> favorites;
  final bool favoritesOnly;
  const FitnessState({this.status = LoadStatus.loading, this.data, this.query = '', this.filter = 'all', this.error = '', this.sort = ProgramSort.original, this.favorites = const {}, this.favoritesOnly = false});
  FitnessState copy({LoadStatus? status, FitnessData? data, String? query, String? filter, String? error, ProgramSort? sort, Set<String>? favorites, bool? favoritesOnly}) => FitnessState(status: status ?? this.status, data: data ?? this.data, query: query ?? this.query, filter: filter ?? this.filter, error: error ?? this.error, sort: sort ?? this.sort, favorites: favorites ?? this.favorites, favoritesOnly: favoritesOnly ?? this.favoritesOnly);
  List<Program> get visible {
    final result = data!.programs.where((p) => p.title.toLowerCase().contains(query.trim().toLowerCase()) && (filter == 'all' || p.category == filter) && (!favoritesOnly || favorites.contains(p.id))).toList();
    switch (sort) {
      case ProgramSort.name: result.sort((a, b) => a.title.compareTo(b.title));
      case ProgramSort.duration: result.sort((a, b) => a.minutes.compareTo(b.minutes));
      case ProgramSort.calories: result.sort((a, b) => a.calories.compareTo(b.calories));
      case ProgramSort.original: break;
    }
    return result;
  }
}

class FitnessCubit extends Cubit<FitnessState> {
  final GetFitnessFeed getFeed;
  FitnessCubit(this.getFeed) : super(const FitnessState());
  Future<void> load() async {
    emit(state.copy(status: LoadStatus.loading));
    try {
      final data = await getFeed();
      final prefs = await SharedPreferences.getInstance();
      emit(state.copy(status: data.programs.isEmpty ? LoadStatus.empty : LoadStatus.success, data: data, favorites: prefs.getStringList('favorites')?.toSet() ?? {}));
    } catch (_) { emit(state.copy(status: LoadStatus.error, error: 'Nu s-au putut încărca datele. Verifică internetul și reîncearcă.')); }
  }
  void search(String q) => emit(state.copy(query: q));
  void filter(String f) => emit(state.copy(filter: f));
  void sort(ProgramSort s) => emit(state.copy(sort: s));
  void showFavorites(bool value) => emit(state.copy(favoritesOnly: value));
  Future<void> toggleFavorite(String id) async {
    final next = Set<String>.of(state.favorites);
    if (!next.add(id)) next.remove(id);
    emit(state.copy(favorites: next));
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('favorites', next.toList());
  }
}
