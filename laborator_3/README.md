# Laboratorul 3 — Fitness V3

Aplicație Flutter cu datele V3 din `assets/fitness.json`, încărcate asincron prin repository și gestionate cu Cubit (`flutter_bloc`). Include stări loading, success, empty și error, căutare, filtre, sortare, favorite persistente și ecrane de detalii.

Fișierul sursă nu conține categorii pentru programe; Yoga și Cardio sunt deduse din titluri, iar celelalte filtre pot returna o listă goală. Imaginile programelor folosesc URL-urile din JSON și au un substitut dacă nu există conexiune. Rezervarea este demonstrativă.

Deschideți folderul în Android Studio cu Flutter SDK configurat, rulați `flutter pub get`, apoi `flutter run`. Pentru testele datelor și filtrelor: `flutter test`.
