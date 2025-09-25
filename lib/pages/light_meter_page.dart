import 'package:flutter/material.dart';
import 'package:light_meter_app/stores/lux.dart';
import 'package:light_meter_app/widgets/iso_button.dart';
import 'package:light_meter_app/widgets/measure_button.dart';
import 'package:light_meter_app/widgets/retro_camera_view.dart';
import 'package:light_meter_app/widgets/retro_switch.dart';
// import 'package:light_meter_app/widgets/retro_camera_view.dart';
import '../theme.dart';
import 'package:provider/provider.dart';

class LightMeterPage extends StatelessWidget {
  const LightMeterPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: gbBg,
      body: Center(
        child: Container(
          width: 360,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: gbFrameBg,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.grey.shade400, width: 4),
            boxShadow: [
              BoxShadow(
                color: gbFrameShadow,
                offset: const Offset(10, 10),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // OFF • ON
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "OFF • ON",
                        style: TextStyle(fontSize: 10, color: Colors.grey),
                      ),
                      const SizedBox(height: 8),
                      const RetroSwitch()
                    ]
                  ),
                  SizedBox(
                    width: 50,
                    height: 50,
                    child: RetroCameraView(),
                  ),
                ],
              ),

              const SizedBox(height: 10),

              // Screen Bezel
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: gbScreenBezel,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: const [
                    BoxShadow(
                      color: gbScreenBezelShadow,
                      offset: Offset(-3, -3),
                    ),
                    BoxShadow(
                      color: gbGrayButtonHighlight,
                      offset: Offset(3, 3),
                      blurRadius: 0,
                      spreadRadius: 0,
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    // Stereo Text
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "LIGHT INTENSITY",
                          style: TextStyle(fontSize: 10, color: Colors.white),
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),

                    // Screen
                    Container(
                      height: 250,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: gbBg,
                        border: Border.all(color: Colors.black, width: 2),
                      ),
                      child: Stack(
                        children: [
                          // Battery
                          Positioned(
                            top: 4,
                            left: 4,
                            child: Row(
                              children: [
                                Container(
                                  width: 8,
                                  height: 8,
                                  decoration: BoxDecoration(
                                    color: Colors.red,
                                    border: Border.all(
                                        color: Colors.black.withOpacity(0.5)),
                                    borderRadius: BorderRadius.circular(50),
                                  ),
                                ),
                                const SizedBox(width: 4),
                                const Text(
                                  "CAMERA",
                                  style: TextStyle(
                                    fontSize: 10,
                                    color: gbTextDark,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          // Main LUX content
                          Center(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                Text(
                                  "LUX",
                                  style: TextStyle(
                                    fontSize: 32,
                                    fontWeight: FontWeight.bold,
                                    color: gbTextDark,
                                  )
                                ),
                                Text(
                                  context.watch<LuxStore>().lux.toStringAsFixed(2),
                                  style: TextStyle(
                                    fontSize: 32,
                                    fontWeight: FontWeight.bold,
                                    color: gbTextDark,
                                  )
                                ),
                                // Expanded(
                                //   child: const RetroCameraView()
                                // ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: [
                                    Column(
                                      children: [
                                        Text("ISO",
                                            style: TextStyle(
                                                fontSize: 12,
                                                color: gbTextDark)),
                                        Text('${context.watch<LuxStore>().iso.toInt()}',
                                            style: TextStyle(
                                                fontSize: 16,
                                                color: gbTextDark)),
                                      ],
                                    ),
                                    Column(
                                      children: [
                                        Text("F",
                                            style: TextStyle(
                                                fontSize: 12,
                                                color: gbTextDark)),
                                        Text(context.watch<LuxStore>().fLabel,
                                            style: TextStyle(
                                                fontSize: 16,
                                                color: gbTextDark)),
                                      ],
                                    ),
                                    Column(
                                      children: [
                                        Text("S",
                                            style: TextStyle(
                                                fontSize: 12,
                                                color: gbTextDark)),
                                        Text(context.watch<LuxStore>().shutterLabel,
                                            style: TextStyle(
                                                fontSize: 16,
                                                color: gbTextDark)),
                                      ],
                                    ),
                                  ],
                                )
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // Title
              const Text(
                "LIGHT METER™",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: gbGrayButtonHighlight,
                  letterSpacing: 2,
                ),
              ),

              // Text(
              //   '${context.watch<LuxStore>().lux.toStringAsFixed(2)} LUX',
              //   style: TextStyle(
              //     fontSize: 32,
              //     fontWeight: FontWeight.bold,
              //     color: Colors.white,
              //     letterSpacing: 2,
              //   )
              // ),

              const SizedBox(height: 24),

              // Buttons
              Column(
                children: [
                  // ElevatedButton(
                  //   onPressed: () {},
                  //   style: ElevatedButton.styleFrom(
                  //     backgroundColor: gbButtonBg,
                  //     shape: const StadiumBorder(),
                  //     padding: const EdgeInsets.symmetric(
                  //         horizontal: 40, vertical: 16),
                  //   ),
                  //   child: const Text(
                  //     "Measure",
                  //     style: TextStyle(
                  //       fontSize: 14,
                  //       fontWeight: FontWeight.bold,
                  //       color: Colors.white,
                  //     ),
                  //   ),
                  // ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Column(
                        children: [
                          IsoButton(),
                      ]),
                      Column(
                        children: [
                          MeasureButton(),
                          const SizedBox(height: 16),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              ElevatedButton(
                                onPressed: () {
                                  context.read<LuxStore>().prevOption();
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: gbGrayButtonBg,
                                  shape: const StadiumBorder(),
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 20, vertical: 16),
                                ),
                                child: const Text(
                                  "<",
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                              const SizedBox(width: 16),
                              ElevatedButton(
                                onPressed: () {
                                  context.read<LuxStore>().nextOption();
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: gbGrayButtonBg,
                                  shape: const StadiumBorder(),
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 20, vertical: 16),
                                ),
                                child: const Text(
                                  ">",
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                            ],
                          ),
                        ]
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // PHONE text
              const Text(
                "PHONE",
                style: TextStyle(fontSize: 10, color: Colors.grey),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
