import '../models/destination.dart';

/// Couche d'accès aux données.
///
/// Tous les écrans passent par ce repository pour lire les destinations :
/// aucune donnée n'est jamais écrite directement dans un widget. Les
/// `Future.delayed` simulent un appel réseau, ce qui permet de démontrer
/// proprement les états "chargement / vide / erreur" côté UI.
class DestinationsRepository {
  static final List<Destination> _destinations = [
    const Destination(
      id: 'bali',
      name: 'Bali',
      country: 'Indonésie',
      category: DestinationCategory.plage,
      description:
          'Îlot de rizières en terrasses et de plages de sable volcanique, '
          'Bali mêle temples hindous, surf et gastronomie locale dans une '
          'ambiance résolument tropicale.',
      pricePerPerson: 890,
      rating: 4.7,
      durationDays: 9,
      highlights: ['Rizières de Tegallalang', 'Temple Uluwatu', 'Plage de Kuta'],
      imageSeed: 101,
    ),
    const Destination(
      id: 'santorin',
      name: 'Santorin',
      country: 'Grèce',
      category: DestinationCategory.plage,
      description:
          'Villages blancs aux dômes bleus perchés sur des falaises de '
          'caldeira, couchers de soleil réputés et criques volcaniques.',
      pricePerPerson: 760,
      rating: 4.8,
      durationDays: 6,
      highlights: ['Village d\'Oia', 'Plage Rouge', 'Caldeira volcanique'],
      imageSeed: 102,
    ),
    const Destination(
      id: 'chamonix',
      name: 'Chamonix',
      country: 'France',
      category: DestinationCategory.montagne,
      description:
          'Au pied du Mont-Blanc, Chamonix est le rendez-vous des amateurs '
          'de randonnée, d\'alpinisme et de sports d\'hiver.',
      pricePerPerson: 540,
      rating: 4.6,
      durationDays: 5,
      highlights: ['Aiguille du Midi', 'Mer de Glace', 'Vallée Blanche'],
      imageSeed: 103,
    ),
    const Destination(
      id: 'patagonie',
      name: 'Torres del Paine',
      country: 'Chili',
      category: DestinationCategory.montagne,
      description:
          'Massif granitique spectaculaire au cœur de la Patagonie, entre '
          'glaciers, lacs turquoise et faune sauvage préservée.',
      pricePerPerson: 1450,
      rating: 4.9,
      durationDays: 12,
      highlights: ['Glacier Grey', 'Trek en W', 'Lac Pehoé'],
      imageSeed: 104,
    ),
    const Destination(
      id: 'kyoto',
      name: 'Kyoto',
      country: 'Japon',
      category: DestinationCategory.culture,
      description:
          'Ancienne capitale impériale du Japon, riche de milliers de '
          'temples, de jardins zen et de quartiers de geishas préservés.',
      pricePerPerson: 1120,
      rating: 4.9,
      durationDays: 8,
      highlights: ['Fushimi Inari', 'Forêt de bambous d\'Arashiyama', 'Quartier de Gion'],
      imageSeed: 105,
    ),
    const Destination(
      id: 'petra',
      name: 'Pétra',
      country: 'Jordanie',
      category: DestinationCategory.culture,
      description:
          'Cité antique sculptée à même la roche rose du désert, l\'un des '
          'sites archéologiques les plus impressionnants au monde.',
      pricePerPerson: 980,
      rating: 4.8,
      durationDays: 7,
      highlights: ['Le Trésor (Al-Khazneh)', 'Le Monastère', 'Désert du Wadi Rum'],
      imageSeed: 106,
    ),
    const Destination(
      id: 'newyork',
      name: 'New York',
      country: 'États-Unis',
      category: DestinationCategory.ville,
      description:
          'La ville qui ne dort jamais : gratte-ciels iconiques, musées de '
          'renommée mondiale et énergie urbaine sans équivalent.',
      pricePerPerson: 1350,
      rating: 4.5,
      durationDays: 7,
      highlights: ['Central Park', 'Times Square', 'Brooklyn Bridge'],
      imageSeed: 107,
    ),
    const Destination(
      id: 'marrakech',
      name: 'Marrakech',
      country: 'Maroc',
      category: DestinationCategory.ville,
      description:
          'Entre souks animés, riads secrets et jardins luxuriants, '
          'Marrakech est un festival permanent pour les sens.',
      pricePerPerson: 520,
      rating: 4.4,
      durationDays: 5,
      highlights: ['Place Jemaa el-Fna', 'Jardin Majorelle', 'Souks de la médina'],
      imageSeed: 108,
    ),
    const Destination(
      id: 'serengeti',
      name: 'Serengeti',
      country: 'Tanzanie',
      category: DestinationCategory.nature,
      description:
          'Savane infinie et théâtre de la grande migration annuelle des '
          'gnous, l\'un des derniers grands écosystèmes sauvages.',
      pricePerPerson: 2100,
      rating: 4.9,
      durationDays: 8,
      highlights: ['Grande migration', 'Safari en montgolfière', 'Cratère du Ngorongoro'],
      imageSeed: 109,
    ),
    const Destination(
      id: 'islande',
      name: 'Cercle d\'Or',
      country: 'Islande',
      category: DestinationCategory.nature,
      description:
          'Volcans, geysers, cascades et aurores boréales : un paysage '
          'lunaire façonné par le feu et la glace.',
      pricePerPerson: 1680,
      rating: 4.7,
      durationDays: 8,
      highlights: ['Geysir', 'Cascade de Gullfoss', 'Lagon Bleu'],
      imageSeed: 110,
    ),
    const Destination(
      id: 'borabora',
      name: 'Bora Bora',
      country: 'Polynésie française',
      category: DestinationCategory.plage,
      description:
          'Lagon turquoise cerné d\'un récif corallien, bungalows sur pilotis '
          'et snorkeling parmi les raies et requins de récif.',
      pricePerPerson: 2450,
      rating: 4.9,
      durationDays: 7,
      highlights: ['Lagon turquoise', 'Bungalows sur pilotis', 'Mont Otemanu'],
      imageSeed: 111,
    ),
    const Destination(
      id: 'machupicchu',
      name: 'Machu Picchu',
      country: 'Pérou',
      category: DestinationCategory.culture,
      description:
          'Cité inca perchée à 2 430 m d\'altitude, enveloppée de brume au '
          'cœur de la cordillère des Andes.',
      pricePerPerson: 1290,
      rating: 4.9,
      durationDays: 10,
      highlights: ['Chemin de l\'Inca', 'Huayna Picchu', 'Vallée Sacrée'],
      imageSeed: 112,
    ),
  ];

  /// Renvoie toutes les destinations (simule un appel réseau).
  Future<List<Destination>> fetchAll() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return List.unmodifiable(_destinations);
  }

  /// Recherche + filtrage combinés, comme le ferait une vraie API
  /// (`GET /destinations?q=...&category=...`).
  Future<List<Destination>> search({
    String query = '',
    DestinationCategory? category,
  }) async {
    await Future.delayed(const Duration(milliseconds: 350));
    final normalizedQuery = query.trim().toLowerCase();

    return _destinations.where((destination) {
      final matchesQuery = normalizedQuery.isEmpty ||
          destination.name.toLowerCase().contains(normalizedQuery) ||
          destination.country.toLowerCase().contains(normalizedQuery);
      final matchesCategory =
          category == null || destination.category == category;
      return matchesQuery && matchesCategory;
    }).toList();
  }

  /// Récupère une destination par identifiant (utilisé lors du passage de
  /// paramètres entre l'écran de liste et l'écran de détail).
  Future<Destination?> fetchById(String id) async {
    await Future.delayed(const Duration(milliseconds: 250));
    try {
      return _destinations.firstWhere((destination) => destination.id == id);
    } catch (_) {
      return null;
    }
  }

  /// Renvoie plusieurs destinations à partir d'une liste d'identifiants
  /// (utilisé par l'écran des favoris).
  Future<List<Destination>> fetchByIds(Set<String> ids) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _destinations.where((d) => ids.contains(d.id)).toList();
  }
}
