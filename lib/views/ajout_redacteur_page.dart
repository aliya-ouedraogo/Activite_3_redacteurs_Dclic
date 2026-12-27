//
// lib/views/ajout_redacteur_page.dart  –  VUE (formulaire d'ajout)
//
import 'package:material_ui/material_ui.dart';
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
  final ButtonStyle stylebouton = AppTheme.styleBouton;
  bool _enCours = false; // évite les doubles appuis

  // Libère les contrôleurs pour éviter les fuites de mémoire
  @override
  void dispose() {
    _nomController.dispose();
    _specialiteController.dispose();
    super.dispose();
  }

  Future<void> _ajouterRedacteur() async {
    // Valide le formulaire (champs non vides, longueur minimale)
    if (!_formKey.currentState!.validate()) return;

    setState(() => _enCours = true);
    try {
      // La vue appelle le contrôleur : jamais Firestore directement
      await widget.controller.ajouterRedacteur(
        _nomController.text.trim(),
        _specialiteController.text.trim(),
      );
      if (!mounted) return;
      await _afficherSuccesDialog();
    } catch (e) {
      if (!mounted) return;
      afficherErreur(context, e);
    } finally {
      if (mounted) setState(() => _enCours = false);
    }
  }

  // Boîte de dialogue de réussite, puis retour à la page précédente
  Future<void> _afficherSuccesDialog() async {
    await afficherDialogueSucces(context, 'Rédacteur ajouté avec succès !');
    if (!mounted) return;
    Navigator.of(context).pop();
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
