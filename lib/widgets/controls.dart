import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/canvas_provider.dart';
import '../utils/image_exporter.dart';

class Controls extends StatelessWidget {
  final GlobalKey? exportKey;

  const Controls({super.key, this.exportKey});

  @override
  Widget build(BuildContext context) {
    return Consumer<CanvasProvider>(
      builder: (context, canvas, child) {
        return Wrap(
          spacing: 8,
          runSpacing: 8,
          alignment: WrapAlignment.center,
          children: [
            ElevatedButton.icon(
              onPressed: canvas.isPlayingTimelapse
                  ? null
                  : () {
                      canvas.playTimelapse();
                    },
              icon: const Icon(Icons.play_arrow),
              label: const Text("Timelapse"),
            ),
            ElevatedButton.icon(
              onPressed: () async {
                if (exportKey != null) {
                  await ImageExporter.exportToImage(exportKey!);
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Image exported!")),
                    );
                  }
                }
              },
              icon: const Icon(Icons.download),
              label: const Text("Export PNG"),
            ),
            OutlinedButton.icon(
              onPressed: () {
                canvas.clearCanvas();
              },
              icon: const Icon(Icons.delete_outline),
              label: const Text("Clear"),
              style: OutlinedButton.styleFrom(foregroundColor: Colors.red),
            ),
          ],
        );
      },
    );
  }
}
