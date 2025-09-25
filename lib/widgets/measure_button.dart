// measure_button.dart
import 'package:flutter/material.dart';
import 'package:light_meter_app/stores/camera_provider.dart';
import 'package:light_meter_app/stores/lux.dart';
import 'package:provider/provider.dart';
import '../theme.dart';

class MeasureButton extends StatelessWidget {
  const MeasureButton({Key? key}) : super(key: key);

  void _luxCameraImage(BuildContext context, List<int> yPlane) {
    // hitung rata-rata luminance
    final avg = yPlane.reduce((a, b) => a + b) / yPlane.length;
    context.read<LuxStore>().setLux(avg);
  }

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        final provider = context.read<CameraProvider>();
        // final controller = provider.controller;

        // if (controller != null && !controller.value.isStreamingImages) {
        //   // ambil 1 frame terakhir dari stream
        //   controller.startImageStream((image) {
        //   debugPrint('streaming...');
        //     _luxCameraImage(context, image.planes[0].bytes);
        //   });
        // }
        final imag = provider.image;
        if (imag != null) {
          _luxCameraImage(context, imag.planes[0].bytes);
        }
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: gbButtonBg,
        shape: const StadiumBorder(),
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
      ),
      child: const Text(
        "Measure",
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
    );
  }
}
