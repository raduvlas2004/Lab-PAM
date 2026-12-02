import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities.dart';
import '../../domain/fitness_repository.dart';

class DetailsScreen extends StatelessWidget {

  final Program? program;
  const DetailsScreen({super.key, this.program});
  @override
  Widget build(BuildContext context) {
    return _DetailsLoader(program: program);
  }
}
class _DetailsLoader extends StatefulWidget {
  final Program? program;
  const _DetailsLoader({this.program});
  @override
  State<_DetailsLoader> createState() => _DetailsLoaderState();
}
class _DetailsLoaderState extends State<_DetailsLoader> {
  late Future<GymDetails> future;
  @override
  void initState() { super.initState(); future = context.read<GetGymDetails>()(); }
  @override
  Widget build(BuildContext context) => FutureBuilder<GymDetails>(future: future, builder: (context, snapshot) {
    if (snapshot.connectionState != ConnectionState.done) return const Scaffold(body: Center(child: CircularProgressIndicator()));
    if (snapshot.hasError) return Scaffold(appBar: AppBar(), body: Center(child: Column(mainAxisSize: MainAxisSize.min, children: [const Text('Nu s-au putut încărca detaliile.'), TextButton(onPressed: () => setState(() => future = context.read<GetGymDetails>()()), child: const Text('Reîncearcă'))])));
    return _DetailsContent(gym: snapshot.data!.gym, program: widget.program);
  });
}
class _DetailsContent extends StatelessWidget {
  final Map<String, dynamic> gym;
  final Program? program;
  const _DetailsContent({required this.gym, this.program});
  @override
  Widget build(BuildContext context) {
    final title = program?.title ?? gym['name'] as String;
    final image = program?.imageUrl;
    return Scaffold(body: SafeArea(child: Column(children: [
      Expanded(child: ListView(padding: EdgeInsets.zero, children: [
        Stack(children: [SizedBox(height: 330, width: double.infinity, child: Image.network(image ?? gym['heroImageUrl'] as String, fit: BoxFit.cover, errorBuilder: (_, _, _) => Image.asset('assets/gym.jpg', fit: BoxFit.cover))),
          Positioned(top: 16, left: 16, child: CircleAvatar(backgroundColor: Colors.black38, child: IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.arrow_back, color: Colors.white)))),
          const Positioned(top: 20, right: 20, child: Icon(Icons.more_vert, color: Colors.white))]),
        Padding(padding: const EdgeInsets.all(22), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          if (program == null) Text('⭐ ${gym['rating']}  (${gym['reviewCount']} reviews)', style: const TextStyle(color: Colors.grey, fontSize: 13)) else Text('${program!.calories} kcal  •  ${program!.minutes} min', style: const TextStyle(color: Colors.grey)),
          const SizedBox(height: 12), Text(title, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)), const SizedBox(height: 8),
          Text(gym['location'] as String, style: const TextStyle(color: Colors.grey)), const Divider(height: 32),
          Text(gym['description'] as String, style: const TextStyle(color: Colors.grey, height: 1.5)), const SizedBox(height: 20),
          const Text('Amenities', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)), const SizedBox(height: 12),
          Wrap(spacing: 12, children: (gym['amenities'] as List).map((e) => Chip(avatar: Icon(e['id'] == 'showers' ? Icons.shower_outlined : Icons.lock_outline, size: 18), label: Text(e['name'] as String))).toList()),
        ])),
      ])),
      if (program == null) Padding(padding: const EdgeInsets.fromLTRB(22, 10, 22, 20), child: Row(children: [Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [const Text('Total', style: TextStyle(color: Colors.grey)), Text((gym['pricing'] as Map)['formatted'] as String, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18))])), FilledButton(onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Rezervarea este demonstrativă.'))), style: FilledButton.styleFrom(backgroundColor: const Color(0xff20c766), padding: const EdgeInsets.symmetric(horizontal: 35, vertical: 15)), child: const Text('Reserve'))])),
    ])));
  }
}
