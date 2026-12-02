import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../state/fitness_cubit.dart';
import '../widgets/workout_card.dart';
import 'details_screen.dart';

const green = Color(0xff20c766);

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(body: SafeArea(child: BlocBuilder<FitnessCubit, FitnessState>(builder: (context, state) {
    if (state.status == LoadStatus.loading) return const Center(child: CircularProgressIndicator());
    if (state.status == LoadStatus.error) return Center(child: Column(mainAxisSize: MainAxisSize.min, children: [Text(state.error), TextButton(onPressed: () => context.read<FitnessCubit>().load(), child: const Text('Reîncearcă'))]));
    if (state.status == LoadStatus.empty) return const Center(child: Text('Nu există programe disponibile.'));
    final data = state.data!;
    final home = data.home;
    final header = home['header'] as Map;
    final challenge = home['todaysChallenge'] as Map;
    final plans = home['featuredPlans'] as List;
    final filters = (home['workoutPrograms'] as Map)['filters'] as List;
    final cubit = context.read<FitnessCubit>();
    return CustomScrollView(slivers: [SliverPadding(padding: const EdgeInsets.fromLTRB(20, 14, 20, 24), sliver: SliverList.list(children: [
      Row(children: [Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(header['date'] as String, style: const TextStyle(color: Colors.grey, fontSize: 12)), const SizedBox(height: 4), Text(header['greeting'] as String, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20))])), const CircleAvatar(backgroundColor: Color(0xfff7f7f7), child: Icon(Icons.notifications_none, color: Colors.black))]),
      const SizedBox(height: 20),
      Container(padding: const EdgeInsets.all(18), decoration: BoxDecoration(color: const Color(0xff101115), borderRadius: BorderRadius.circular(12)), child: Row(children: [Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(challenge['title'] as String, style: const TextStyle(color: Colors.white60, fontSize: 12)), const SizedBox(height: 5), Text(challenge['activity'] as String, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 17))])), Stack(alignment: Alignment.center, children: [SizedBox(width: 45, height: 45, child: CircularProgressIndicator(value: (challenge['progress'] as num).toDouble(), color: green, backgroundColor: Colors.white24, strokeWidth: 4)), Text('${challenge['completed']}/${challenge['total']}', style: const TextStyle(color: Colors.white, fontSize: 10))])])),
      const SizedBox(height: 22), const _Section('Featured Plan'), const SizedBox(height: 12),
      SizedBox(height: 145, child: ListView.separated(scrollDirection: Axis.horizontal, itemCount: plans.length, separatorBuilder: (_, _) => const SizedBox(width: 12), itemBuilder: (_, i) { final plan = plans[i] as Map; return InkWell(onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DetailsScreen(gym: data.gym))), child: ClipRRect(borderRadius: BorderRadius.circular(12), child: SizedBox(width: 295, child: Stack(fit: StackFit.expand, children: [Image.network(plan['imageUrl'] as String, fit: BoxFit.cover, errorBuilder: (_, _, _) => Container(color: const Color(0xff202831), child: const Align(alignment: Alignment.centerRight, child: Icon(Icons.fitness_center, size: 65, color: Colors.white24)))), const DecoratedBox(decoration: BoxDecoration(gradient: LinearGradient(colors: [Colors.black87, Colors.transparent]))), Padding(padding: const EdgeInsets.all(16), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(plan['title'] as String, style: const TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.bold)), const SizedBox(height: 6), Text('${plan['duration']}  •  ${plan['frequency']}', style: const TextStyle(color: Colors.white70, fontSize: 11)), const Spacer(), DecoratedBox(decoration: BoxDecoration(color: green, borderRadius: BorderRadius.circular(7)), child: Padding(padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8), child: Text(plan['actionLabel'] as String, style: const TextStyle(color: Colors.white, fontSize: 12))))]))])))); })),
      const SizedBox(height: 24), const _Section('Workout Programs'), const SizedBox(height: 12),
      TextField(onChanged: cubit.search, decoration: InputDecoration(hintText: 'Caută un antrenament', prefixIcon: const Icon(Icons.search), border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)), isDense: true)),
      const SizedBox(height: 10), Row(children: [Expanded(child: SingleChildScrollView(scrollDirection: Axis.horizontal, child: Row(children: filters.map((e) { final id = e['id'] as String; return Padding(padding: const EdgeInsets.only(right: 6), child: ChoiceChip(label: Text(e['name'] as String), selected: state.filter == id, selectedColor: green, labelStyle: TextStyle(color: state.filter == id ? Colors.white : Colors.black54, fontSize: 11), onSelected: (_) => cubit.filter(id))); }).toList()))), PopupMenuButton<ProgramSort>(tooltip: 'Sortează', initialValue: state.sort, onSelected: cubit.sort, itemBuilder: (_) => const [PopupMenuItem(value: ProgramSort.original, child: Text('Ordinea inițială')), PopupMenuItem(value: ProgramSort.name, child: Text('Nume')), PopupMenuItem(value: ProgramSort.duration, child: Text('Durată')), PopupMenuItem(value: ProgramSort.calories, child: Text('Calorii'))], icon: const Icon(Icons.sort)), IconButton(onPressed: () => cubit.showFavorites(!state.favoritesOnly), tooltip: 'Favorite', icon: Icon(state.favoritesOnly ? Icons.favorite : Icons.favorite_border, color: state.favoritesOnly ? green : Colors.black54))]),
      const SizedBox(height: 12),
      if (state.visible.isEmpty) const Padding(padding: EdgeInsets.symmetric(vertical: 36), child: Center(child: Text('Nu am găsit programe pentru selecția ta.'))) else GridView.builder(shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: .8), itemCount: state.visible.length, itemBuilder: (_, index) { final p = state.visible[index]; return WorkoutCard(program: p, favorite: state.favorites.contains(p.id), onFavorite: () => cubit.toggleFavorite(p.id), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DetailsScreen(gym: data.gym, program: p)))); }),
    ]))]);
  })));
}

class _Section extends StatelessWidget {
  final String title;
  const _Section(this.title);
  @override
  Widget build(BuildContext context) => Row(children: [Expanded(child: Text(title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold))), const Text('See All', style: TextStyle(color: green, fontSize: 12, fontWeight: FontWeight.w600))]);
}
