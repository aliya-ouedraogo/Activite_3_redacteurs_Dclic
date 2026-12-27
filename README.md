# Activité 3 – Gestion des rédacteurs de Magazine Infos
**Flutter + Firebase Firestore + architecture MVC**

Cours Développement Mobile – Niveau approfondi – Activité n°3
Réalisé par : Aliya Ouedraogo

Module « rédacteurs » du magazine numérique **Magazine Infos** : l'utilisateur peut **ajouter, consulter (en temps réel), modifier et supprimer** des rédacteurs. Les données sont stockées dans **Cloud Firestore** (collection `redacteurs`, champs `nom` et `specialite`).

## Captures d'écran

| Accueil | Menu | Ajout |
| :---: | :---: | :---: |
| <img src="docs/accueil.png" width="220" alt="Accueil"> | <img src="docs/menu.png" width="220" alt="Menu"> | <img src="docs/ajout.png" width="220" alt="Ajout"> |

| Liste | Modification | Suppression |
| :---: | :---: | :---: |
| <img src="docs/liste.png" width="220" alt="Liste"> | <img src="docs/modif.png" width="220" alt="Modification"> | <img src="docs/sup.png" width="220" alt="Suppression"> |

## Architecture MVC
```
lib/
├── main.dart                          # initialisation de Firebase + MonApplication
├── models/redacteur.dart              # MODÈLE : id, nom, specialite, fromFirestore(), toMap()
├── controllers/redacteur_controller.dart  # CONTRÔLEUR : seul accès à Firestore (CRUD + flux temps réel)
├── views/                             # VUES (aucune requête Firestore)
│   ├── page_accueil.dart              #   accueil + Drawer, crée et transmet le contrôleur
│   ├── ajout_redacteur_page.dart      #   formulaire d'ajout
│   ├── redacteur_info_page.dart       #   liste en temps réel (StreamBuilder)
│   ├── modifier_redacteur_page.dart   #   formulaire prérempli
│   └── supprimer_redacteur_page.dart  #   confirmation de suppression
├── widgets/                           # composants réutilisables
│   ├── section_titre.dart, section_texte.dart, section_icone.dart, section_service.dart
│   └── dialogues.dart                 #   dialogue de succès, message d'erreur
├── theme/app_theme.dart               # thème violet centralisé (amélioration)
└── utils/validateurs.dart             # règles de validation des formulaires (amélioration)
test/redacteur_test.dart               # tests du modèle et des validations
docs/GUIDE_FIREBASE.md                 # configuration Firebase pas à pas
```
| Couche | Rôle | Règle respectée |
|---|---|---|
| **Modèle** | Données du rédacteur, conversion Firestore ↔ objet Dart | Aucun widget ni navigation |
| **Contrôleur** | `redacteursStream`, `ajouterRedacteur`, `modifierRedacteur`, `supprimerRedacteur` | Toutes les opérations Firestore passent par lui |
| **Vues** | Affichent les écrans et appellent le contrôleur | Jamais de `FirebaseFirestore` dans une vue ; le contrôleur est **injecté** par constructeur |

## Opérations CRUD
| Opération | Méthode du contrôleur | Écran |
|---|---|---|
| Create | `ajouterRedacteur(nom, specialite)` → `add()` | Ajouter un Rédacteur |
| Read | `redacteursStream` → `snapshots()` | Informations des Rédacteurs (temps réel) |
| Update | `modifierRedacteur(id, nom, specialite)` → `doc(id).update()` | Modifier le rédacteur |
| Delete | `supprimerRedacteur(id)` → `doc(id).delete()` | Supprimer le rédacteur |

## Améliorations apportées
1. **Thème violet** centralisé dans `AppTheme` (couleur principale `#6A1B9A`, fond clair violet, boutons arrondis, violet foncé pour les titres). Changer la couleur = modifier un seul fichier.
2. **Avatars à initiale** violette dans la liste des rédacteurs et **compteur** « N rédacteur(s) ».
3. **Bouton flottant (+)** sur la liste pour ajouter rapidement un rédacteur.
4. **Validation renforcée** (champ obligatoire, 2 caractères minimum) dans une classe testable `Validateurs`.
5. **Boutons désactivés + indicateur** pendant l'enregistrement (évite les doublons) et **messages d'erreur** (`try/catch`) si Firestore échoue.
6. **Page de confirmation de suppression** plus explicite (icône d'alerte, nom et spécialité rappelés, bouton Annuler).
7. **Alertes** boîtes de dialogue pour l'ajout, la modification et la suppression.
8. **Vidage automatique des champs**

## Configuration de Firebase
Voir **`docs/GUIDE_FIREBASE.md`** (création du projet, Firestore, `google-services.json`, Gradle, dépannage). En résumé :
1. Créer un projet Firebase et une base **Firestore** (mode test).
2. Enregistrer l'application Android (package `com.example.activite_firebase`) et placer `google-services.json` dans `android/app/`.
3. Ajouter le plugin `com.google.gms.google-services` dans les fichiers Gradle.
4. `flutter pub add firebase_core cloud_firestore`.

## Exécuter
```bash
flutter create .                          # une seule fois : génère android/, ios/...
flutter pub add firebase_core cloud_firestore
# (placer google-services.json et modifier les fichiers Gradle : voir le guide)
flutter pub get
flutter run -d <id_appareil_android>
```

## Tester
```bash
flutter analyze
flutter test      # modèle + validations (sans Firebase)
```
**Scénario manuel**
1. Ouvrir le menu (≡) → *Ajouter un Rédacteur* : valider un formulaire vide → messages d'erreur.
2. Saisir un nom et une spécialité → *Ajouter* → dialogue de succès → retour à l'accueil.
3. Menu → *Informations des Rédacteurs* : le rédacteur apparaît dans une carte.
4. Console Firebase → Firestore : le document est dans `redacteurs`.
5. Crayon : modifier → dialogue de succès → la liste se met à jour sans rechargement.
6. Corbeille : page de confirmation → *Supprimer le rédacteur* → dialogue de succès → le document disparaît.
7. Modifier un document dans la console Firebase : la liste de l'application change en direct.

## Limites
- Base en **mode test** (règles ouvertes) : à sécuriser avant toute publication.
- Application testée sur Android uniquement.
- Pas d'authentification : tout utilisateur peut modifier les rédacteurs.
