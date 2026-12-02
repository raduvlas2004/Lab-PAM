import 'package:flutter/material.dart';
import '../models/fitness_data.dart';

class WorkoutCard extends StatelessWidget {
  final Program program;
  final bool favorite;
  final VoidCallback onFavorite, onTap;
  const WorkoutCard({super.key, required this.program, required this.favorite, required this.onFavorite, required this.onTap});
  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(14),
    child: ClipRRect(borderRadius: BorderRadius.circular(14), child: Stack(fit: StackFit.expand, children: [
      Image.network(program.imageUrl, fit: BoxFit.cover, errorBuilder: (_, _, _) => Container(color: const Color(0xff293b35), child: const Icon(Icons.fitness_center, color: Colors.white38, size: 48))),
      const DecoratedBox(decoration: BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Colors.transparent, Colors.black87]))),
      Positioned(top: 4, right: 4, child: IconButton.filledTonal(onPressed: onFavorite, tooltip: favorite ? 'Elimină din favorite' : 'Adaugă la favorite', icon: Icon(favorite ? Icons.favorite : Icons.favorite_border, color: favorite ? Colors.red : Colors.white))),
      if (program.isPro) const Positioned(top: 12, left: 10, child: DecoratedBox(decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.all(Radius.circular(20))), child: Padding(padding: EdgeInsets.symmetric(horizontal: 9, vertical: 4), child: Text('♛ Pro', style: TextStyle(color: Color(0xff20c766), fontSize: 11, fontWeight: FontWeight.bold))))),
      Positioned(left: 12, right: 8, bottom: 12, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(program.title, maxLines: 2, style: const TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.bold)), const SizedBox(height: 6), Text('♨ ${program.calories} kcal   ◷ ${program.minutes} min', style: const TextStyle(color: Colors.white70, fontSize: 11))])),
    ])),
  );
}
