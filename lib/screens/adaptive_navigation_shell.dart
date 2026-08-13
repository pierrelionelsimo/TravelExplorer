import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../utils/responsive.dart';

/// Enveloppe les 3 onglets principaux (Explorer / Favoris / Réglages).
///
/// Démonstration de responsive design "structurel" : sur mobile on utilise
/// une [NavigationBar] en bas d'écran, sur tablette/desktop une
/// [NavigationRail] latérale — pas seulement une grille qui change de
/// nombre de colonnes.
class AdaptiveNavigationShell extends StatelessWidget {
  final Widget child;

  const AdaptiveNavigationShell({super.key, required this.child});

  static const _destinations = [
    (icon: Icons.explore_outlined, selectedIcon: Icons.explore, label: 'Explorer', location: '/'),
    (icon: Icons.favorite_border, selectedIcon: Icons.favorite, label: 'Favoris', location: '/favorites'),
    (icon: Icons.settings_outlined, selectedIcon: Icons.settings, label: 'Réglages', location: '/settings'),
  ];

  int _currentIndex(BuildContext context) {
    final location = GoRouterState.of(context).uri.toString();
    final index = _destinations.indexWhere((d) => d.location == location);
    return index == -1 ? 0 : index;
  }

  void _onSelect(BuildContext context, int index) {
    context.go(_destinations[index].location);
  }

  @override
  Widget build(BuildContext context) {
    final currentIndex = _currentIndex(context);

    if (context.isTablet) {
      // Mise en page tablette/desktop : rail de navigation latéral.
      return Scaffold(
        body: Row(
          children: [
            NavigationRail(
              selectedIndex: currentIndex,
              onDestinationSelected: (index) => _onSelect(context, index),
              labelType: NavigationRailLabelType.all,
              destinations: [
                for (final d in _destinations)
                  NavigationRailDestination(
                    icon: Icon(d.icon),
                    selectedIcon: Icon(d.selectedIcon),
                    label: Text(d.label),
                  ),
              ],
            ),
            const VerticalDivider(width: 1),
            Expanded(child: child),
          ],
        ),
      );
    }

    // Mise en page mobile : barre de navigation en bas.
    return Scaffold(
      body: child,
      bottomNavigationBar: NavigationBar(
        selectedIndex: currentIndex,
        onDestinationSelected: (index) => _onSelect(context, index),
        destinations: [
          for (final d in _destinations)
            NavigationDestination(
              icon: Icon(d.icon),
              selectedIcon: Icon(d.selectedIcon),
              label: d.label,
            ),
        ],
      ),
    );
  }
}
