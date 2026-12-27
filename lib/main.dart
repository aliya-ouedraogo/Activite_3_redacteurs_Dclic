//
// lib/main.dart  –  point d'entrée
//
import 'package:firebase_core/firebase_core.dart';
import 'package:material_ui/material_ui.dart';
import 'theme/app_theme.dart';
import 'views/page_accueil.dart';

Future<void> main() async {
  // Nécessaire avant tout appel asynchrone avant runApp()
  WidgetsFlutterBinding.ensureInitialized();
  // Initialise Firebase (lit google-services.json côté Android)
  await Firebase.initializeApp();
  runApp(const MonApplication());
}

class MonApplication extends StatelessWidget {
  const MonApplication({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Magazine Infos',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.clair, // thème violet
      home: PageAccueil(),
    );
  }
}
