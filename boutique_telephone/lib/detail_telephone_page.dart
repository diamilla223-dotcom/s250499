import 'package:flutter/material.dart';
import 'package:boutique_telephone/telephone.dart';

class DetailTelephonePage extends StatelessWidget {
  const DetailTelephonePage({required this.telephone, super.key});

  final Telephone telephone;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Détail du téléphone')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            height: 280,
            decoration: BoxDecoration(
              color: telephone.couleur,
              borderRadius: BorderRadius.circular(24),
            ),
            child: const Icon(Icons.smartphone, size: 190, color: Colors.white),
          ),
          const SizedBox(height: 20),
          Text(
            telephone.marque,
            style: const TextStyle(
              color: Color(0xFF1F7A96),
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            telephone.nom,
            style: const TextStyle(fontSize: 30, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              _InfoChip(text: telephone.memoire),
              const SizedBox(width: 8),
              const _InfoChip(text: 'Garantie 2 ans'),
            ],
          ),
          const SizedBox(height: 20),
          const Text(
            'Description',
            style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            telephone.description,
            style: const TextStyle(fontSize: 16, height: 1.5),
          ),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('${telephone.nom} ajouté à la demande')),
            ),
            style: FilledButton.styleFrom(
              minimumSize: const Size.fromHeight(54),
            ),
            child: Text(
              'Demander ce téléphone  •  ${telephone.prix.toStringAsFixed(0)} FCFA',
            ),
          ),
          const SizedBox(height: 10),
          OutlinedButton.icon(
            onPressed: () =>
                Navigator.popUntil(context, (route) => route.isFirst),
            icon: const Icon(Icons.arrow_back),
            label: const Text('Revenir à l’accueil'),
          ),
        ],
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  const _InfoChip({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFEAF2F4),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Color(0xFF195F78),
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
