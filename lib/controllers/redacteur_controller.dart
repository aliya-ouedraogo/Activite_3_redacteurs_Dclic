//
// lib/controllers/redacteur_controller.dart  –  CONTRÔLEUR
// Seule classe autorisée à parler à Firestore. Les vues l'appellent.
//
import 'package:cloud_firestore/cloud_firestore.dart';

class RedacteurController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Référence de la collection « redacteurs »
  CollectionReference<Map<String, dynamic>> get _collection =>
      _firestore.collection('redacteurs');

  // READ : flux temps réel de tous les documents
  Stream<QuerySnapshot> get redacteursStream => _collection.snapshots();

  // CREATE : ajoute un document (id généré automatiquement par Firestore)
  Future<void> ajouterRedacteur(String nom, String specialite) async {
    await _collection.add({
      'nom': nom,
      'specialite': specialite,
    });
  }

  // UPDATE : met à jour les champs du document ciblé
  Future<void> modifierRedacteur(
      String id, String nom, String specialite) async {
    await _collection.doc(id).update({
      'nom': nom,
      'specialite': specialite,
    });
  }

  // DELETE : supprime le document par son identifiant
  Future<void> supprimerRedacteur(String id) async {
    await _collection.doc(id).delete();
  }
}
