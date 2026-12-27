import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Trois icônes avec étiquette : Tel, Mail, Partage.
class SectionIcone extends StatelessWidget {
  const SectionIcone({super.key});

  Widget _bouton(IconData icone, String etiquette) {
    return Column(
      children: [
        Icon(icone, color: AppTheme.violet),
        const SizedBox(height: 4),
        Text(etiquette,
            style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: AppTheme.violet)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _bouton(Icons.phone, 'TEL'),
          _bouton(Icons.mail, 'MAIL'),
          _bouton(Icons.share, 'PARTAGE'),
        ],
      ),
    );
  }
}
