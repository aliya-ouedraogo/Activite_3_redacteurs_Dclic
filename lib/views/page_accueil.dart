// lib/views/page_accueil.dart  –  VUE
// Page d'accueil + menu Drawer. Le contrôleur est créé ici puis
// transmis aux autres pages (injection de dépendance).

import 'package:material_ui/material_ui.dart';
import '../controllers/redacteur_controller.dart';
import '../theme/app_theme.dart';
import '../widgets/section_icone.dart';
import '../widgets/section_service.dart';
import '../widgets/section_texte.dart';
import '../widgets/section_titre.dart';
import 'ajout_redacteur_page.dart';
import 'redacteur_info_page.dart';

class PageAccueil extends StatelessWidget {
  PageAccueil({super.key, RedacteurController? controller})
      : controller = controller ?? RedacteurController();

  final RedacteurController controller;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Magazine Infos')),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: AppTheme.violet),
              child: Align(
                alignment: Alignment.bottomLeft,
                child: Text('Magazine Infos',
                    style: TextStyle(color: Colors.white, fontSize: 22)),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.person_add_alt_1, color: AppTheme.violet),
              title: const Text('Ajouter un Rédacteur'),
              onTap: () {
                Navigator.pop(context); // ferme le Drawer
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => AjoutRedacteurPage(controller: controller),
                  ),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.groups, color: AppTheme.violet),
              title: const Text('Informations des Rédacteurs'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => RedacteurInfoPage(controller: controller),
                  ),
                );
              },
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset('assets/images/couverture.jpg',
                height: 220, width: double.infinity, fit: BoxFit.cover),
            const SectionTitre(
              titre: 'Bienvenue au Magazine Infos',
              sousTitre: 'Votre magazine numérique, votre source d\'inspiration',
            ),
            const SectionTexte(
              texte: 'Magazine Infos est bien plus qu\'un simple magazine '
                  'd\'informations. C\'est votre passerelle vers le monde, '
                  'une source inestimable de connaissances et d\'actualités '
                  'soigneusement sélectionnées pour vous éclairer sur les '
                  'enjeux mondiaux, la culture, la science, la vie et le '
                  'divertissement.',
            ),
            const SectionIcone(),
            const SectionService(images: [
              'assets/images/rubrique1.jpg',
              'assets/images/rubrique2.jpg',
            ]),
          ],
        ),
      ),
    );
  }
}
