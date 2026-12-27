import 'package:flutter/material.dart';
import '../controllers/redacteur_controller.dart';
import '../models/redacteur.dart';
import '../theme/app_theme.dart';
import '../utils/validateurs.dart';
import '../widgets/dialogues.dart';

class ModifierRedacteurPage extends StatefulWidget {
  const ModifierRedacteurPage(
      {super.key, required this.redacteur, required this.controller});

  final Redacteur redacteur;
  final RedacteurController controller;

  @override
  State<ModifierRedacteurPage> createState() => _ModifierRedacteurPageState();
}

class _ModifierRedacteurPageState extends State<ModifierRedacteurPage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nomController;
  late final TextEditingController _specialiteController;
  bool _enCours = false;

  @override
  void initState() {
    super.initState();
    _nomController = TextEditingController(text: widget.redacteur.nom);
    _specialiteController =
        TextEditingController(text: widget.redacteur.specialite);
  }

  @override
  void dispose() {
    _nomController.dispose();
    _specialiteController.dispose();
    super.dispose();
  }

  Future<void> _enregistrerModifications() async {
    if (!_formKey.currentState!.validate()) return;

    final nom = _nomController.text.trim();
    final specialite = _specialiteController.text.trim();

    // Alerte si rien n'a changé
    if (nom == widget.redacteur.nom &&
        specialite == widget.redacteur.specialite) {
      afficherMessage(context, 'Aucune modification à enregistrer.');
      return;
    }

    setState(() => _enCours = true);
    try {
      await widget.controller
          .modifierRedacteur(widget.redacteur.id, nom, specialite);
      if (!mounted) return;

      // Champs vidés une fois l'enregistrement terminé
      _nomController.clear();
      _specialiteController.clear();

      await afficherDialogueSucces(
        context,
        'Les informations de « $nom » ont été modifiées avec succès !',
      );
      if (!mounted) return;
      // Retour à la liste, avec un message qui s'y affichera
      Navigator.of(context).pop('Informations de « $nom » modifiées.');
    } catch (e) {
      if (!mounted) return;
      afficherErreur(context, e);
    } finally {
      if (mounted) setState(() => _enCours = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Modifier le rédacteur')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _nomController,
                textInputAction: TextInputAction.next,
                decoration: AppTheme.champ('Nom', Icons.person),
                validator: Validateurs.nom,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _specialiteController,
                decoration: AppTheme.champ('Spécialité', Icons.work),
                validator: Validateurs.specialite,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                style: AppTheme.styleBouton,
                onPressed: _enCours ? null : _enregistrerModifications,
                child: _enCours
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(strokeWidth: 2))
                    : const Text('Enregistrer les modifications'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}