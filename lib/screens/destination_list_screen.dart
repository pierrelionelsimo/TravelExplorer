import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../data/destinations_repository.dart';
import '../models/destination.dart';
import '../providers/favorites_provider.dart';
import '../utils/responsive.dart';
import '../widgets/category_chip_list.dart';
import '../widgets/destination_card.dart';
import '../widgets/empty_state.dart';
import '../widgets/search_filter_bar.dart';

/// Écran principal : liste (grille) des destinations avec recherche texte
/// et filtrage par catégorie. Toutes les données viennent du
/// [DestinationsRepository] — rien n'est écrit en dur ici.
class DestinationListScreen extends StatefulWidget {
  const DestinationListScreen({super.key});

  @override
  State<DestinationListScreen> createState() => _DestinationListScreenState();
}

class _DestinationListScreenState extends State<DestinationListScreen> {
  final _repository = DestinationsRepository();
  final _searchController = TextEditingController();
  DestinationCategory? _selectedCategory;
  late Future<List<Destination>> _future;

  @override
  void initState() {
    super.initState();
    _future = _repository.search();
  }

  void _refresh() {
    setState(() {
      _future = _repository.search(
        query: _searchController.text,
        category: _selectedCategory,
      );
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final favorites = context.watch<FavoritesProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Explorer'),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: context.contentPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),
            SearchFilterBar(
              controller: _searchController,
              onChanged: (_) => _refresh(),
            ),
            const SizedBox(height: 12),
            CategoryChipList(
              selectedCategory: _selectedCategory,
              onSelected: (category) {
                _selectedCategory = category;
                _refresh();
              },
            ),
            const SizedBox(height: 12),
            Expanded(
              child: FutureBuilder<List<Destination>>(
                future: _future,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (snapshot.hasError) {
                    return _ErrorRetry(onRetry: _refresh);
                  }

                  final destinations = snapshot.data ?? const [];

                  if (destinations.isEmpty) {
                    return const EmptyState(
                      icon: Icons.travel_explore_outlined,
                      title: 'Aucune destination trouvée',
                      message:
                          'Essaie un autre mot-clé ou une autre catégorie.',
                    );
                  }

                  return RefreshIndicator(
                    onRefresh: () async => _refresh(),
                    child: GridView.builder(
                      padding: const EdgeInsets.only(bottom: 24),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: context.gridColumns,
                        mainAxisSpacing: 16,
                        crossAxisSpacing: 16,
                        childAspectRatio: 0.72,
                      ),
                      itemCount: destinations.length,
                      itemBuilder: (context, index) {
                        final destination = destinations[index];
                        return DestinationCard(
                          destination: destination,
                          isFavorite: favorites.isFavorite(destination.id),
                          onFavoriteToggle: () => context
                              .read<FavoritesProvider>()
                              .toggleFavorite(destination.id),
                          onTap: () => context.pushNamed(
                            'detail',
                            pathParameters: {'id': destination.id},
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// État d'erreur générique avec action de reprise, affiché quand le
/// [Future] du repository échoue (ex. simulation de coupure réseau).
class _ErrorRetry extends StatelessWidget {
  final VoidCallback onRetry;

  const _ErrorRetry({required this.onRetry});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.wifi_off_rounded, size: 48, color: theme.colorScheme.error),
            const SizedBox(height: 16),
            Text(
              'Impossible de charger les destinations',
              style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              'Vérifie ta connexion puis réessaie.',
              style: theme.textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh_rounded),
              label: const Text('Réessayer'),
            ),
          ],
        ),
      ),
    );
  }
}