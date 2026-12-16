import 'package:flutter/material.dart';
import 'package:boutique_telephone/telephone.dart';

class PageAccueil extends StatelessWidget {
  const PageAccueil({super.key});

  @override
  Widget build(BuildContext context) {
    final vedette = telephones.first;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'PhoneShop',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
        actions: [
          IconButton(
            tooltip: 'À propos',
            onPressed: () => Navigator.pushNamed(context, '/apropos'),
            icon: const Icon(Icons.info_outline),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Container(
              height: 220,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF103C4D), Color(0xFF1F7A96)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Row(
                children: [
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Nouveauté',
                          style: TextStyle(color: Colors.white70),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'Découvrez\nnos téléphones',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 28,
                            height: 1.05,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: 100,
                    height: 170,
                    decoration: BoxDecoration(
                      color: vedette.couleur,
                      borderRadius: BorderRadius.circular(22),
                    ),
                    child: const Icon(
                      Icons.smartphone,
                      size: 72,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Sélection du moment',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 170,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: telephones.length,
                separatorBuilder: (_, _) => const SizedBox(width: 12),
                itemBuilder: (context, index) {
                  final telephone = telephones[index];
                  return InkWell(
                    onTap: () => Navigator.pushNamed(
                      context,
                      '/detail',
                      arguments: telephone,
                    ),
                    child: Container(
                      width: 145,
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: const Color(0xFFE3EAED)),
                      ),
                      child: Column(
                        children: [
                          CircleAvatar(
                            radius: 38,
                            backgroundColor: telephone.couleur,
                            child: const Icon(
                              Icons.smartphone,
                              color: Colors.white,
                              size: 52,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            telephone.nom,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text(
                            '${telephone.prix.toStringAsFixed(0)} FCFA',
                            style: const TextStyle(
                              color: Color(0xFF1F7A96),
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 10),
            FilledButton.icon(
              onPressed: () => Navigator.pushNamed(context, '/telephones'),
              icon: const Icon(Icons.grid_view),
              label: const Text('Voir tous les téléphones'),
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
