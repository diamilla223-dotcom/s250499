import 'package:boutique_telephone/page_acceuil.dart';
import 'package:flutter/material.dart';
import 'package:boutique_telephone/liste_telephones_page.dart';
import 'package:boutique_telephone/detail_telephone_page.dart';
import 'package:boutique_telephone/a_propos_page.dart';
import 'package:boutique_telephone/telephone.dart';

void main() {
  runApp(const MonApplication());
}

class MonApplication extends StatelessWidget {
  const MonApplication({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Boutique Téléphone',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF195F78)),
        scaffoldBackgroundColor: const Color(0xFFF5F7F8),
      ),
      home: const PageAccueil(),
      routes: {
        '/telephones': (context) => const ListeTelephonesPage(),
        '/apropos': (context) => const AProposPage(),
      },
      onGenerateRoute: (parametres) {
        if (parametres.name == '/detail') {
          final telephone = parametres.arguments as Telephone;
          return MaterialPageRoute(
            builder: (context) => DetailTelephonePage(telephone: telephone),
          );
        }
        return null;
      },
    );
  }
}
