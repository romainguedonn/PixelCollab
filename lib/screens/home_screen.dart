import 'package:flutter/material.dart';
import '../widgets/pixel_grid.dart';
import '../widgets/color_palette.dart';
import '../widgets/controls.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final GlobalKey _gridKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("PixelCollab"),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: Column(
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Center(
                    child: RepaintBoundary(
                      key: _gridKey,
                      child: const PixelGrid(),
                    ),
                  ),
                ),
              ),
              const Divider(height: 1),
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 8.0),
                child: ColorPalette(),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 24.0, top: 8.0),
                child: Controls(exportKey: _gridKey),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
