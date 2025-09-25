import 'package:camera/camera.dart';
import 'package:flutter/material.dart';

class CameraProvider extends ChangeNotifier {
  CameraController? controller;
  Future<void>? initializeControllerFuture;

  bool _isCameraOn = false;
  bool get isCameraOn => _isCameraOn;

  CameraImage? _image;
  CameraImage? get image => _image;

  Future<void> initCamera() async {
    final cameras = await availableCameras();
    final backCamera =
        cameras.firstWhere((c) => c.lensDirection == CameraLensDirection.back);

    controller = CameraController(
      backCamera,
      ResolutionPreset.low,
      enableAudio: false,
    );

    initializeControllerFuture = controller!.initialize();
    await initializeControllerFuture;

    _isCameraOn = true;
    notifyListeners();
  }

  void setImage(CameraImage? value) {
    _image = value;
    notifyListeners();
  }

  double calculateAverage(List<int> yPlane) {
    // hitung rata-rata luminance
    final avg = yPlane.reduce((a, b) => a + b) / yPlane.length;
    return avg;
  }

  /// Toggle kamera nyala/mati
  Future<void> toggleTurnOnOffCamera() async {
    if (_isCameraOn) {
      await controller?.dispose();
      controller = null;
      _isCameraOn = false;
      notifyListeners();
    } else {
      await initCamera();
    }
  }

  @override
  void dispose() {
    controller?.dispose();
    super.dispose();
  }
}
