import 'package:flutter/material.dart';

/// Images liées aux rubriques du magazine.
class SectionService extends StatelessWidget {
  const SectionService({super.key, required this.images});

  final List<String> images; // chemins des images (assets)

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          for (final chemin in images)
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(chemin, height: 110, fit: BoxFit.cover),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
