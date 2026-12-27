//
// lib/utils/validateurs.dart
// Règles de validation des formulaires (Dart pur, donc testables).
//
class Validateurs {
  Validateurs._();

  static String? nom(String? valeur) {
    final texte = (valeur ?? '').trim();
    if (texte.isEmpty) return 'Veuillez saisir le nom du rédacteur.';
    if (texte.length < 2) return 'Le nom doit contenir au moins 2 caractères.';
    return null; // null = valide
  }

  static String? specialite(String? valeur) {
    final texte = (valeur ?? '').trim();
    if (texte.isEmpty) return 'Veuillez saisir la spécialité.';
    if (texte.length < 2) {
      return 'La spécialité doit contenir au moins 2 caractères.';
    }
    return null;
  }
}
