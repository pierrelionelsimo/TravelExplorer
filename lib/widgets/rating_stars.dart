import 'package:flutter/material.dart';

/// Affiche une note (0 à 5) sous forme d'étoiles pleines / demi / vides.
/// Réutilisé sur la carte destination et sur l'écran de détail.
class RatingStars extends StatelessWidget {
  final double rating;
  final double size;

  const RatingStars({super.key, required this.rating, this.size = 16});

  @override
  Widget build(BuildContext context) {
    final fullStars = rating.floor();
    final hasHalfStar = (rating - fullStars) >= 0.5;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < 5; i++)
          Icon(
            i < fullStars
                ? Icons.star_rounded
                : (i == fullStars && hasHalfStar)
                    ? Icons.star_half_rounded
                    : Icons.star_outline_rounded,
            size: size,
            color: Colors.amber.shade600,
          ),
        const SizedBox(width: 4),
        Text(
          rating.toStringAsFixed(1),
          style: TextStyle(fontSize: size * 0.8, fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}
