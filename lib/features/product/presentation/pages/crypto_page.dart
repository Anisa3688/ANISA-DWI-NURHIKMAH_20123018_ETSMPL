import 'package:flutter/material.dart';
import 'package:web_socket_channel/web_socket_channel.dart';
import 'dart:convert';
import 'package:flutter/foundation.dart';

// FUNCTION ISOLATE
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
    const Color neon = Color(0xFFFFEA00);

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text(
          'DEDEN CYBER HUB',
          style: TextStyle(
            letterSpacing: 2,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.black,
        elevation: 0,
        centerTitle: true,
      ),

      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.black, Color(0xFF0A0A0A)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          children: [
            const SizedBox(height: 20),

            // HEADER CYBER CARD
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: neon, width: 1),
                boxShadow: [
                  BoxShadow(
                    color: neon.withOpacity(0.4),
                    blurRadius: 20,
                    spreadRadius: -5,
                  ),
                ],
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'LIVE BTC SIGNAL',
                        style: TextStyle(
                          color: Color(0xFFFFEA00),
                          fontSize: 10,
                          letterSpacing: 2,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'BTC / USDT',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        'USER',
                        style: TextStyle(color: Colors.white38, fontSize: 10),
                      ),
                      Text(
                        'DEDEN TIO - 20123009',
                        style: TextStyle(
                          color: Color(0xFFFFEA00),
                          fontWeight: FontWeight.bold,
                        ),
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

                    // PRICE CARD FUTURISTIC
                    _buildPriceCard(),

                    const SizedBox(height: 40),

                    const Text(
                      'SYSTEM CORE',
                      style: TextStyle(
                        color: Colors.white38,
                        letterSpacing: 2,
                        fontSize: 10,
                      ),
                    ),

                    const SizedBox(height: 15),

                    CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation(
                        _isCalculating ? Colors.red : neon,
                      ),
                    ),

                    const SizedBox(height: 50),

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

  Widget _buildPriceCard() {
    const Color neon = Color(0xFFFFEA00);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(40),
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: neon),
        boxShadow: [
          BoxShadow(
            color: neon.withOpacity(0.5),
            blurRadius: 30,
            spreadRadius: -10,
          ),
        ],
      ),
      child: Column(
        children: [
          const Icon(Icons.currency_bitcoin, size: 60, color: neon),
          const SizedBox(height: 20),

          StreamBuilder(
            stream: _channel.stream,
            builder: (context, snapshot) {
              if (snapshot.hasError) {
                return const Text(
                  'CONNECTION ERROR',
                  style: TextStyle(color: Colors.red),
                );
              }

              if (!snapshot.hasData) {
                return const CircularProgressIndicator(color: Colors.white);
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
                      color: Colors.white,
                      letterSpacing: -1,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    'LIVE MARKET STREAM',
                    style: TextStyle(
                      color: neon.withOpacity(0.6),
                      fontSize: 10,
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

  Widget _buildButton() {
    const Color neon = Color(0xFFFFEA00);

    return SizedBox(
      width: double.infinity,
      height: 65,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: _isCalculating ? Colors.transparent : neon,
          foregroundColor: Colors.black,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
            side: const BorderSide(color: neon),
          ),
        ),
        onPressed: _isCalculating
            ? null
            : () async {
                setState(() => _isCalculating = true);

                const int loop = 20123009 * 1000;

                final result = await compute(tugasMenghitungBerat, loop);

                setState(() => _isCalculating = false);

                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('RESULT: $result'),
                      backgroundColor: neon,
                    ),
                  );
                }
              },
        child: _isCalculating
            ? const CircularProgressIndicator(color: Colors.black)
            : const Text(
                'EXECUTE SYSTEM (20123009)',
                style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1),
              ),
      ),
    );
  }
}
