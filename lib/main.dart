import 'package:flutter/material.dart';
import 'package:light_meter_app/pages/light_meter_page.dart';
import 'package:light_meter_app/stores/camera_provider.dart';
import 'package:light_meter_app/stores/lux.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CameraProvider()),
        ChangeNotifierProvider(create: (_) => LuxStore()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Light Meter',
      home: const LightMeterPage(),
      debugShowCheckedModeBanner: false,
      theme: ThemeData(fontFamily: 'PressStart2P'),
    );
  }
}