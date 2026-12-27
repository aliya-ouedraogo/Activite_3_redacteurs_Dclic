import 'package:flutter/material.dart';

/// Boîte de dialogue de succès réutilisable (ajout, modification, suppression).
/// Retourne quand l'utilisateur appuie sur OK.
Future<void> afficherDialogueSucces(BuildContext context, String message) {
  return showDialog<void>(
    context: context,
    barrierDismissible: false,
    builder: (ctx) => AlertDialog(
      title: const Text('Succès'),
      content: Text(message),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(ctx).pop(),
          child: const Text('OK'),
        ),
      ],
    ),
  );
}

/// Message d'erreur court sous forme de SnackBar.
void afficherErreur(BuildContext context, Object erreur) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text('Une erreur est survenue : $erreur')),
  );
}
