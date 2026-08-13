import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../data/destinations_repository.dart';
import '../models/destination.dart';
import '../providers/favorites_provider.dart';
import '../widgets/destination_card.dart';
import '../widgets/empty_state.dart';

/// Liste des destinations favorites. Le [FavoritesProvider] ne stocke que
/// des identifiants ; les objets [Destination] complets sont récupérés via
/// le repository, à chaque changement de la liste de favoris.
class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final repository = DestinationsRepository();
    final favorites = context.watch<FavoritesProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Mes favoris')),
      body: FutureBuilder<List<Destination>>(
        // La clé (via favoriteIds.length dans le Future) force un nouveau
        // chargement à chaque ajout/suppression de favori.
        future: repository.fetchByIds(favorites.favoriteIds),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final destinations = snapshot.data ?? const [];

          if (destinations.isEmpty) {
            return const EmptyState(
              icon: Icons.favorite_border,
              title: 'Aucun favori pour le moment',
              message:
                  'Appuie sur le cœur d\'une destination pour l\'ajouter ici.',
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: destinations.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final destination = destinations[index];
              return Dismissible(
                key: ValueKey(destination.id),
                direction: DismissDirection.endToStart,
                onDismissed: (_) => context
                    .read<FavoritesProvider>()
                    .removeFavorite(destination.id),
                background: Container(
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.errorContainer,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Icon(Icons.delete_outline,
                      color: Theme.of(context).colorScheme.onErrorContainer),
                ),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 420),
                  child: DestinationCard(
                    destination: destination,
                    isFavorite: true,
                    onFavoriteToggle: () => context
                        .read<FavoritesProvider>()
                        .toggleFavorite(destination.id),
                    onTap: () => context.pushNamed(
                      'detail',
                      pathParameters: {'id': destination.id},
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
