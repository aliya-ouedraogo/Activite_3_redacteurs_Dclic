import 'package:cloud_firestore/cloud_firestore.dart'; // type QuerySnapshot uniquement
import 'package:flutter/material.dart';
import '../controllers/redacteur_controller.dart';
import '../models/redacteur.dart';
import '../theme/app_theme.dart';
import '../widgets/dialogues.dart';
import 'ajout_redacteur_page.dart';
import 'modifier_redacteur_page.dart';
import 'supprimer_redacteur_page.dart';

class RedacteurInfoPage extends StatelessWidget {
  const RedacteurInfoPage({super.key, required this.controller});

  final RedacteurController controller;

  // Ouvre une page, puis affiche le message qu'elle renvoie (s'il y en a un).
  // On utilise le contexte de la page liste (toujours présent), pas celui de
  // la carte, qui disparaît quand le rédacteur est supprimé.
  Future<void> _ouvrir(BuildContext context, Widget page) async {
    final message = await Navigator.push<String>(
      context,
      MaterialPageRoute(builder: (_) => page),
    );
    if (message != null && context.mounted) {
      afficherMessage(context, message);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Informations des rédacteurs')),
      floatingActionButton: FloatingActionButton(
        tooltip: 'Ajouter un rédacteur',
        onPressed: () =>
            _ouvrir(context, AjoutRedacteurPage(controller: controller)),
        child: const Icon(Icons.add),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: controller.redacteursStream,
        builder: (_, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text('Erreur : ${snapshot.error}'));
          }
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(child: Text('Aucun rédacteur trouvé.'));
          }

          final redacteurs = snapshot.data!.docs
              .map((doc) => Redacteur.fromFirestore(doc))
              .toList();

          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(12),
                child: Text(
                  '${redacteurs.length} rédacteur(s)',
                  style: const TextStyle(
                      color: AppTheme.violetFonce, fontWeight: FontWeight.w600),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.only(bottom: 80),
                  itemCount: redacteurs.length,
                  itemBuilder: (_, index) {
                    final redacteur = redacteurs[index];
                    return Card(
                      margin: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 4),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: AppTheme.violetClair,
                          foregroundColor: AppTheme.violet,
                          child: Text(redacteur.initiale),
                        ),
                        title: Text(redacteur.nom,
                            style:
                                const TextStyle(fontWeight: FontWeight.bold)),
                        subtitle: Text(redacteur.specialite),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              tooltip: 'Modifier',
                              icon: const Icon(Icons.edit,
                                  color: AppTheme.violet),
                              onPressed: () => _ouvrir(
                                context,
                                ModifierRedacteurPage(
                                    redacteur: redacteur,
                                    controller: controller),
                              ),
                            ),
                            IconButton(
                              tooltip: 'Supprimer',
                              icon: const Icon(Icons.delete,
                                  color: AppTheme.danger),
                              onPressed: () => _ouvrir(
                                context,
                                SupprimerRedacteurPage(
                                    redacteur: redacteur,
                                    controller: controller),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}