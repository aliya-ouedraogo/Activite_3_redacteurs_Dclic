//
// lib/theme/app_theme.dart   (AMÉLIORATION : thème violet centralisé)
// Toutes les couleurs de l'application sont définies ici : pour changer
// l'identité visuelle, il suffit de modifier ce fichier.
//
import 'package:material_ui/material_ui.dart';

class AppTheme {
  AppTheme._();

  // Palette principale (violet)
  static const Color violet = Color(0xFF6A1B9A);       // couleur principale
  static const Color violetFonce = Color(0xFF4A148C);  // titres, accents
  static const Color violetClair = Color(0xFFF3E5F5);  // fonds, avatars
  static const Color fond = Color(0xFFFAF5FC);         // fond des pages
  static const Color danger = Color(0xFFC62828);       // suppression

  static ThemeData get clair {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: violet),
      scaffoldBackgroundColor: fond,
      appBarTheme: const AppBarTheme(
        backgroundColor: violet,
        foregroundColor: Colors.white, // titre et icônes en blanc
        centerTitle: true,
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: violet,
        foregroundColor: Colors.white,
      ),
    );
  }

  // Style commun des boutons principaux
  static ButtonStyle get styleBouton => ElevatedButton.styleFrom(
        backgroundColor: violet,
        foregroundColor: Colors.white,
        minimumSize: const Size.fromHeight(48),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      );

  // Style du bouton de suppression
  static ButtonStyle get styleBoutonDanger => ElevatedButton.styleFrom(
        backgroundColor: danger,
        foregroundColor: Colors.white,
        minimumSize: const Size.fromHeight(48),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      );

  // Décoration commune des champs de formulaire
  static InputDecoration champ(String libelle, IconData icone) {
    return InputDecoration(
      labelText: libelle,
      prefixIcon: Icon(icone, color: violet),
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: violet, width: 2),
      ),
    );
  }
}
