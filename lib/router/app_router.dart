import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../screens/adaptive_navigation_shell.dart';
import '../screens/booking_form_screen.dart';
import '../screens/destination_detail_screen.dart';
import '../screens/destination_list_screen.dart';
import '../screens/favorites_screen.dart';
import '../screens/settings_screen.dart';

/// Instance unique (top-level) du routeur : elle ne doit être créée
/// qu'une seule fois, sous peine de réinitialiser la pile de navigation
/// à chaque rebuild de l'app.
final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  debugLogDiagnostics: false,
  routes: [
    // ShellRoute : conserve la barre de navigation (bas/rail) visible
    // pour les 3 onglets principaux.
    ShellRoute(
      builder: (context, state, child) =>
          AdaptiveNavigationShell(child: child),
      routes: [
        GoRoute(
          path: '/',
          name: 'home',
          builder: (context, state) => const DestinationListScreen(),
        ),
        GoRoute(
          path: '/favorites',
          name: 'favorites',
          builder: (context, state) => const FavoritesScreen(),
        ),
        GoRoute(
          path: '/settings',
          name: 'settings',
          builder: (context, state) => const SettingsScreen(),
        ),
      ],
    ),

    // Route de détail — hors du ShellRoute pour s'afficher en plein écran,
    // avec passage de paramètre via le segment `:id` de l'URL.
    GoRoute(
      path: '/destination/:id',
      name: 'detail',
      builder: (context, state) {
        final id = state.pathParameters['id']!;
        return DestinationDetailScreen(destinationId: id);
      },
      routes: [
        // Route imbriquée : /destination/:id/booking
        GoRoute(
          path: 'booking',
          name: 'booking',
          builder: (context, state) {
            final id = state.pathParameters['id']!;
            return BookingFormScreen(destinationId: id);
          },
        ),
      ],
    ),
  ],
);
