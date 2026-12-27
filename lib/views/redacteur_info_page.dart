//
// lib/views/redacteur_info_page.dart  –  VUE (liste en temps réel)
//
import 'package:cloud_firestore/cloud_firestore.dart'; // type QuerySnapshot uniquement
import 'package:material_ui/material_ui.dart';
import '../controllers/redacteur_controller.dart';
import '../models/redacteur.dart';
import '../theme/app_theme.dart';
import 'ajout_redacteur_page.dart';
import 'modifier_redacteur_page.dart';
import 'supprimer_redacteur_page.dart';

class RedacteurInfoPage extends StatelessWidget {
  const RedacteurInfoPage({super.key, required this.controller});

  final RedacteurController controller;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Informations des rédacteurs')),
      // Bouton rapide pour ajouter un rédacteur
      floatingActionButton: FloatingActionButton(
        tooltip: 'Ajouter un rédacteur',
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => AjoutRedacteurPage(controller: controller),
          ),
        ),
        child: const Icon(Icons.add),
      ),
      // StreamBuilder : la liste se met à jour automatiquement
      body: StreamBuilder<QuerySnapshot>(
        stream: controller.redacteursStream,
        builder: (context, snapshot) {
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
                  itemBuilder: (context, index) {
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
                              onPressed: () => Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => ModifierRedacteurPage(
                                    redacteur: redacteur,
                                    controller: controller,
                                  ),
                                ),
                              ),
                            ),
                            IconButton(
                              tooltip: 'Supprimer',
                              icon: const Icon(Icons.delete,
                                  color: AppTheme.danger),
                              onPressed: () => Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => SupprimerRedacteurPage(
                                    redacteur: redacteur,
                                    controller: controller,
                                  ),
                                ),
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
