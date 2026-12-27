import 'package:flutter/material.dart';

/// Texte descriptif sur le magazine.
class SectionTexte extends StatelessWidget {
  const SectionTexte({super.key, required this.texte});

  final String texte;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Text(texte,
          softWrap: true,
          style: const TextStyle(fontSize: 14, height: 1.4)),
    );
  }
}
