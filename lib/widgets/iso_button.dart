import 'package:flutter/material.dart';
import 'package:light_meter_app/stores/lux.dart';
import 'package:provider/provider.dart';
import 'dart:math';

class IsoButton extends StatefulWidget {
  const IsoButton({Key? key}) : super(key: key);

  @override
  State<IsoButton> createState() => _IsoButtonState();
}

class _IsoButtonState extends State<IsoButton> {
  double _angle = 0.0; // rotasi dalam radian

  // daftar ISO umum
  final List<int> isoSteps = [100, 200, 400, 800, 1600, 3200];
  int currentIndex = 0;

  void _onPanUpdate(BuildContext context, DragUpdateDetails details) {
    setState(() {
      _angle += details.delta.dx * 0.01;
      _angle -= details.delta.dy * 0.01;

      // Normalisasi ke range 0..2π
      double normalized = _angle % (2 * pi);
      if (normalized < 0) normalized += 2 * pi;

      // Bagi lingkaran jadi segmen sesuai jumlah ISO
      int newIndex = (normalized / (2 * pi) * isoSteps.length).floor();

      if (newIndex != currentIndex) {
        currentIndex = newIndex;
        int newIso = isoSteps[currentIndex];
        context.read<LuxStore>().setIso(newIso.toDouble());
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text(
          "ISO",
          style: TextStyle(fontSize: 12, color: Colors.black87),
        ),
        const SizedBox(height: 8),
        GestureDetector(
          onPanUpdate: (details) => _onPanUpdate(context, details),
          child: SizedBox(
            width: 80,
            height: 80,
            child: Stack(
              alignment: Alignment.center,
              children: [
                // --- Layer bayangan belakang ---
                Container(
                  width: 80,
                  height: 80,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black54,
                        offset: Offset(2, 2),
                      ),
                      BoxShadow(
                        color: Color(0xFF555555),
                        offset: Offset(-2, -2),
                      ),
                    ],
                  ),
                ),

                // --- Layer tombol yang berputar ---
                Transform.rotate(
                  angle: _angle,
                  child: Container(
                    width: 80,
                    height: 80,
                    decoration: const BoxDecoration(
                      color: Color(0xFFE0E0E0), // gb-dpad-bg
                      shape: BoxShape.circle,
                    ),
                    child: Stack(
                      alignment: Alignment.topCenter,
                      children: [
                        Positioned(
                          top: 2,
                          child: Container(
                            width: 6,
                            height: 12,
                            decoration: BoxDecoration(
                              color: const Color(0xFF555555),
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
