import 'package:flutter/material.dart';

void main() => runApp(const CalculatorApp());

const ink = Color(0xFF17253D);
const muted = Color(0xFF718198);
const teal = Color(0xFF087F78);

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'Calculator IMC',
    theme: ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: teal),
      scaffoldBackgroundColor: const Color(0xFFF3F7F7),
      useMaterial3: true,
    ),
    home: const CalculatorPage(),
  );
}

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});
  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  final greutate = TextEditingController();
  final inaltime = TextEditingController();
  double? imc;
  String? eroare;

  @override
  void dispose() {
    greutate.dispose();
    inaltime.dispose();
    super.dispose();
  }

  void calculeaza() {
    final kg = double.tryParse(greutate.text.trim().replaceAll(',', '.'));
    final cm = double.tryParse(inaltime.text.trim().replaceAll(',', '.'));
    if (kg == null ||
        cm == null ||
        !kg.isFinite ||
        !cm.isFinite ||
        kg <= 0 ||
        cm <= 0) {
      setState(() {
        imc = null;
        eroare = 'Introduceți valori numerice pozitive pentru ambele câmpuri.';
      });
      return;
    }
    final valoare = kg / ((cm / 100) * (cm / 100));
    setState(() {
      imc = valoare.isFinite ? valoare : null;
      eroare = valoare.isFinite
          ? null
          : 'Valorile introduse nu permit calculul.';
    });
    FocusScope.of(context).unfocus();
  }

  String get categorie => imc! < 18.5
      ? 'Subponderal'
      : imc! < 25
      ? 'Normal'
      : imc! < 30
      ? 'Supraponderal'
      : 'Obezitate';

  void schimba(String _) {
    if (imc != null || eroare != null)
      setState(() {
        imc = null;
        eroare = null;
      });
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 28),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 510),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: teal,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Icon(
                        Icons.favorite_rounded,
                        color: Colors.white,
                        size: 22,
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'ECHILIBRU',
                          style: TextStyle(
                            color: ink,
                            fontSize: 14,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 2,
                          ),
                        ),
                        Text(
                          'Calculator IMC',
                          style: TextStyle(color: muted, fontSize: 12),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 28),
                const Text(
                  'Cunoaște-ți\nindicele corporal.',
                  style: TextStyle(
                    color: ink,
                    fontSize: 32,
                    height: 1.12,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -1,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Un pas simplu pentru a înțelege mai bine relația dintre greutate și înălțime.',
                  style: TextStyle(color: muted, fontSize: 15, height: 1.45),
                ),
                const SizedBox(height: 24),
                Container(
                  padding: const EdgeInsets.all(22),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF183E3C).withValues(alpha: .07),
                        blurRadius: 28,
                        offset: const Offset(0, 12),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Row(
                        children: [
                          Icon(Icons.tune_rounded, color: teal, size: 21),
                          SizedBox(width: 9),
                          Text(
                            'Datele tale',
                            style: TextStyle(
                              color: ink,
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'Completează câmpurile de mai jos.',
                        style: TextStyle(color: muted, fontSize: 13),
                      ),
                      const SizedBox(height: 20),
                      camp(
                        'Greutate',
                        'De exemplu, 70',
                        'kg',
                        Icons.monitor_weight_outlined,
                        greutate,
                      ),
                      const SizedBox(height: 16),
                      camp(
                        'Înălțime',
                        'De exemplu, 175',
                        'cm',
                        Icons.height_rounded,
                        inaltime,
                      ),
                      if (eroare != null) ...[
                        const SizedBox(height: 14),
                        Text(
                          eroare!,
                          style: const TextStyle(
                            color: Color(0xFFBA3D45),
                            fontSize: 13,
                          ),
                        ),
                      ],
                      const SizedBox(height: 22),
                      SizedBox(
                        height: 54,
                        child: ElevatedButton(
                          onPressed: calculeaza,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: teal,
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                          ),
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'Calculează IMC',
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              SizedBox(width: 10),
                              Icon(Icons.arrow_forward_rounded, size: 19),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 250),
                  child: imc == null ? rezultatInitial() : rezultatCalculat(),
                ),
                const SizedBox(height: 20),
                const Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.info_outline_rounded, size: 17, color: muted),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'IMC este un indicator orientativ pentru adulți și nu înlocuiește evaluarea unui specialist.',
                        style: TextStyle(
                          color: muted,
                          fontSize: 12,
                          height: 1.4,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );

  Widget camp(
    String eticheta,
    String exemplu,
    String unitate,
    IconData icon,
    TextEditingController controller,
  ) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        eticheta.toUpperCase(),
        style: const TextStyle(
          color: ink,
          fontSize: 11,
          fontWeight: FontWeight.w800,
          letterSpacing: 1.1,
        ),
      ),
      const SizedBox(height: 8),
      TextField(
        controller: controller,
        onChanged: schimba,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        style: const TextStyle(color: ink, fontWeight: FontWeight.w700),
        decoration: InputDecoration(
          hintText: exemplu,
          hintStyle: const TextStyle(
            color: Color(0xFFABB8C4),
            fontWeight: FontWeight.w400,
            fontSize: 14,
          ),
          prefixIcon: Icon(icon, color: teal, size: 21),
          suffixIcon: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            child: Text(
              unitate,
              style: const TextStyle(color: muted, fontWeight: FontWeight.w700),
            ),
          ),
          filled: true,
          fillColor: const Color(0xFFF5F8F8),
          contentPadding: const EdgeInsets.symmetric(vertical: 17),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: teal, width: 1.5),
          ),
        ),
      ),
    ],
  );

  Widget rezultatInitial() => Container(
    key: const ValueKey('initial'),
    padding: const EdgeInsets.all(20),
    decoration: BoxDecoration(
      color: const Color(0xFFE3F2EF),
      borderRadius: BorderRadius.circular(20),
    ),
    child: const Row(
      children: [
        Icon(Icons.insights_rounded, color: teal, size: 28),
        SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Rezultatul tău',
                style: TextStyle(
                  color: ink,
                  fontWeight: FontWeight.w800,
                  fontSize: 15,
                ),
              ),
              SizedBox(height: 4),
              Text(
                'Va apărea aici după calcul.',
                style: TextStyle(color: muted, fontSize: 13),
              ),
            ],
          ),
        ),
      ],
    ),
  );

  Widget rezultatCalculat() => Container(
    key: const ValueKey('result'),
    padding: const EdgeInsets.all(22),
    decoration: BoxDecoration(
      gradient: const LinearGradient(
        colors: [Color(0xFF087F78), Color(0xFF075C62)],
      ),
      borderRadius: BorderRadius.circular(22),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'REZULTATUL TĂU',
          style: TextStyle(
            color: Color(0xFFBDE6DF),
            fontSize: 11,
            fontWeight: FontWeight.w800,
            letterSpacing: 1.4,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              imc!.toStringAsFixed(2),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 40,
                height: 1,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(width: 9),
            const Padding(
              padding: EdgeInsets.only(bottom: 4),
              child: Text(
                'kg/m²',
                style: TextStyle(color: Color(0xFFBDE6DF), fontSize: 13),
              ),
            ),
            const Spacer(),
            Flexible(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: .16),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Text(
                  categorie,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 12,
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 18),
        ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: const Row(
            children: [
              Expanded(
                child: ColoredBox(
                  color: Color(0xFF91CDE3),
                  child: SizedBox(height: 6),
                ),
              ),
              Expanded(
                child: ColoredBox(
                  color: Color(0xFF9AE0AD),
                  child: SizedBox(height: 6),
                ),
              ),
              Expanded(
                child: ColoredBox(
                  color: Color(0xFFF4D084),
                  child: SizedBox(height: 6),
                ),
              ),
              Expanded(
                child: ColoredBox(
                  color: Color(0xFFEF9C8F),
                  child: SizedBox(height: 6),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Sub 18,5     •     18,5–24,9     •     25–29,9     •     30+',
          style: TextStyle(color: Color(0xFFCAE8E4), fontSize: 10),
        ),
      ],
    ),
  );
}
