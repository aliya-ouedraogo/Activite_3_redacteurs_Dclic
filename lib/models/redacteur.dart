//
// lib/models/redacteur.dart  –  MODÈLE
// Données d'un rédacteur. Aucun widget, aucune navigation.
//
import 'package:cloud_firestore/cloud_firestore.dart';

class Redacteur {
  final String id;          // identifiant du document Firestore
  final String nom;
  final String specialite;

  Redacteur({required this.id, required this.nom, required this.specialite});

  // Document Firestore -> objet Dart
  factory Redacteur.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return Redacteur(
      id: doc.id,
      nom: data['nom'] ?? '',
      specialite: data['specialite'] ?? '',
    );
  }

  // Objet Dart -> Map envoyée à Firestore (l'id est celui du document)
  Map<String, dynamic> toMap() {
    return {
      'nom': nom,
      'specialite': specialite,
    };
  }

  // Première lettre du nom (affichée dans l'avatar de la liste)
  String get initiale {
    final n = nom.trim();
    return n.isEmpty ? '?' : n[0].toUpperCase();
  }
}
