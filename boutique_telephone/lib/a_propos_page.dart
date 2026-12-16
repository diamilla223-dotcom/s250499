import 'package:flutter/material.dart';

class AProposPage extends StatelessWidget {
  const AProposPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('À propos')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const CircleAvatar(
            radius: 48,
            backgroundColor: Color(0xFF195F78),
            child: Icon(Icons.storefront, size: 54, color: Colors.white),
          ),
          const SizedBox(height: 16),
          const Center(
            child: Text(
              'PhoneShop',
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 8),
          const Center(
            child: Text(
              'Votre boutique de téléphones',
              style: TextStyle(color: Colors.black54),
            ),
          ),
          const SizedBox(height: 28),
          const _Information(
            icone: Icons.location_on_outlined,
            titre: 'Adresse',
            valeur: 'bamako korofina rue 76 ',
          ),
          const _Information(
            icone: Icons.schedule_outlined,
            titre: 'Horaires',
            valeur: 'Lundi – Samedi : 9h00 – 19h00',
          ),
          const _Information(
            icone: Icons.phone_outlined,
            titre: 'Téléphone',
            valeur: '+223 70 78 45 08',
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.arrow_back),
            label: const Text('Retour'),
          ),
        ],
      ),
    );
  }
}

class _Information extends StatelessWidget {
  const _Information({
    required this.icone,
    required this.titre,
    required this.valeur,
  });

  final IconData icone;
  final String titre;
  final String valeur;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 12),
      color: Colors.white,
      child: ListTile(
        leading: Icon(icone, color: const Color(0xFF195F78)),
        title: Text(titre, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(valeur),
      ),
    );
  }
}
