import 'package:flutter/material.dart';

/// Catégories de destinations utilisées pour le filtrage.
enum DestinationCategory { plage, montagne, ville, nature, culture }

/// Extension pour attacher un libellé et une icône à chaque catégorie
/// sans polluer les widgets avec des chaînes ou des `if` en dur.
extension DestinationCategoryX on DestinationCategory {
  String get label => switch (this) {
        DestinationCategory.plage => 'Plage',
        DestinationCategory.montagne => 'Montagne',
        DestinationCategory.ville => 'Ville',
        DestinationCategory.nature => 'Nature',
        DestinationCategory.culture => 'Culture',
      };

  IconData get icon => switch (this) {
        DestinationCategory.plage => Icons.beach_access_rounded,
        DestinationCategory.montagne => Icons.terrain_rounded,
        DestinationCategory.ville => Icons.location_city_rounded,
        DestinationCategory.nature => Icons.forest_rounded,
        DestinationCategory.culture => Icons.museum_rounded,
      };
}

/// Modèle immuable représentant une destination de voyage.
///
/// Ce modèle ne contient aucune logique d'UI : il est consommé par les
/// écrans/widgets via [DestinationsRepository], jamais construit "en dur"
/// dans un widget.
@immutable
class Destination {
  final String id;
  final String name;
  final String country;
  final DestinationCategory category;
  final String description;
  final double pricePerPerson; // en euros
  final double rating; // note sur 5
  final int durationDays;
  final List<String> highlights;
  final int imageSeed;

  const Destination({
    required this.id,
    required this.name,
    required this.country,
    required this.category,
    required this.description,
    required this.pricePerPerson,
    required this.rating,
    required this.durationDays,
    required this.highlights,
    required this.imageSeed,
  });

  /// Image de démonstration générée de façon stable à partir de [imageSeed].
  /// (En production, ce serait l'URL renvoyée par une vraie API.)
  String get imageUrl => 'https://picsum.photos/seed/$imageSeed/800/600';

  @override
  bool operator ==(Object other) =>
      identical(this, other) || (other is Destination && other.id == id);

  @override
  int get hashCode => id.hashCode;
}
