import 'package:flutter/material.dart';
import 'package:web_socket_channel/web_socket_channel.dart';
import 'dart:convert';
import 'package:flutter/foundation.dart';

// 🌸 FUNCTION ISOLATE
int tugasMenghitungBerat(int jumlahLooping) {
  int hasil = 0;

  for (int i = 0; i < jumlahLooping; i++) {
    hasil += i;
  }

  return hasil;
}

class CryptoPage extends StatefulWidget {
  const CryptoPage({super.key});

  @override
  State<CryptoPage> createState() => _CryptoPageState();
}

class _CryptoPageState extends State<CryptoPage> {
  late WebSocketChannel _channel;

  String _currentPrice = '0.00';
  bool _isCalculating = false;

  @override
  void initState() {
    super.initState();

    _channel = WebSocketChannel.connect(
      Uri.parse('wss://data-stream.binance.vision/ws/btcusdt@trade'),
    );
  }

  @override
  void dispose() {
    _channel.sink.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // 🌸 FEMININE COLORS
    const Color softPink = Color(0xFFFF5DA2);
    const Color babyPink = Color(0xFFFFC1DD);
    const Color darkPink = Color(0xFFC2185B);
    const Color bgPink = Color(0xFFFFF3F8);

    return Scaffold(
      backgroundColor: bgPink,

      // 🌸 APPBAR
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,

        title: const Text(
          'ANISA CRYPTO HUB',
          style: TextStyle(
            color: darkPink,
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
          ),
        ),
      ),

      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFFFF3F8), Color(0xFFFFE4F1)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),

        child: Column(
          children: [
            const SizedBox(height: 20),

            // 🌸 HEADER CARD
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),

              padding: const EdgeInsets.all(20),

              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Colors.white, Color(0xFFFFE0EC)],
                ),

                borderRadius: BorderRadius.circular(25),

                boxShadow: [
                  BoxShadow(
                    color: babyPink.withValues(alpha: 0.7),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),

              child: const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,

                children: [
                  // 🌸 LEFT
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      Text(
                        'LIVE BTC PRICE',
                        style: TextStyle(
                          color: darkPink,
                          fontSize: 11,
                          letterSpacing: 2,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 4),

                      Text(
                        'BTC / USDT',
                        style: TextStyle(
                          color: Colors.black87,
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                  // 🌸 RIGHT
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,

                    children: [
                      Text(
                        'USER',
                        style: TextStyle(color: Colors.black45, fontSize: 10),
                      ),

                      SizedBox(height: 4),

                      Text(
                        'ANISA DWI NURHIKMAH',
                        style: TextStyle(
                          color: darkPink,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      Text(
                        'NIM 20123018',
                        style: TextStyle(color: Colors.black54, fontSize: 11),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),

                child: Column(
                  children: [
                    const SizedBox(height: 30),

                    // 🌸 PRICE CARD
                    _buildPriceCard(),

                    const SizedBox(height: 40),

                    const Text(
                      'SYSTEM STATUS',
                      style: TextStyle(
                        color: Colors.black45,
                        letterSpacing: 2,
                        fontSize: 10,
                      ),
                    ),

                    const SizedBox(height: 15),

                    CircularProgressIndicator(
                      strokeWidth: 3,

                      valueColor: AlwaysStoppedAnimation(
                        _isCalculating ? Colors.redAccent : softPink,
                      ),
                    ),

                    const SizedBox(height: 50),

                    // 🌸 BUTTON
                    _buildButton(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 🌸 PRICE CARD
  Widget _buildPriceCard() {
    const Color softPink = Color(0xFFFF5DA2);
    const Color babyPink = Color(0xFFFFC1DD);

    return Container(
      width: double.infinity,

      padding: const EdgeInsets.all(40),

      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Colors.white, Color(0xFFFFE0EC)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),

        borderRadius: BorderRadius.circular(30),

        boxShadow: [
          BoxShadow(
            color: babyPink.withValues(alpha: 0.7),
            blurRadius: 25,
            offset: const Offset(0, 10),
          ),
        ],
      ),

      child: Column(
        children: [
          const Icon(Icons.currency_bitcoin, size: 65, color: softPink),

          const SizedBox(height: 20),

          StreamBuilder(
            stream: _channel.stream,

            builder: (context, snapshot) {
              if (snapshot.hasError) {
                return const Text(
                  'CONNECTION ERROR',
                  style: TextStyle(
                    color: Colors.redAccent,
                    fontWeight: FontWeight.bold,
                  ),
                );
              }

              if (!snapshot.hasData) {
                return const CircularProgressIndicator(color: softPink);
              }

              final data = jsonDecode(snapshot.data.toString());

              final price = data['p'] ?? '0.00';

              _currentPrice = double.parse(price).toStringAsFixed(2);

              return Column(
                children: [
                  Text(
                    '\$ $_currentPrice',
                    style: const TextStyle(
                      fontSize: 42,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    'LIVE MARKET STREAM',
                    style: TextStyle(
                      color: Colors.black45,
                      fontSize: 11,
                      letterSpacing: 1,
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  // 🌸 BUTTON
  Widget _buildButton() {
    const Color softPink = Color(0xFFFF5DA2);
    const Color darkPink = Color(0xFFC2185B);

    return SizedBox(
      width: double.infinity,
      height: 65,

      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: _isCalculating ? Colors.white : softPink,

          foregroundColor: Colors.white,

          elevation: 8,

          shadowColor: softPink.withValues(alpha: 0.5),

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),

        onPressed: _isCalculating
            ? null
            : () async {
                setState(() {
                  _isCalculating = true;
                });

                const int loop = 20123018 * 1000;

                final result = await compute(tugasMenghitungBerat, loop);

                setState(() {
                  _isCalculating = false;
                });

                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      backgroundColor: darkPink,

                      content: Text(
                        'RESULT : $result',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  );
                }
              },

        child: _isCalculating
            ? const CircularProgressIndicator(color: Colors.white)
            : const Text(
                'START SYSTEM',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1,
                  fontSize: 16,
                ),
              ),
      ),
    );
  }
}
