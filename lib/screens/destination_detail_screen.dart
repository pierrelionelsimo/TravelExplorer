import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../data/destinations_repository.dart';
import '../models/destination.dart';
import '../providers/favorites_provider.dart';
import '../widgets/empty_state.dart';
import '../widgets/rating_stars.dart';

/// Écran de détail. [destinationId] est injecté par GoRouter à partir du
/// paramètre de route `/destination/:id` — c'est le "passage de
/// paramètres" demandé par le cahier des charges.
class DestinationDetailScreen extends StatefulWidget {
  final String destinationId;

  const DestinationDetailScreen({super.key, required this.destinationId});

  @override
  State<DestinationDetailScreen> createState() =>
      _DestinationDetailScreenState();
}

class _DestinationDetailScreenState extends State<DestinationDetailScreen> {
  final _repository = DestinationsRepository();
  late Future<Destination?> _future;

  @override
  void initState() {
    super.initState();
    _future = _repository.fetchById(widget.destinationId);
  }

  void _retry() {
    setState(() {
      _future = _repository.fetchById(widget.destinationId);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder<Destination?>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.error_outline,
                        size: 48, color: Theme.of(context).colorScheme.error),
                    const SizedBox(height: 16),
                    const Text(
                      'Une erreur est survenue lors du chargement.',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    FilledButton.icon(
                      onPressed: _retry,
                      icon: const Icon(Icons.refresh_rounded),
                      label: const Text('Réessayer'),
                    ),
                  ],
                ),
              ),
            );
          }

          final destination = snapshot.data;
          if (destination == null) {
            return const EmptyState(
              icon: Icons.error_outline,
              title: 'Destination introuvable',
              message: 'Cette destination n\'existe plus ou a été retirée.',
            );
          }

          return _DetailContent(destination: destination);
        },
      ),
    );
  }
}

class _DetailContent extends StatelessWidget {
  final Destination destination;

  const _DetailContent({required this.destination});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final favorites = context.watch<FavoritesProvider>();
    final isFavorite = favorites.isFavorite(destination.id);

    return CustomScrollView(
      slivers: [
        SliverAppBar(
          expandedHeight: 280,
          pinned: true,
          actions: [
            IconButton(
              onPressed: () => context
                  .read<FavoritesProvider>()
                  .toggleFavorite(destination.id),
              icon: Icon(
                isFavorite ? Icons.favorite : Icons.favorite_border,
                color: isFavorite ? Colors.redAccent : null,
              ),
            ),
          ],
          flexibleSpace: FlexibleSpaceBar(
            background: Stack(
              fit: StackFit.expand,
              children: [
                Hero(
                  tag: 'destination-image-${destination.id}',
                  child: Image.network(
                    destination.imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      color: theme.colorScheme.surfaceContainerHighest,
                    ),
                  ),
                ),
                // Dégradé pour garder le titre lisible sur l'image.
                DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.black.withOpacity(0.0),
                        Colors.black.withOpacity(0.55),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        destination.name,
                        style: theme.textTheme.headlineMedium,
                      ),
                    ),
                    Text(
                      '${destination.pricePerPerson.toStringAsFixed(0)} €',
                      style: theme.textTheme.headlineSmall?.copyWith(
                        color: theme.colorScheme.primary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Icon(Icons.place_outlined,
                        size: 18, color: theme.colorScheme.onSurfaceVariant),
                    const SizedBox(width: 4),
                    Text(destination.country, style: theme.textTheme.bodyLarge),
                    const SizedBox(width: 16),
                    Icon(Icons.schedule_outlined,
                        size: 18, color: theme.colorScheme.onSurfaceVariant),
                    const SizedBox(width: 4),
                    Text('${destination.durationDays} jours',
                        style: theme.textTheme.bodyLarge),
                  ],
                ),
                const SizedBox(height: 12),
                RatingStars(rating: destination.rating, size: 20),
                const SizedBox(height: 20),
                Chip(
                  avatar: Icon(destination.category.icon, size: 16),
                  label: Text(destination.category.label),
                ),
                const SizedBox(height: 20),
                Text('À propos', style: theme.textTheme.titleLarge),
                const SizedBox(height: 8),
                Text(
                  destination.description,
                  style: theme.textTheme.bodyMedium?.copyWith(height: 1.5),
                ),
                const SizedBox(height: 20),
                Text('Incontournables', style: theme.textTheme.titleLarge),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final highlight in destination.highlights)
                      Chip(
                        avatar: const Icon(Icons.check_circle_outline, size: 16),
                        label: Text(highlight),
                      ),
                  ],
                ),
                const SizedBox(height: 28),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () => context.pushNamed(
                      'booking',
                      pathParameters: {'id': destination.id},
                    ),
                    icon: const Icon(Icons.flight_takeoff_rounded),
                    label: const Text('Réserver ce voyage'),
                  ),
                ),
                const SizedBox(height: 12),
              ],
            ),
          ),
        ),
      ],
    );
  }
}