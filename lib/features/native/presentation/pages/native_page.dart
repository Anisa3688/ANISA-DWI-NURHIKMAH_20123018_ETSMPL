import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class NativePage extends StatefulWidget {
  const NativePage({super.key});

  @override
  State<NativePage> createState() => _NativePageState();
}

class _NativePageState extends State<NativePage> {
  static const platform = MethodChannel('utd.ac.id/native_jembatan');

  String _batteryDisplay = '--';
  int _batteryRawValue = 0;

  Future<void> _getBatteryLevel() async {
    try {
      final int result = await platform.invokeMethod('getBatteryLevel');
      setState(() {
        _batteryRawValue = result;
        _batteryDisplay = '$result%';
      });
    } on PlatformException catch (e) {
      setState(() => _batteryDisplay = "Err");
      debugPrint("Error: ${e.message}");
    }
  }

  Future<void> _showNativeToast() async {
    try {
      await platform.invokeMethod('showToast', {
        "message": "DEDEN TIO - 20123009 🚀",
      });
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    const Color neon = Color(0xFF00FFCC);

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text('CYBER HARDWARE', style: TextStyle(letterSpacing: 2)),
        backgroundColor: Colors.black,
        centerTitle: true,
      ),

      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.black, Color(0xFF050505)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              // 🔋 BATTERY CORE
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 40),
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(25),
                  border: Border.all(color: neon),
                  boxShadow: [
                    BoxShadow(
                      color: neon.withOpacity(0.5),
                      blurRadius: 25,
                      spreadRadius: -10,
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Text(
                      "ENERGY CORE",
                      style: TextStyle(
                        color: neon.withOpacity(.6),
                        fontSize: 10,
                        letterSpacing: 2,
                      ),
                    ),
                    const SizedBox(height: 30),

                    _buildBatteryIcon(neon),

                    const SizedBox(height: 20),

                    Text(
                      _batteryDisplay,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 48,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    Text(
                      "POWER LEVEL",
                      style: TextStyle(
                        color: neon,
                        fontSize: 10,
                        letterSpacing: 1,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 40),

              _buildCard(
                title: "SCAN BATTERY",
                subtitle: "Retrieve power data from system",
                icon: Icons.bolt,
                color: neon,
                onTap: _getBatteryLevel,
              ),

              const SizedBox(height: 16),

              _buildCard(
                title: "TRIGGER SIGNAL",
                subtitle: "Send native toast command",
                icon: Icons.wifi_tethering,
                color: neon,
                onTap: _showNativeToast,
              ),

              const SizedBox(height: 40),

              Text(
                "SYSTEM LINKED VIA METHOD CHANNEL",
                style: TextStyle(
                  color: Colors.white24,
                  fontSize: 9,
                  letterSpacing: 1,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // 🔋 CYBER BATTERY
  Widget _buildBatteryIcon(Color neon) {
    return Container(
      width: 140,
      height: 60,
      decoration: BoxDecoration(
        border: Border.all(color: neon),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Stack(
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 500),
            width: (_batteryRawValue / 100) * 140,
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: [neon, neon.withOpacity(0.3)]),
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          Center(child: Icon(Icons.bolt, color: Colors.black, size: 30)),
        ],
      ),
    );
  }

  // 🔲 CYBER CARD
  Widget _buildCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: color),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.4),
              blurRadius: 20,
              spreadRadius: -5,
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(icon, color: color, size: 30),
            const SizedBox(width: 16),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: color,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                Text(
                  subtitle,
                  style: const TextStyle(color: Colors.white38, fontSize: 11),
                ),
              ],
            ),

            const Spacer(),

            Icon(Icons.chevron_right, color: color),
          ],
        ),
      ),
    );
  }
}
