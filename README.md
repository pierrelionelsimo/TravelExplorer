# Travel Explorer 🌍

Application Flutter multi-écrans permettant d'explorer, filtrer et réserver
des destinations de voyage. Projet réalisé dans le cadre d'une certification
Flutter (module navigation & widgets).

## Captures d'écran

> À ajouter après un premier lancement local : lance l'app (voir plus bas),
> fais une capture de chaque écran (liste, détail, formulaire, favoris,
> réglages en clair et en sombre), place les images dans le dossier
> `screenshots/` puis remplace les liens ci-dessous.

| Liste | Détail | Réservation |
|---|---|---|
| ![Liste](screenshots/list.png) | ![Détail](screenshots/detail.png) | ![Réservation](screenshots/booking.png) |

| Favoris | Réglages (sombre) |
|---|---|
| ![Favoris](screenshots/favorites.png) | ![Réglages](screenshots/settings_dark.png) |

## Fonctionnalités

- **Écran Explorer** — grille de destinations avec recherche texte (nom /
  pays) et filtrage par catégorie (plage, montagne, ville, nature, culture).
- **Écran Détail** — informations complètes d'une destination, atteint via
  un paramètre d'URL (`/destination/:id`).
- **Formulaire de réservation** — 5 champs validés (nom, email, téléphone,
  nombre de voyageurs, date de départ).
- **Favoris** — ajout/retrait depuis n'importe quel écran, suppression par
  glissement (swipe-to-dismiss).
- **Réglages** — thème clair / sombre / système, appliqué instantanément à
  toute l'application.
- **Responsive** — barre de navigation en bas sur mobile, rail de
  navigation latéral sur tablette ; grille à 2/3/4 colonnes selon la
  largeur d'écran.

## Checklist du cahier des charges

**Fonctionnalités obligatoires**
- [x] Au moins 4 écrans distincts → 5 écrans (Explorer, Détail, Réservation,
  Favoris, Réglages)
- [x] Navigation avec GoRouter, routes nommées (`home`, `detail`, `booking`,
  `favorites`, `settings`) — voir `lib/router/app_router.dart`
- [x] Écran de liste avec recherche/filtrage — `destination_list_screen.dart`
- [x] Écran de détail avec passage de paramètres (segment `:id` de l'URL)
  — `destination_detail_screen.dart`
- [x] Formulaire avec validation, 5 champs (≥ 3 requis) — `booking_form_screen.dart`
- [x] Thème clair/sombre géré via `ThemeProvider` + `ThemeMode.system`

**Exigences techniques**
- [x] Plus de 8 widgets Flutter différents utilisés : `GridView.builder`,
  `ListView` / `ListView.separated`, `Stack`, `Card`, `Hero`, `Dismissible`,
  `FutureBuilder`, `Form` / `TextFormField`, `DropdownButtonFormField`,
  `NavigationBar`, `NavigationRail`, `SliverAppBar` / `CustomScrollView`,
  `AlertDialog`, `Chip` / `ChoiceChip`, `RadioListTile`, `CircularProgressIndicator`.
- [x] 6 widgets réutilisables dans `lib/widgets/` (≥ 3 requis) :
  `DestinationCard`, `RatingStars`, `SearchFilterBar`, `CategoryChipList`,
  `CustomTextField`, `EmptyState`.
- [x] Responsive mobile/tablette — `lib/utils/responsive.dart` +
  `AdaptiveNavigationShell`.
- [x] Aucune donnée en dur dans les widgets — toutes les destinations
  viennent de `lib/data/destinations_repository.dart`, consommé via
  `Future`/`FutureBuilder` (simule un vrai appel réseau).

## Architecture du projet

```
lib/
├── main.dart                        # Point d'entrée, providers, thème, routeur
├── models/
│   └── destination.dart             # Modèle de données + enum de catégories
├── data/
│   └── destinations_repository.dart # Source unique des données (mock "API")
├── providers/
│   ├── theme_provider.dart          # État du thème clair/sombre/système
│   └── favorites_provider.dart      # État des destinations favorites
├── router/
│   └── app_router.dart              # Configuration GoRouter (routes nommées)
├── theme/
│   └── app_theme.dart               # ThemeData clair & sombre
├── utils/
│   └── responsive.dart              # Breakpoints et helpers responsive
├── screens/
│   ├── adaptive_navigation_shell.dart
│   ├── destination_list_screen.dart
│   ├── destination_detail_screen.dart
│   ├── booking_form_screen.dart
│   ├── favorites_screen.dart
│   └── settings_screen.dart
└── widgets/
    ├── destination_card.dart
    ├── rating_stars.dart
    ├── search_filter_bar.dart
    ├── category_chip_list.dart
    ├── custom_text_field.dart
    └── empty_state.dart
```

## Stack technique

- **Flutter** (Material 3)
- **go_router** — navigation déclarative, routes nommées et imbriquées
- **provider** — gestion d'état (thème, favoris)
- **intl** — formatage de dates
- **google_fonts** — typographie (Inter / Manrope)

Les images des destinations sont chargées dynamiquement depuis
[Picsum Photos](https://picsum.photos) (aucune image en dur dans les
assets), à titre de démonstration.

## Lancer le projet

**Prérequis :** [Flutter SDK](https://docs.flutter.dev/get-started/install)
≥ 3.22 installé et configuré (`flutter doctor` sans erreur bloquante).

```bash
# 1. Cloner le dépôt
git clone https://github.com/pierrelionelsimo/travel_explorer.git
cd travel_explorer

# 2. Installer les dépendances
flutter pub get

# 3. Lancer l'application (émulateur, simulateur ou navigateur)
flutter run
```

Pour lancer spécifiquement sur le web ou une plateforme donnée :

```bash
flutter run -d chrome     # Web
flutter run -d macos      # macOS
flutter devices           # Lister les cibles disponibles
```

## Pistes d'amélioration

- Persistance des favoris et du thème entre les sessions (`shared_preferences`)
- Vraie API backend à la place du repository mocké
- Tests widgets sur les écrans de liste et de formulaire

## Auteur

Pierre Lionel Simo — [@pierrelionelsimo](https://github.com/pierrelionelsimo)
