// retro_camera_1bit_view.dart
import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:light_meter_app/stores/camera_provider.dart';
import 'package:provider/provider.dart';

class RetroCamera1BitView extends StatefulWidget {
  const RetroCamera1BitView({Key? key}) : super(key: key);

  @override
  State<RetroCamera1BitView> createState() => _RetroCamera1BitViewState();
}

class _RetroCamera1BitViewState extends State<RetroCamera1BitView> {
  ui.Image? _processedImage;
  bool _isProcessing = false;
  // int _rotationDegrees = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = context.read<CameraProvider>();
      provider.initCamera().then((_) {
        provider.controller?.startImageStream((img){
          provider.setImage(img);
          _processFrame(img);
        });
      });
    });
  }

  void _processFrame(CameraImage image) async {
    if (_isProcessing) return;
    _isProcessing = true;

    try {
      final width = image.width;
      final height = image.height;
      final yPlane = image.planes[0].bytes;

      final pixels = Uint8List(width * height * 4);

      for (int i = 0; i < width * height; i++) {
        final luminance = yPlane[i];
        final isLight = luminance > 128;
        final color = isLight ? 0xFFCADC9F : 0xFF306230;

        pixels[i * 4 + 0] = (color >> 16) & 0xFF;
        pixels[i * 4 + 1] = (color >> 8) & 0xFF;
        pixels[i * 4 + 2] = color & 0xFF;
        pixels[i * 4 + 3] = 0xFF;
      }

      final ui.ImmutableBuffer buffer =
          await ui.ImmutableBuffer.fromUint8List(pixels);
      final descriptor = ui.ImageDescriptor.raw(
        buffer,
        width: width,
        height: height,
        pixelFormat: ui.PixelFormat.rgba8888,
      );
      final codec = await descriptor.instantiateCodec();
      final frameInfo = await codec.getNextFrame();

      if (mounted) {
        setState(() {
          _processedImage = frameInfo.image;
        });
      }

      buffer.dispose();
    } catch (e) {
      debugPrint("Error processing camera frame: $e");
    }

    _isProcessing = false;
  }

  @override
  Widget build(BuildContext context) {
    if (_processedImage == null) {
      return const Center(child: CircularProgressIndicator());
    }

    return AspectRatio(
      aspectRatio: 1,
      child: CustomPaint(
        painter: _ImagePainter(_processedImage!),
        size: Size.infinite,
      ),
    );
  }
}

class _ImagePainter extends CustomPainter {
  final ui.Image image;

  _ImagePainter(this.image);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint();
    final src = Rect.fromLTWH(0, 0, image.width.toDouble(), image.height.toDouble());
    final dst = Rect.fromLTWH(0, 0, size.width, size.height);
    canvas.drawImageRect(image, src, dst, paint);
  }

  @override
  bool shouldRepaint(_ImagePainter oldDelegate) => true;
}
