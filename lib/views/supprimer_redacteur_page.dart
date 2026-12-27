//
// lib/views/supprimer_redacteur_page.dart  –  VUE (confirmation)
//
import 'package:flutter/material.dart';
import '../controllers/redacteur_controller.dart';
import '../models/redacteur.dart';
import '../theme/app_theme.dart';
import '../widgets/dialogues.dart';

class SupprimerRedacteurPage extends StatefulWidget {
  const SupprimerRedacteurPage(
      {super.key, required this.redacteur, required this.controller});

  final Redacteur redacteur;
  final RedacteurController controller;

  @override
  State<SupprimerRedacteurPage> createState() => _SupprimerRedacteurPageState();
}

class _SupprimerRedacteurPageState extends State<SupprimerRedacteurPage> {
  bool _enCours = false;

    Future<void> _supprimer() async {
    final nom = widget.redacteur.nom;
    setState(() => _enCours = true);
    try {
      await widget.controller.supprimerRedacteur(widget.redacteur.id);
      if (!mounted) return;
      await afficherDialogueSucces(
          context, 'Le rédacteur « $nom » a été supprimé avec succès !');
      if (!mounted) return;
      Navigator.of(context).pop('« $nom » a été supprimé.'); // message pour la liste
    } catch (e) {
      if (!mounted) return;
      afficherErreur(context, e);
    } finally {
      if (mounted) setState(() => _enCours = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final r = widget.redacteur;
    return Scaffold(
      appBar: AppBar(title: const Text('Supprimer le rédacteur')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.warning_amber_rounded,
                size: 72, color: AppTheme.danger),
            const SizedBox(height: 16),
            Text(
              'Voulez-vous vraiment supprimer\n${r.nom} (${r.specialite}) ?',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 8),
            const Text('Cette action est définitive.',
                style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 32),
            ElevatedButton.icon(
              style: AppTheme.styleBoutonDanger,
              onPressed: _enCours ? null : _supprimer,
              icon: const Icon(Icons.delete),
              label: const Text('Supprimer le rédacteur'),
            ),
            const SizedBox(height: 12),
            TextButton(
              onPressed: _enCours ? null : () => Navigator.of(context).pop(),
              child: const Text('Annuler'),
            ),
          ],
        ),
      ),
    );
  }
}
