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

    // 🌸 Delay sesuai NIM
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
    // 🌸 FEMININE COLORS
    const Color softPink = Color(0xFFFF5DA2);
    const Color babyPink = Color(0xFFFFC1DD);
    const Color darkPink = Color(0xFFC2185B);

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFFFF5FA), Color(0xFFFFE4F1), Color(0xFFFFD3E8)],

            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),

        child: Stack(
          children: [
            // 🌸 GLOW BACKGROUND
            Positioned(top: -80, left: -80, child: _glowCircle(babyPink)),

            Positioned(bottom: -80, right: -80, child: _glowCircle(softPink)),

            // 🌸 CENTER CONTENT
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,

                children: [
                  // 🌸 ANIMATED LOGO
                  AnimatedBuilder(
                    animation: _controller,

                    builder: (context, child) {
                      return Container(
                        padding: const EdgeInsets.all(28),

                        decoration: BoxDecoration(
                          shape: BoxShape.circle,

                          gradient: const LinearGradient(
                            colors: [softPink, babyPink],
                          ),

                          boxShadow: [
                            BoxShadow(
                              color: softPink.withValues(alpha: 0.5),

                              blurRadius: 30 + (_controller.value * 20),

                              spreadRadius: 5,
                            ),
                          ],
                        ),

                        child: const Icon(
                          Icons.favorite_rounded,
                          size: 75,
                          color: Colors.white,
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 35),

                  // 🌸 NAME
                  const Text(
                    'ANISA DWI NURHIKMAH',
                    textAlign: TextAlign.center,

                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2,
                      color: darkPink,
                    ),
                  ),

                  const SizedBox(height: 10),

                  // 🌸 SUBTITLE
                  Text(
                    'BEAUTY STORE SYSTEM',
                    style: TextStyle(
                      fontSize: 12,
                      letterSpacing: 3,
                      color: darkPink.withValues(alpha: 0.7),
                    ),
                  ),

                  const SizedBox(height: 50),

                  // 🌸 PROGRESS BAR
                  SizedBox(
                    width: 170,

                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),

                      child: const LinearProgressIndicator(
                        minHeight: 6,
                        backgroundColor: Colors.white,
                        valueColor: AlwaysStoppedAnimation<Color>(softPink),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // 🌸 NIM
                  const Text(
                    'NIM : 20123018',
                    style: TextStyle(
                      color: Colors.black54,
                      letterSpacing: 1,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),

            // 🌸 FOOTER
            const Positioned(
              bottom: 40,
              left: 0,
              right: 0,

              child: Center(
                child: Text(
                  'LOADING APPLICATION...',
                  style: TextStyle(
                    color: Colors.black38,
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

  // 🌸 GLOW CIRCLE
  Widget _glowCircle(Color color) {
    return Container(
      width: 220,
      height: 220,

      decoration: BoxDecoration(
        shape: BoxShape.circle,

        color: color.withValues(alpha: 0.15),

        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.4),
            blurRadius: 90,
            spreadRadius: 25,
          ),
        ],
      ),
    );
  }
}
