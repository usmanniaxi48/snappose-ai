import 'package:flutter/material.dart';

class PhoneGalleryScreen extends StatelessWidget {
  const PhoneGalleryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final tones = List.generate(
      30,
      (i) => Color.lerp(
        const Color(0xFFFBD3CE),
        const Color(0xFFE8705F),
        (i % 6) / 5,
      )!,
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Recents'), centerTitle: true),
      body: GridView.builder(
        padding: const EdgeInsets.all(2),
        itemCount: tones.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 2,
          mainAxisSpacing: 2,
        ),
        itemBuilder: (context, index) {
          return Container(
            color: tones[index],
            child: Center(
              child: Icon(
                Icons.image_outlined,
                color: Colors.white.withValues(alpha: 0.8),
              ),
            ),
          );
        },
      ),
    );
  }
}
