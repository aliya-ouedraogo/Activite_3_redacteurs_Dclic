import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Boîte de dialogue de succès (ajout, modification, suppression).
Future<void> afficherDialogueSucces(BuildContext context, String message) {
  return showDialog<void>(
    context: context,
    barrierDismissible: false,
    builder: (ctx) => AlertDialog(
      icon: const Icon(Icons.check_circle, color: Colors.green, size: 48),
      title: const Text('Succès'),
      content: Text(message, textAlign: TextAlign.center),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(ctx).pop(),
          child: const Text('OK'),
        ),
      ],
    ),
  );
}

/// Alerte courte (SnackBar) : violette par défaut, rouge pour une erreur.
void afficherMessage(BuildContext context, String message,
    {bool erreur = false}) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: erreur ? AppTheme.danger : AppTheme.violet,
        behavior: SnackBarBehavior.floating,
      ),
    );
}

/// Message d'erreur (rouge).
void afficherErreur(BuildContext context, Object erreur) {
  afficherMessage(context, 'Une erreur est survenue : $erreur', erreur: true);
}