import 'package:flutter/material.dart';
import 'package:light_meter_app/theme.dart';

class RetroSwitch extends StatefulWidget {
  const RetroSwitch({Key? key}) : super(key: key);

  @override
  State<RetroSwitch> createState() => _RetroSwitchState();
}

class _RetroSwitchState extends State<RetroSwitch> {
  bool _isOn = true;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFFCCCCCC), // var(--gb-gray-button-bg)
        borderRadius: BorderRadius.circular(6),
        boxShadow: const [
          BoxShadow(
            color: Color(0xFF888888), // var(--gb-gray-button-shadow)
            offset: Offset(2, 2),
            blurRadius: 0,
            spreadRadius: 0,
          ),
          BoxShadow(
            color: Color(0xFFE0E0E0), // var(--gb-gray-button-highlight)
            offset: Offset(-2, -2),
            blurRadius: 0,
            spreadRadius: 0,
          ),
        ],
      ),
      child: GestureDetector(
        onTap: () {
          setState(() {
            _isOn = !_isOn;

            // context.read<CameraProvider>().toggleTurnOnOffCamera();
          });
        },
        child: Container(
          width: 32,
          height: 16,
          decoration: BoxDecoration(
            color: _isOn ? gbTextDark : gbDpadBg, // var(--gb-text-dark)
            borderRadius: BorderRadius.circular(4),
            boxShadow: const [
              BoxShadow(
                color: Color(0xFF555555),
                offset: Offset(1, 1),
                blurRadius: 0,
                spreadRadius: 0,
              ),
              BoxShadow(
                color: Color(0xFF1a1a1a),
                offset: Offset(-1, -1),
                blurRadius: 0,
                spreadRadius: 0,
              ),
            ],
          ),
          child: Stack(
            children: [
              AnimatedPositioned(
                duration: const Duration(milliseconds: 100),
                curve: Curves.easeInOut,
                left: _isOn ? 16 : 1,
                top: 1,
                child: Container(
                  width: 14,
                  height: 14,
                  decoration: BoxDecoration(
                    color: const Color(0xFFCCCCCC), // var(--gb-gray-button-bg)
                    borderRadius: BorderRadius.circular(3),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0xFFE0E0E0), // highlight
                        offset: Offset(1, 1),
                        blurRadius: 0,
                      ),
                      BoxShadow(
                        color: Color(0xFFA0A0A0), // inset terang
                        offset: Offset(1, 1),
                        blurRadius: 0,
                        spreadRadius: 0,
                      ),
                      BoxShadow(
                        color: Color(0xFF888888), // inset gelap
                        offset: Offset(-1, -1),
                        blurRadius: 0,
                        spreadRadius: 0,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
