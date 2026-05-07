import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    // Delay sesuai NIM (20123009 → 9 detik)
    Future.delayed(const Duration(seconds: 9), () {
      if (mounted) context.go('/');
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const Color neonPurple = Color(0xFF7F00FF);
    const Color neonBlue = Color(0xFF00E5FF);

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF05010A), Color(0xFF0F0524), Color(0xFF1A0B3A)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Stack(
          children: [
            // 🔥 Glow Background
            Positioned(top: -80, left: -80, child: _glowCircle(neonPurple)),
            Positioned(bottom: -80, right: -80, child: _glowCircle(neonBlue)),

            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // 🔥 Animated Neon Logo
                  AnimatedBuilder(
                    animation: _controller,
                    builder: (context, child) {
                      return Container(
                        padding: const EdgeInsets.all(25),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: LinearGradient(
                            colors: [neonPurple, neonBlue],
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: neonPurple.withValues(alpha: 0.6),
                              blurRadius: 30 + (_controller.value * 20),
                              spreadRadius: 5,
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.flash_on_rounded,
                          size: 70,
                          color: Colors.white,
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 30),

                  // 🔥 Nama
                  const Text(
                    'DEDEN TIO',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 4,
                      color: Colors.white,
                    ),
                  ),

                  const SizedBox(height: 8),

                  // 🔥 Subtitle
                  Text(
                    'FUTURE STORE SYSTEM',
                    style: TextStyle(
                      fontSize: 12,
                      letterSpacing: 3,
                      color: neonBlue.withValues(alpha: 0.8),
                    ),
                  ),

                  const SizedBox(height: 50),

                  // 🔥 Progress futuristic
                  SizedBox(
                    width: 150,
                    child: LinearProgressIndicator(
                      minHeight: 4,
                      backgroundColor: Colors.white10,
                      valueColor: const AlwaysStoppedAnimation<Color>(neonBlue),
                    ),
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    'NIM: 20123009',
                    style: TextStyle(color: Colors.white38, letterSpacing: 1),
                  ),
                ],
              ),
            ),

            // 🔥 Footer
            const Positioned(
              bottom: 40,
              left: 0,
              right: 0,
              child: Center(
                child: Text(
                  'SYSTEM INITIALIZING...',
                  style: TextStyle(
                    color: Colors.white24,
                    fontSize: 10,
                    letterSpacing: 2,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _glowCircle(Color color) {
    return Container(
      width: 200,
      height: 200,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color.withValues(alpha: 0.15),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.4),
            blurRadius: 80,
            spreadRadius: 20,
          ),
        ],
      ),
    );
  }
}
