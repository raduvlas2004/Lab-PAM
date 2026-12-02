# Laboratorul 4 — Fitness V3

Aplicație Flutter care încarcă asincron datele de la API-ul REST V3: `/feed` pentru ecranul principal și `/feed/details` pentru detalii. Necesită conexiune la internet.

## Arhitectură

- **Presentation**: ecrane, componente reutilizabile, Cubit și stări de încărcare/eroare.
- **Domain**: entități, contractul repository-ului și cazurile de utilizare.
- **Data**: client HTTP, verificarea răspunsurilor și deserializarea JSON prin DTO-uri.

Flux: UI → Cubit/caz de utilizare → interfața repository → implementarea HTTP → API; răspunsul JSON este transformat în entități și transmis înapoi către UI. Detaliile se încarcă la deschiderea paginii și permit reîncercarea în caz de eroare. Favoritele sunt locale; rezervarea este demonstrativă. Deoarece API-ul nu oferă categorii pentru programe, Yoga și Cardio sunt deduse din titluri.

Deschide folderul în Android Studio cu Flutter SDK configurat, rulează `flutter pub get`, apoi `flutter run`. Pentru teste: `flutter test`.
