import 'package:flutter/material.dart';

class SlidersScreen extends StatefulWidget {
  const SlidersScreen({super.key});

  @override
  State<SlidersScreen> createState() => _SlidersScreenState();
}

class _SlidersScreenState extends State<SlidersScreen> {
  double slider1 = 30;
  double sliderLimitado = 2;
  double sliderValores = 50;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Sliders")),
      body: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "volumen",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            Row(
              children: [
                const Icon(Icons.volume_down),
                Expanded(
                  child: Slider(
                    value: slider1,
                    min: 0,
                    max: 100,
                    onChanged: (v) => setState(() => slider1 = v),
                  ),
                ),
                const Icon(Icons.volume_up),
              ],
            ),
            Text("Valor: ${slider1.toInt()}"),
            const SizedBox(height: 25),

            const Text(
              "Nivel de ventilaicon ",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            Row(
              children: [
                const Icon(Icons.remove_circle_outline),
                Expanded(
                  child: Slider(
                    value: sliderLimitado,
                    min: 0,
                    max: 15,
                    divisions: 15,
                    label: sliderLimitado.toInt().toString(),
                    onChanged: (v) => setState(() => sliderLimitado = v),
                  ),
                ),
                const Icon(Icons.add_circle_outline),
              ],
            ),
            Text("Valor: ${sliderLimitado.toInt()}"),
            const SizedBox(height: 25),

            const Text(
              "Temperatura",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            Row(
              children: [
                const Icon(Icons.ac_unit),
                Expanded(
                  child: Slider(
                    value: sliderValores,
                    min: -100,
                    max: 100,
                    label: "${sliderValores.toInt()} C",
                    onChanged: (v) => setState(() => sliderValores = v),
                  ),
                ),
                const Icon(Icons.wb_sunny),
              ],
            ),
            Text("Temperatura: ${sliderValores.toInt()} C"),
          ],
        ),
      ),
    );
  }
}
