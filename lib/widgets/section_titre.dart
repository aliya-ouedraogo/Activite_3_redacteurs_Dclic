import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Titre du magazine et sa description.
class SectionTitre extends StatelessWidget {
  const SectionTitre({super.key, required this.titre, required this.sousTitre});

  final String titre;
  final String sousTitre;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(titre,
              style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.violetFonce)),
          const SizedBox(height: 4),
          Text(sousTitre,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}
