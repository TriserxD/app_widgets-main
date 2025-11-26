import 'package:flutter/material.dart';

class ButtonsScreen extends StatelessWidget {
  const ButtonsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Botones ")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            FilledButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.facebook, size: 28),
              label: const Text("Facebook"),
            ),
            const SizedBox(height: 15),

            FilledButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.camera_alt, size: 28),
              label: const Text("Instagram"),
            ),
            const SizedBox(height: 15),

            ElevatedButton(
              onPressed: () {},
              child: const Text(
                "otros",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
