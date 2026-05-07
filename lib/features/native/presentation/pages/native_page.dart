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

  // 💙 GET BATTERY
  Future<void> _getBatteryLevel() async {
    try {
      final int result = await platform.invokeMethod('getBatteryLevel');

      setState(() {
        _batteryRawValue = result;
        _batteryDisplay = '$result%';
      });
    } on PlatformException catch (e) {
      setState(() {
        _batteryDisplay = "Err";
      });

      debugPrint("Error: ${e.message}");
    }
  }

  // 💙 SHOW TOAST
  Future<void> _showNativeToast() async {
    try {
      await platform.invokeMethod('showToast', {
        "message": "ANISA DWI NURHIKMAH 💙",
      });
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    // 💙 ESTETIK BLUE COLORS
    const Color softBlue = Color(0xFF6EC6FF);

    const Color skyBlue = Color(0xFFEAF6FF);

    const Color darkBlue = Color(0xFF1565C0);

    return Scaffold(
      backgroundColor: Colors.white,

      // 💙 APPBAR
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,

        title: const Text(
          'ANISA DEVICE',
          style: TextStyle(
            color: darkBlue,
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
          ),
        ),
      ),

      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.white, Color(0xFFF4FAFF)],

            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),

        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),

          child: Column(
            children: [
              // 💙 BATTERY CARD
              Container(
                width: double.infinity,

                padding: const EdgeInsets.symmetric(vertical: 40),

                decoration: BoxDecoration(
                  color: Colors.white,

                  borderRadius: BorderRadius.circular(30),

                  boxShadow: [
                    BoxShadow(
                      color: softBlue.withValues(alpha: 0.25),

                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),

                child: Column(
                  children: [
                    Text(
                      "BATTERY STATUS",
                      style: TextStyle(
                        color: darkBlue.withValues(alpha: 0.7),

                        fontSize: 11,
                        letterSpacing: 2,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 30),

                    // 💙 BATTERY ICON
                    _buildBatteryIcon(softBlue),

                    const SizedBox(height: 20),

                    Text(
                      _batteryDisplay,
                      style: const TextStyle(
                        color: Colors.black87,
                        fontSize: 48,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    Text(
                      "POWER LEVEL",
                      style: TextStyle(
                        color: darkBlue,
                        fontSize: 11,
                        letterSpacing: 1,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 40),

              // 💙 BUTTON CARD
              _buildCard(
                title: "CHECK BATTERY",
                subtitle: "Retrieve battery information",

                icon: Icons.battery_charging_full,

                color: softBlue,

                onTap: _getBatteryLevel,
              ),

              const SizedBox(height: 18),

              _buildCard(
                title: "SHOW MESSAGE",
                subtitle: "Send toast notification",

                icon: Icons.favorite,

                color: softBlue,

                onTap: _showNativeToast,
              ),

              const SizedBox(height: 40),

              Text(
                "CONNECTED WITH METHOD CHANNEL",
                style: TextStyle(
                  color: Colors.black45,
                  fontSize: 10,
                  letterSpacing: 1,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // 💙 BATTERY ICON
  Widget _buildBatteryIcon(Color color) {
    return Container(
      width: 150,
      height: 60,

      decoration: BoxDecoration(
        color: Colors.white,

        border: Border.all(color: color, width: 2),

        borderRadius: BorderRadius.circular(14),
      ),

      child: Stack(
        children: [
          // 💙 BATTERY BAR
          AnimatedContainer(
            duration: const Duration(milliseconds: 500),

            width: (_batteryRawValue / 100) * 150,

            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [color, color.withValues(alpha: 0.4)],
              ),

              borderRadius: BorderRadius.circular(12),
            ),
          ),

          // 💙 ICON
          const Center(child: Icon(Icons.bolt, color: Colors.white, size: 28)),
        ],
      ),
    );
  }

  // 💙 CARD BUTTON
  Widget _buildCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    const Color darkBlue = Color(0xFF1565C0);

    const Color skyBlue = Color(0xFFEAF6FF);

    return GestureDetector(
      onTap: onTap,

      child: Container(
        padding: const EdgeInsets.all(20),

        decoration: BoxDecoration(
          color: Colors.white,

          borderRadius: BorderRadius.circular(24),

          boxShadow: [
            BoxShadow(
              color: color.withValues(alpha: 0.2),

              blurRadius: 15,
              offset: const Offset(0, 8),
            ),
          ],
        ),

        child: Row(
          children: [
            // 💙 ICON
            Container(
              padding: const EdgeInsets.all(14),

              decoration: BoxDecoration(
                color: skyBlue,

                borderRadius: BorderRadius.circular(16),
              ),

              child: Icon(icon, color: darkBlue, size: 28),
            ),

            const SizedBox(width: 16),

            // 💙 TEXT
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: darkBlue,
                    fontWeight: FontWeight.bold,

                    fontSize: 15,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  subtitle,
                  style: const TextStyle(color: Colors.black54, fontSize: 11),
                ),
              ],
            ),

            const Spacer(),

            Icon(Icons.chevron_right_rounded, color: darkBlue),
          ],
        ),
      ),
    );
  }
}
