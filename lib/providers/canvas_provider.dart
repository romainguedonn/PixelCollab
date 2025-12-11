import 'package:flutter/material.dart';
import '../models/pixel.dart';
import 'dart:async';

class CanvasProvider with ChangeNotifier {
  static const int gridSize = 32;
  List<Pixel> _pixels = [];
  Color _selectedColor = Colors.black;

  // Historique pour Undo/Redo (optionnel, mais demandé "Historique des dernières modifications")
  // Pour l'instant, stockons une liste de logs pour le "Timelapse" et l'historique textuel.
  // Et une liste d'états complets pour le timelapse pourrait être lourde, on stockera les deltas.

  final List<List<Pixel>> _historySnapshots =
      []; // Pour le timelapse, on peut sauvegarder périodiquement ou à chaque coup.
  // Optimisation: Sauvegarder uniquement les actions (index, ancienneCouleur, nouvelleCouleur) serait mieux pour la mémoire.
  // Mais pour un POC 32x32, copier la liste (1024 items) n'est pas catastrophique. Faisons simple.

  List<Pixel> get pixels => _pixels;
  Color get selectedColor => _selectedColor;

  CanvasProvider() {
    _initializeGrid();
  }

  void _initializeGrid() {
    _pixels = List.generate(gridSize * gridSize, (index) => Pixel.empty());
    notifyListeners();
  }

  void selectColor(Color color) {
    _selectedColor = color;
    notifyListeners();
  }

  void colorPixel(int index) {
    if (index < 0 || index >= _pixels.length) return;

    // Sauvegarde pour historique avant modif
    _recordHistory();

    final newPixel = _pixels[index].copyWith(
      color: _selectedColor,
      lastModified: DateTime.now(),
    );

    _pixels[index] = newPixel;
    notifyListeners();
  }

  void _recordHistory() {
    // Copie profonde de la liste actuelle
    _historySnapshots.add(_pixels.map((p) => p.copyWith()).toList());
  }

  // Timelapse logic (simplifiée)
  bool _isPlayingTimelapse = false;
  bool get isPlayingTimelapse => _isPlayingTimelapse;

  Future<void> playTimelapse() async {
    if (_isPlayingTimelapse) return;
    _isPlayingTimelapse = true;
    notifyListeners();

    // On sauvegarde l'état actuel pour le restaurer à la fin ?
    // Ou le timelapse est juste une visualisation.
    // Disons qu'on visualise en modifiant l'état affiché temporairement.

    final currentState = _pixels.map((p) => p.copyWith()).toList();

    // Reset to blank for visualization starts usually from beginning
    // Ou on joue l'historique sauvegardé.

    for (var snapshot in _historySnapshots) {
      if (!_isPlayingTimelapse) break; // Interruption possible
      _pixels = snapshot;
      notifyListeners();
      await Future.delayed(const Duration(milliseconds: 100));
    }
    // Afficher l'état final (le courant avant timelapse)
    _pixels = currentState;
    _isPlayingTimelapse = false;
    notifyListeners();
  }

  void clearCanvas() {
    _recordHistory();
    _initializeGrid();
  }
}
