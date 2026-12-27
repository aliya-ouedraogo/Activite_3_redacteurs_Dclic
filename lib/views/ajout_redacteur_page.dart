import 'package:flutter/material.dart';
import '../controllers/redacteur_controller.dart';
import '../theme/app_theme.dart';
import '../utils/validateurs.dart';
import '../widgets/dialogues.dart';

class AjoutRedacteurPage extends StatefulWidget {
  const AjoutRedacteurPage({super.key, required this.controller});

  final RedacteurController controller;

  @override
  State<AjoutRedacteurPage> createState() => _AjoutRedacteurPageState();
}

class _AjoutRedacteurPageState extends State<AjoutRedacteurPage> {
  final _formKey = GlobalKey<FormState>();
  final _nomController = TextEditingController();
  final _specialiteController = TextEditingController();
  final _nomFocus = FocusNode(); // pour replacer le curseur sur « Nom »
  final ButtonStyle stylebouton = AppTheme.styleBouton;
  bool _enCours = false;

  @override
  void dispose() {
    _nomController.dispose();
    _specialiteController.dispose();
    _nomFocus.dispose();
    super.dispose();
  }

  // Vide les champs et efface les messages d'erreur du formulaire
  void _viderChamps() {
    _nomController.clear();
    _specialiteController.clear();
    _formKey.currentState?.reset();
  }

  Future<void> _ajouterRedacteur() async {
    if (!_formKey.currentState!.validate()) return;

    final nom = _nomController.text.trim();
    final specialite = _specialiteController.text.trim();

    setState(() => _enCours = true);
    try {
      await widget.controller.ajouterRedacteur(nom, specialite);
      if (!mounted) return;

      _viderChamps(); // champs vides, prêts pour un autre rédacteur

      await afficherDialogueSucces(
        context,
        'Le rédacteur « $nom » ($specialite) a été ajouté avec succès !',
      );
      if (!mounted) return;
      _nomFocus.requestFocus(); // curseur sur le champ « Nom »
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
      appBar: AppBar(title: const Text('Ajouter un rédacteur')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _nomController,
                focusNode: _nomFocus,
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
                style: stylebouton,
                onPressed: _enCours ? null : _ajouterRedacteur,
                child: _enCours
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(strokeWidth: 2))
                    : const Text('Ajouter le rédacteur'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}