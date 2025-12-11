import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/canvas_provider.dart';

class ColorPalette extends StatelessWidget {
  const ColorPalette({super.key});

  final List<Color> _colors = const [
    Colors.black,
    Colors.white,
    Colors.red,
    Colors.orange,
    Colors.yellow,
    Colors.green,
    Colors.blue,
    Colors.indigo,
    Colors.purple,
    Colors.brown,
    Colors.grey,
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: _colors.length,
        itemBuilder: (context, index) {
          final color = _colors[index];
          return GestureDetector(
            onTap: () {
              Provider.of<CanvasProvider>(
                context,
                listen: false,
              ).selectColor(color);
            },
            child: Consumer<CanvasProvider>(
              builder: (context, canvas, child) {
                final isSelected = canvas.selectedColor == color;
                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 4.0),
                  width: 40,
                  decoration: BoxDecoration(
                    color: color,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isSelected ? Colors.blueAccent : Colors.grey,
                      width: isSelected ? 3.0 : 1.0,
                    ),
                    boxShadow: [
                      if (isSelected)
                        BoxShadow(
                          color: Colors.blueAccent.withAlpha(102),
                          blurRadius: 8,
                          spreadRadius: 2,
                        ),
                    ],
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
