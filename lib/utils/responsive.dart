import 'package:flutter/material.dart';

/// Points de rupture (breakpoints) utilisés dans toute l'app pour adapter
/// la mise en page entre mobile, tablette et grand écran.
class Breakpoints {
  Breakpoints._();

  static const double tablet = 600;
  static const double desktop = 1000;
}

/// Petites aides de mise en page responsive centralisées ici pour éviter
/// de dupliquer des `MediaQuery.of(context).size.width > ...` partout.
extension ResponsiveContext on BuildContext {
  double get screenWidth => MediaQuery.sizeOf(this).width;

  bool get isTablet => screenWidth >= Breakpoints.tablet;

  bool get isDesktop => screenWidth >= Breakpoints.desktop;

  /// Nombre de colonnes de la grille de destinations selon la largeur.
  int get gridColumns {
    if (isDesktop) return 4;
    if (isTablet) return 3;
    return 2;
  }

  /// Marge horizontale de contenu, plus généreuse sur grand écran.
  double get contentPadding => isTablet ? 32 : 16;
}
