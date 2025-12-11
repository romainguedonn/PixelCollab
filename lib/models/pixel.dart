import 'package:flutter/material.dart';

class Pixel {
  Color color;
  final DateTime lastModified;

  Pixel({
    required this.color,
    required this.lastModified,
  });

  // Pour la grille vide initiale
  factory Pixel.empty() {
    return Pixel(
      color: Colors.white,
      lastModified: DateTime.now(),
    );
  }

  // Copie pour l'immutabilité si besoin (ou juste pour l'historique)
  Pixel copyWith({
    Color? color,
    DateTime? lastModified,
  }) {
    return Pixel(
      color: color ?? this.color,
      lastModified: lastModified ?? this.lastModified,
    );
  }
}
