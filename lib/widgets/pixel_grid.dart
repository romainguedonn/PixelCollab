import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/canvas_provider.dart';

class PixelGrid extends StatelessWidget {
  const PixelGrid({super.key});

  @override
  Widget build(BuildContext context) {
    // 32x32 grid
    // Aspect ratio 1 ensures square pixels
    return AspectRatio(
      aspectRatio: 1,
      child: Consumer<CanvasProvider>(
        builder: (context, canvas, child) {
          return GridView.builder(
            physics:
                const NeverScrollableScrollPhysics(), // Disable scrolling inside the grid
            itemCount: CanvasProvider.gridSize * CanvasProvider.gridSize,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: CanvasProvider.gridSize,
              crossAxisSpacing: 0,
              mainAxisSpacing: 0,
            ),
            itemBuilder: (context, index) {
              final pixel = canvas.pixels[index];
              return GestureDetector(
                onTap: () {
                  canvas.colorPixel(index);
                },
                // Pour le "drag to paint" (coloriage continu), on pourrait utiliser onPanUpdate
                // Mais cela complique le mapping coordonnées -> index dans un GridView.
                // Restons simple sur le tap pour l'moment.
                child: Container(
                  decoration: BoxDecoration(
                    color: pixel.color,
                    border: Border.all(
                      color: Colors.grey.withAlpha(25),
                      width: 0.5,
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
