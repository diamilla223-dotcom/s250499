import 'package:flutter/material.dart';

class Telephone {
  const Telephone({
    required this.nom,
    required this.marque,
    required this.prix,
    required this.memoire,
    required this.description,
    required this.couleur,
  });

  final String nom;
  final String marque;
  final double prix;
  final String memoire;
  final String description;
  final Color couleur;
}

const telephones = <Telephone>[
  Telephone(
    nom: 'iPhone 15',
    marque: 'Apple',
    prix: 899000,
    memoire: '128 Go',
    description: 'Un smartphone avec une belle interface',
    couleur: Color(0xFF9EB8D7),
  ),
  Telephone(
    nom: 'Galaxy S24',
    marque: 'Samsung',
    prix: 849000,
    memoire: '256 Go',
    description:
        'Performance, écran lumineux et outils Galaxy AI dans un format compact.',
    couleur: Color(0xFF9B9EC9),
  ),
  Telephone(
    nom: 'iphone 18',
    marque: 'Apple',
    prix: 800000,
    memoire: '256 Go',
    description:
        'Une expérience photo haut de gamme avec un écran AMOLED fluide.',
    couleur: Color(0xFFD19A83),
  ),
  Telephone(
    nom: 'Pixel 8',
    marque: 'Google',
    prix: 649000,
    memoire: '128 Go',
    description:
        'Un smartphone avec appareil photo avancé et fonctionnalités d\'IA de Google.',
    couleur: Color(0xFF8DB8A4),
  ),
  Telephone(
    nom: 'Honor 90',
    marque: 'Honor',
    prix: 399000,
    memoire: '256 Go',
    description:
        'Grand écran AMOLED, appareil photo polyvalent et batterie longue durée.',
    couleur: Color(0xFFA8C8D2),
  ),
];
