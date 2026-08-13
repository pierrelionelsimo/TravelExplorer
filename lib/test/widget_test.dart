import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:travel_explorer/main.dart';

void main() {
  testWidgets('affiche la liste des destinations au démarrage', (tester) async {
    await tester.pumpWidget(const TravelExplorerApp());
    await tester.pumpAndSettle();

    expect(find.text('Explorer'), findsOneWidget);
    expect(find.text('Bali'), findsOneWidget);
    expect(find.byType(GridView), findsOneWidget);
  });

  testWidgets('filtre les destinations par recherche texte', (tester) async {
    await tester.pumpWidget(const TravelExplorerApp());
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'Kyoto');
    await tester.pumpAndSettle();

    expect(find.text('Kyoto'), findsOneWidget);
    expect(find.text('Bali'), findsNothing);
  });

  testWidgets('filtre les destinations par catégorie', (tester) async {
    await tester.pumpWidget(const TravelExplorerApp());
    await tester.pumpAndSettle();

    // On cible précisément le chip de filtre (ChoiceChip), pas le badge
    // de catégorie affiché sur les cartes (qui est un simple Chip).
    await tester.tap(find.widgetWithText(ChoiceChip, 'Montagne'));
    await tester.pumpAndSettle();

    expect(find.text('Chamonix'), findsOneWidget);
    expect(find.text('Bali'), findsNothing);
  });

  testWidgets('navigue vers le détail au tap sur une carte', (tester) async {
    await tester.pumpWidget(const TravelExplorerApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Bali').first);
    await tester.pumpAndSettle();

    expect(find.text('Réserver ce voyage'), findsOneWidget);
  });

  testWidgets('le formulaire de réservation rejette un envoi vide', (tester) async {
    await tester.pumpWidget(const TravelExplorerApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Bali').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Réserver ce voyage'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Confirmer la réservation'));
    await tester.pumpAndSettle();

    expect(
      find.text('Entrez un nom valide (3 caractères min.)'),
      findsOneWidget,
    );
  });
}